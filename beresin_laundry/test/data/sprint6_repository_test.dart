import 'dart:io';

import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/backup_repository.dart';
import 'package:beresin_laundry/data/repository/laporan_repository.dart';
import 'package:beresin_laundry/data/repository/lisensi_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pembayaran_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pengeluaran_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/backup/arsip_backup.dart';
import 'package:beresin_laundry/domain/bayar/aturan_bayar.dart';
import 'package:beresin_laundry/domain/laporan/laporan.dart';
import 'package:beresin_laundry/domain/lisensi/kunci_lisensi.dart';
import 'package:beresin_laundry/platform/berkas.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lisensi/lisensi.dart';

/// Sprint 6 lewat database: lisensi (US-101..103), pengeluaran (US-901),
/// laporan (US-1001..1003, RB-15), backup & pulihkan (US-1201..1203).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Senin 4 Jan 2027.
  DateTime h(int hariKe, int jam, [int menit = 0]) =>
      DateTime(2027, 1, 4 + hariKe, jam, menit);

  late AppDatabase db;
  late AntrianRepository antrian;
  late MasterRepository master;
  late PengaturanRepository pengaturan;
  late PesananRepository pesanan;
  late PembayaranRepository bayar;
  late Directory tmp;
  var sekarang = h(0, 8);

  Future<T> pada<T>(DateTime t, Future<T> Function() f) {
    sekarang = t;
    return withClock(Clock(() => sekarang), f);
  }

  late String idHp;
  late Penandatangan uji;
  const noLisensi = 'BL-4QZ7M-8KD2Z';

  LisensiRepository lisensiUntuk(AppDatabase d, String id) => LisensiRepository(
    d,
    sumberVerifikator: () => KunciLisensi.verifikator(produksi: false),
    sumberIdPerangkat: () async => id,
  );

  setUpAll(() async {
    idHp = await IdPerangkat.dariAndroidId('hp-owner-1');
    uji = await KunciUji.penandatangan();
  });

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    antrian = AntrianRepository(db);
    master = MasterRepository(db, antrian);
    pengaturan = PengaturanRepository(db, antrian);
    pesanan = PesananRepository(db, pengaturan, antrian);
    bayar = PembayaranRepository(db);
    tmp = Directory.systemTemp.createTempSync('beresin_s6');
    await pada(h(0, 7), () async {
      await master.tambahMesin(nama: 'A', kapasitasG: 8000, durasiMenit: 50);
      await pengaturan.simpanProfil(
        namaLaundry: 'Laundry Bu Rina',
        noHp: '081234567890',
      );
    });
  });
  tearDown(() async {
    await db.close();
    try {
      tmp.deleteSync(recursive: true);
    } on FileSystemException {
      // Windows: berkas masih dipegang; biarkan di folder sementara.
    }
  });

  Future<PesananRow> buat(
    DateTime t, {
    PilihanBayar b = const PilihanBayar.saatAmbil(),
  }) => pada(t, () async {
    final k = await (db.select(
      db.kelasKecepatan,
    )..where((x) => x.id.equals(DataBawaan.reguler))).getSingle();
    final semua = await master.ambilSemuaLayanan();
    return pesanan.buat(
      DraftOrder(
        namaPelanggan: 'Bu Rina',
        noHp: '08123456789',
        kelas: KelasOrder.dariRow(k),
        item: [
          DraftItem.dariLayanan(
            semua.firstWhere((l) => l.layanan.id == 'layanan-cs'),
            k,
            5000,
          ),
        ],
      ),
      bayar: b,
    );
  });

  group('lisensi', () {
    test('LT-01 belum aktif → aktifkan dengan kode HP ini → aktif & '
        'tersimpan; diverifikasi ulang saat dibuka', () async {
      final repo = lisensiUntuk(db, idHp);
      expect(await repo.periksa(), isA<BelumAktif>());
      final kode = await uji.buatKode(noLisensi: noLisensi, idPerangkat: idHp);
      final hasil = await pada(h(0, 9), () => repo.aktifkan(noLisensi, kode));
      expect(hasil, isA<Aktif>());
      final s = await repo.periksa();
      expect(s, isA<SudahAktif>());
      final l = (s as SudahAktif).lisensi;
      expect(l.noLisensi, noLisensi);
      expect(l.idPerangkat, idHp);
      expect(l.versiMayor, 1);
      expect(l.diaktifkanPada, h(0, 9).millisecondsSinceEpoch);
    });

    test('LT-02 kode HP lain ditolak dan tidak disimpan', () async {
      final repo = lisensiUntuk(db, idHp);
      final lain = await IdPerangkat.dariAndroidId('hp-lain');
      final kode = await uji.buatKode(noLisensi: noLisensi, idPerangkat: lain);
      expect(
        await repo.aktifkan(noLisensi, kode),
        anyOf(isA<BukanHpIni>(), isA<KodeTidakValid>()),
      );
      expect(await repo.baris(), isNull);
    });

    test('LT-07 install ulang: ID Perangkat sama, kode lama berlaku', () async {
      final kode = await uji.buatKode(noLisensi: noLisensi, idPerangkat: idHp);
      await lisensiUntuk(db, idHp).aktifkan(noLisensi, kode);
      // Data aplikasi hilang (uninstall) → database baru, Android ID sama.
      final dbBaru = AppDatabase(NativeDatabase.memory());
      final idSama = await IdPerangkat.dariAndroidId('hp-owner-1');
      final repo = lisensiUntuk(dbBaru, idSama);
      expect(await repo.periksa(), isA<BelumAktif>());
      expect(await repo.aktifkan(noLisensi, kode), isA<Aktif>());
      await dbBaru.close();
    });

    test('lisensi tersimpan dari HP lain (pulihkan) → belum aktif', () async {
      final kode = await uji.buatKode(noLisensi: noLisensi, idPerangkat: idHp);
      await lisensiUntuk(db, idHp).aktifkan(noLisensi, kode);
      final lain = await IdPerangkat.dariAndroidId('hp-baru');
      expect(await lisensiUntuk(db, lain).periksa(), isA<BelumAktif>());
    });
  });

  group('US-901 pengeluaran & laporan', () {
    test('catat, ubah, batal (soft delete) tercermin di laporan', () async {
      final repo = PengeluaranRepository(db);
      final laporan = LaporanRepository(db);
      final kat = (await db.select(db.kategoriPengeluaran).get());
      final a = await pada(
        h(0, 10),
        () => repo.simpan(
          tanggal: h(0, 0),
          kategoriId: kat[0].id,
          nominalRp: 25000,
          catatan: ' Deterjen 5 L ',
        ),
      );
      final b = await repo.simpan(
        tanggal: h(0, 0),
        kategoriId: kat[1].id,
        nominalRp: 10000,
      );
      await repo.simpan(
        id: a,
        tanggal: h(0, 0),
        kategoriId: kat[0].id,
        nominalRp: 30000,
        catatan: 'Deterjen 5 L',
      );
      await repo.batalkan(b, 'salah catat');
      expect(() => repo.batalkan(a, ''), throwsArgumentError);
      expect(
        PengeluaranRepository.validasi(nominalRp: 0, kategoriId: kat[0].id),
        'Nominal harus lebih dari 0',
      );
      final r = await laporan.ringkasan(Periode.hariIni(h(0, 12)));
      expect(r.pengeluaranRp, 30000);
      expect(r.pengeluaranPerKategori, {kat[0].nama: 30000});
      final daftar = await repo.pantau(Periode.hariIni(h(0, 12))).first;
      expect(daftar.length, 2);
      expect(
        daftar.firstWhere((x) => x.pengeluaran.id == b).pengeluaran.alasanBatal,
        'salah catat',
      );
    });

    test('RB-15 lewat database: DP Senin, pelunasan Rabu', () async {
      final o = await buat(
        h(0, 9),
        b: const PilihanBayar.dp(
          InputBayar(metode: MetodeBayar.tunai, nominalRp: 20000),
        ),
      );
      await pada(
        h(2, 15),
        () => bayar.catatTambahan(
          o.id,
          InputBayar(metode: MetodeBayar.qris, nominalRp: o.totalRp - 20000),
        ),
      );
      final laporan = LaporanRepository(db);
      final senin = await laporan.ringkasan(Periode.hariIni(h(0, 12)));
      expect(senin.omzetRp, o.totalRp);
      expect(senin.uangMasukRp, 20000);
      expect(senin.jumlahOrder, 1);
      expect(senin.beratG, 5000);
      final rabu = await laporan.ringkasan(Periode.hariIni(h(2, 18)));
      expect(rabu.omzetRp, 0);
      expect(rabu.uangMasukRp, o.totalRp - 20000);
      expect(rabu.uangMasukPerMetode, {'qris': o.totalRp - 20000});
      final minggu = await laporan.ringkasan(Periode(h(0, 0), h(6, 0)));
      expect(minggu.uangMasukRp, o.totalRp);
      expect(minggu.labaRp, o.totalRp);
    });

    test(
      'order batal dengan pengembalian: omzet 0, uang masuk bersih',
      () async {
        final o = await buat(
          h(0, 9),
          b: const PilihanBayar.dp(
            InputBayar(metode: MetodeBayar.tunai, nominalRp: 20000),
          ),
        );
        await pada(
          h(0, 11),
          () =>
              pesanan.batalkan(o.id, 'pelanggan batal', pengembalianRp: 15000),
        );
        final r = await LaporanRepository(db)
            .ringkasan(Periode.hariIni(h(0, 12)));
        expect(r.omzetRp, 0);
        expect(r.jumlahOrder, 0);
        expect(r.uangMasukRp, 5000);
      },
    );
  });

  group('backup & pulihkan', () {
    late BerkasTiruan dokumen;
    late Directory folderData;

    BackupRepository repoUntuk(AppDatabase d) => BackupRepository(
      d,
      berkas: dokumen,
      penyalin: const PenyalinDatabase(),
      folderData: () async => folderData,
      versiAplikasi: () async => '1.0.0+6',
      pakaiIsolate: false,
    );

    setUp(() {
      dokumen = BerkasTiruan(Directory('${tmp.path}/Documents/BeresIn'));
      folderData = Directory('${tmp.path}/data')..createSync();
    });

    test('US-1201: backup terenkripsi PIN, di folder aplikasi & Documents; '
        'harian hanya sekali; simpan 7 terakhir', () async {
      final repo = repoUntuk(db);
      await buat(h(0, 9));
      final hasil = await pada(h(0, 10), () => repo.buat('135790'));
      expect(hasil.galatDokumen, isNull);
      final f = File(hasil.log.path);
      expect(f.existsSync(), isTrue);
      expect(f.path, endsWith('BeresIn-20270104-100000.beresin'));
      expect(
        (await dokumen.daftarDokumen()).single.nama,
        'BeresIn-20270104-100000.beresin',
      );
      final isi = await repo.baca(f, '135790');
      expect(isi.manifest.namaLaundry, 'Laundry Bu Rina');
      expect(isi.manifest.versiSkema, db.schemaVersion);
      await expectLater(repo.baca(f, '111111'), throwsA(isA<GalatBackup>()));

      // Hari yang sama: tidak backup lagi; besok: backup.
      expect(
        await pada(h(0, 18), () => repo.backupHarianBilaPerlu('135790')),
        isFalse,
      );
      expect(
        await pada(h(1, 8), () => repo.backupHarianBilaPerlu('135790')),
        isTrue,
      );

      for (var i = 2; i <= 8; i++) {
        await pada(h(i, 8), () => repo.buat('135790'));
      }
      final log = await repo.pantauLog().first;
      expect(log.length, 7);
      expect(log.first.path, endsWith('BeresIn-20270112-080000.beresin'));
      expect((await dokumen.daftarDokumen()).length, 7);
      expect(
        Directory('${folderData.path}/backup')
            .listSync()
            .whereType<File>()
            .where((x) => x.path.endsWith('.beresin'))
            .length,
        7,
      );
    });

    test('US-1202 KP2: pengingat bila > 7 hari belum dibagikan', () async {
      final repo = repoUntuk(db);
      final b = await pada(h(0, 8), () => repo.buat('135790'));
      expect(await repo.pantauPerluPengingat(h(3, 8)).first, isFalse);
      expect(await repo.pantauPerluPengingat(h(8, 9)).first, isTrue);
      await pada(h(8, 9), () => repo.tandaiDibagikan(b.log.id));
      expect(await repo.pantauPerluPengingat(h(9, 9)).first, isFalse);
    });

    test('US-1203: pulihkan di HP baru → data lengkap, lisensi HP baru '
        'dipertahankan', () async {
      // HP lama: aktif, ada order, logo.
      final kodeLama = await uji.buatKode(
        noLisensi: noLisensi,
        idPerangkat: idHp,
      );
      await lisensiUntuk(db, idHp).aktifkan(noLisensi, kodeLama);
      final o = await buat(h(0, 9));
      final logo = File('${folderData.path}/logo_lama.png')
        ..writeAsBytesSync([1, 2, 3, 4]);
      await pengaturan.simpanLogo(logo.path);
      final f = File(
        (await pada(h(0, 10), () => repoUntuk(db).buat('135790'))).log.path,
      );

      // HP baru: aktivasi dengan kode baru, lalu pulihkan.
      final hpBaru = AppDatabase(NativeDatabase.memory());
      final idBaru = await IdPerangkat.dariAndroidId('hp-baru');
      final kodeBaru = await uji.buatKode(
        noLisensi: noLisensi,
        idPerangkat: idBaru,
      );
      await lisensiUntuk(hpBaru, idBaru).aktifkan(noLisensi, kodeBaru);

      folderData = Directory('${tmp.path}/data_baru')..createSync();
      final repoBaru = repoUntuk(hpBaru);
      final isi = await repoBaru.baca(f, '135790');
      await pada(h(1, 8), () => repoBaru.siapkanPulihkan(isi));
      await hpBaru.close();
      expect(BackupRepository.fileSiapPulih(folderData).existsSync(), isTrue);

      BackupRepository.terapkanPulihanBilaAda(folderData);
      expect(BackupRepository.fileSiapPulih(folderData).existsSync(), isFalse);
      final dipulihkan = AppDatabase(
        NativeDatabase(File('${folderData.path}/beresin_laundry.sqlite')),
      );
      final order = await dipulihkan.select(dipulihkan.pesanan).get();
      expect(order.single.noNota, o.noNota);
      final p = await dipulihkan.select(dipulihkan.pengaturan).getSingle();
      expect(p.namaLaundry, 'Laundry Bu Rina');
      expect(p.pinHash, isNull); // PIN mengikuti isi backup (belum dibuat).
      expect(p.logoPath, startsWith(folderData.path));
      expect(File(p.logoPath!).readAsBytesSync(), [1, 2, 3, 4]);
      expect(p.logoPath, isNot(contains('logo_lama')));
      expect(
        await lisensiUntuk(dipulihkan, idBaru).periksa(),
        isA<SudahAktif>(),
      );
      await dipulihkan.close();
    });
  });
}
