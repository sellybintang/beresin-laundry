import 'dart:io';
import 'dart:isolate';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as sq;

import '../../domain/backup/arsip_backup.dart';
import '../../platform/berkas.dart';
import '../db/app_database.dart';
import '../db/koneksi.dart';

/// Salinan database tanpa enkripsi perangkat (untuk dimasukkan ke backup
/// yang dienkripsi PIN), dan kebalikannya saat pulihkan (ADR-13).
class PenyalinDatabase {
  const PenyalinDatabase({this.kunciHex});

  /// Kunci database perangkat (Keystore); `null` = database tanpa enkripsi
  /// (tes).
  final String? kunciHex;

  Future<Uint8List> salinPolos(AppDatabase db, Directory kerja) async {
    kerja.createSync(recursive: true);
    final f = File(p.join(kerja.path, 'salinan.sqlite'));
    if (f.existsSync()) f.deleteSync();
    // VACUUM INTO: salinan konsisten walau aplikasi sedang menulis;
    // hasilnya terenkripsi dengan kunci yang sama → dilepas di bawah.
    await db.customStatement("VACUUM INTO '${f.path.replaceAll("'", "''")}'");
    final k = kunciHex;
    if (k != null) {
      final s = sq.sqlite3.open(f.path);
      try {
        s.execute("PRAGMA hexkey = '$k'");
        s.execute("PRAGMA rekey = ''");
      } finally {
        s.close();
      }
    }
    final b = f.readAsBytesSync();
    f.deleteSync();
    return b;
  }

  /// Menulis [polos] ke [tujuan], menjalankan [ubah] padanya, lalu
  /// mengenkripsinya dengan kunci perangkat.
  Future<void> siapkanPulihan(
    Uint8List polos,
    File tujuan,
    void Function(sq.Database) ubah,
  ) async {
    if (tujuan.existsSync()) tujuan.deleteSync();
    tujuan.writeAsBytesSync(polos, flush: true);
    final s = sq.sqlite3.open(tujuan.path);
    try {
      ubah(s);
      final k = kunciHex;
      if (k != null) s.execute("PRAGMA hexrekey = '$k'");
    } finally {
      s.close();
    }
  }
}

/// Backup & pulihkan (PRD E12: US-1201..1203, ARSITEKTUR A5.4).
class BackupRepository {
  BackupRepository(
    this._db, {
    required this.berkas,
    required this.penyalin,
    required this.folderData,
    required this.versiAplikasi,
    this.pakaiIsolate = true,
  });

  final AppDatabase _db;
  final LayananBerkas berkas;
  final PenyalinDatabase penyalin;

  /// Folder data aplikasi (tempat database & logo).
  final Future<Directory> Function() folderData;
  final Future<String> Function() versiAplikasi;

  /// Enkripsi di isolate lain agar layar tidak tersendat (mati di tes).
  final bool pakaiIsolate;

  Future<Directory> _folderBackup() async =>
      Directory(p.join((await folderData()).path, 'backup'))
        ..createSync(recursive: true);

  Stream<List<LogBackupRow>> pantauLog() => (_db.select(
    _db.logBackup,
  )..orderBy([(l) => OrderingTerm.desc(l.dibuatPada)])).watch();

  /// US-1201: buat backup terenkripsi PIN, simpan di folder aplikasi dan
  /// di Documents/BeresIn; sisakan 7 terakhir.
  Future<HasilBackup> buat(String pin) async {
    final sekarang = clock.now();
    final kerja = await _folderBackup();
    final polos = await penyalin.salinPolos(_db, kerja);
    final peng = await _db.select(_db.pengaturan).getSingleOrNull();
    final lis = await (_db.select(_db.lisensi)..limit(1)).getSingleOrNull();
    final isi = <String, List<int>>{'database.sqlite': polos};
    final logo = peng?.logoPath;
    if (logo != null && File(logo).existsSync()) {
      isi['logo.png'] = File(logo).readAsBytesSync();
    }
    final manifest = ManifestBackup(
      versiAplikasi: await versiAplikasi(),
      versiSkema: _db.schemaVersion,
      dibuatPada: sekarang,
      noLisensi: lis?.noLisensi,
      namaLaundry: peng?.namaLaundry,
    );
    Future<Uint8List> kemas() =>
        ArsipBackup.kemas(manifest: manifest, berkas: isi, pin: pin);
    final data = pakaiIsolate ? await Isolate.run(kemas) : await kemas();

    final nama = AturanBackup.namaFile(sekarang);
    final lokal = File(p.join(kerja.path, nama))..writeAsBytesSync(data);
    String? galatDokumen;
    try {
      if (!await berkas.izinPenyimpanan()) {
        throw const GalatBackup('Izin penyimpanan belum diberikan');
      }
      await berkas.simpanDokumen(lokal, nama);
    } catch (e) {
      galatDokumen = e is GalatBackup ? e.pesan : 'Gagal menyalin ke Documents';
    }
    final ms = sekarang.millisecondsSinceEpoch;
    final log = await _db
        .into(_db.logBackup)
        .insertReturning(
          LogBackupCompanion.insert(
            path: lokal.path,
            ukuran: data.length,
            dibuatPada: Value(ms),
            diubahPada: Value(ms),
          ),
        );
    await _rapikan();
    return HasilBackup(log, galatDokumen);
  }

  /// Sisakan [AturanBackup.simpanTerakhir] backup terbaru (lokal, log, dan
  /// Documents/BeresIn yang dibuat aplikasi ini).
  Future<void> _rapikan() async {
    final semua = await (_db.select(
      _db.logBackup,
    )..orderBy([(l) => OrderingTerm.desc(l.dibuatPada)])).get();
    for (final l in semua.skip(AturanBackup.simpanTerakhir)) {
      final f = File(l.path);
      if (f.existsSync()) f.deleteSync();
      await (_db.delete(_db.logBackup)..where((x) => x.id.equals(l.id))).go();
    }
    try {
      final dok =
          (await berkas.daftarDokumen())
              .where(
                (d) =>
                    d.nama.startsWith('BeresIn-') &&
                    d.nama.endsWith(ArsipBackup.ekstensi),
              )
              .toList()
            ..sort((a, b) => b.waktu.compareTo(a.waktu));
      for (final d in dok.skip(AturanBackup.simpanTerakhir)) {
        await berkas.hapusDokumen(d.id);
      }
    } catch (_) {
      // Daftar Documents tidak terbaca (izin): biarkan.
    }
  }

  /// US-1201 KP1: dipanggil setelah PIN benar; backup bila hari ini belum.
  Future<bool> backupHarianBilaPerlu(String pin) async {
    final t =
        await (_db.select(_db.logBackup)
              ..orderBy([(l) => OrderingTerm.desc(l.dibuatPada)])
              ..limit(1))
            .getSingleOrNull();
    final terakhir = t == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(t.dibuatPada);
    if (!AturanBackup.perluBackupHarian(terakhir, clock.now())) return false;
    await buat(pin);
    return true;
  }

  Future<void> tandaiDibagikan(String id) async {
    final ms = clock.now().millisecondsSinceEpoch;
    await (_db.update(_db.logBackup)..where((l) => l.id.equals(id))).write(
      LogBackupCompanion(dibagikanPada: Value(ms), diubahPada: Value(ms)),
    );
  }

  /// US-1202 KP2: pengingat bila > 7 hari belum ada backup dibagikan.
  Stream<bool> pantauPerluPengingat(DateTime sekarang) => pantauLog().map((l) {
    DateTime? ms(int? v) =>
        v == null ? null : DateTime.fromMillisecondsSinceEpoch(v);
    final dibagikan = l
        .map((x) => x.dibagikanPada)
        .whereType<int>()
        .fold<int?>(null, (a, b) => a == null || b > a ? b : a);
    final pertama = l.isEmpty ? null : l.last.dibuatPada;
    return AturanBackup.perluPengingatBagikan(
      terakhirDibagikan: ms(dibagikan),
      backupPertama: ms(pertama),
      sekarang: sekarang,
    );
  });

  /// US-1203: buka file backup dengan PIN backup & periksa versi skema.
  Future<IsiBackup> baca(File f, String pin) async {
    final data = f.readAsBytesSync();
    Future<IsiBackup> buka() => ArsipBackup.buka(data, pin);
    final isi = pakaiIsolate ? await Isolate.run(buka) : await buka();
    if (isi.manifest.versiSkema > _db.schemaVersion) {
      throw const GalatBackup(
        'Backup dibuat oleh versi aplikasi yang lebih baru. Perbarui '
        'aplikasi terlebih dahulu.',
      );
    }
    if (!isi.berkas.containsKey('database.sqlite')) {
      throw const GalatBackup('File backup tidak lengkap.');
    }
    return isi;
  }

  /// Menyiapkan data pulihan; diterapkan saat aplikasi dibuka ulang
  /// ([terapkanPulihanBilaAda]). Lisensi HP ini dipertahankan (alur pindah
  /// HP, US-1203 KP2).
  Future<void> siapkanPulihkan(IsiBackup isi) async {
    final folder = await folderData();
    final lis = await (_db.select(_db.lisensi)..limit(1)).getSingleOrNull();
    String? logoBaru;
    final logo = isi.berkas['logo.png'];
    if (logo != null) {
      logoBaru = p.join(
        folder.path,
        'logo_${clock.now().millisecondsSinceEpoch}.png',
      );
      File(logoBaru).writeAsBytesSync(logo, flush: true);
    }
    await penyalin.siapkanPulihan(
      isi.berkas['database.sqlite']!,
      fileSiapPulih(folder),
      (s) {
        s.execute('DELETE FROM lisensi');
        if (lis != null) {
          s.execute(
            'INSERT INTO lisensi (id, no_lisensi, email, id_perangkat, '
            'kode_aktivasi, versi_mayor, diaktifkan_pada, dibuat_pada, '
            'diubah_pada) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [
              lis.id,
              lis.noLisensi,
              lis.email,
              lis.idPerangkat,
              lis.kodeAktivasi,
              lis.versiMayor,
              lis.diaktifkanPada,
              lis.dibuatPada,
              lis.diubahPada,
            ],
          );
        }
        s.execute('UPDATE pengaturan SET logo_path = ?', [logoBaru]);
      },
    );
  }

  static File fileSiapPulih(Directory folder) =>
      File(p.join(folder.path, '$namaDatabase.pulihkan'));

  /// Dipanggil sebelum database dibuka: ganti database dengan pulihan.
  static void terapkanPulihanBilaAda(Directory folder) {
    final siap = fileSiapPulih(folder);
    if (!siap.existsSync()) return;
    final utama = p.join(folder.path, '$namaDatabase.sqlite');
    for (final akhiran in ['', '-wal', '-shm', '-journal']) {
      final f = File('$utama$akhiran');
      if (f.existsSync()) f.deleteSync();
    }
    siap.renameSync(utama);
  }
}

class HasilBackup {
  const HasilBackup(this.log, this.galatDokumen);
  final LogBackupRow log;

  /// Terisi bila salinan ke Documents/BeresIn gagal (backup di folder
  /// aplikasi tetap ada).
  final String? galatDokumen;
}
