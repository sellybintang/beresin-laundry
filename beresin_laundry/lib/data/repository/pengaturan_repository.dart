import 'package:drift/drift.dart';

import '../../core/format.dart';
import '../../domain/kalender/aturan_jam_tutup.dart';
import '../../domain/kalender/jam_buka.dart';
import '../../domain/kalender/kalender_operasional.dart';
import '../../domain/nota/format_nota.dart';
import '../../domain/nota/isi_nota.dart';
import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../db/app_database.dart';
import 'antrian_repository.dart';

/// Galat validasi yang pesannya aman ditampilkan ke owner.
class GalatValidasi implements Exception {
  const GalatValidasi(this.pesan);
  final String pesan;
  @override
  String toString() => pesan;
}

/// Pengaturan usaha, jam operasional, antrian, PIN & status setup
/// (PRD E2: US-201..206).
///
/// US-204 KP3 / F15: perubahan jam operasional, hari libur, dan aturan
/// antrian memicu hitung ulang antrian (SPEC 5.1).
class PengaturanRepository {
  PengaturanRepository(this._db, [AntrianRepository? antrian])
    : _antrian = antrian ?? AntrianRepository(_db);

  final AppDatabase _db;
  final AntrianRepository _antrian;

  // ---------------------------------------------------------------- baca

  Stream<PengaturanRow> pantauPengaturan() =>
      _db.select(_db.pengaturan).watchSingle();

  Future<PengaturanRow> ambilPengaturan() =>
      _db.select(_db.pengaturan).getSingle();

  Stream<Map<int, JamBuka>> pantauJamOperasional() =>
      _db.select(_db.jamOperasional).watch().map(_keJamBuka);

  Stream<List<HariLiburRow>> pantauHariLibur() => (_db.select(
    _db.hariLibur,
  )..orderBy([(h) => OrderingTerm(expression: h.tanggal)])).watch();

  /// Kalender operasional terkini (dipakai mesin antrian & layar kapasitas).
  Future<KalenderOperasional> ambilKalender() =>
      AntrianRepository.bacaKalender(_db);

  static Map<int, JamBuka> _keJamBuka(List<JamOperasionalRow> rows) => {
    for (final r in rows)
      r.hari: JamBuka(
        bukaMenit: r.bukaMenit,
        tutupMenit: r.tutupMenit,
        tutup: r.tutup,
      ),
  };

  // ------------------------------------------------------- US-203 profil

  Future<void> simpanProfil({
    required String namaLaundry,
    String? alamat,
    String? noHp,
    String? catatanKakiNota,
    String? prefixNota,
  }) async {
    final galatNama = AturanPengaturan.validasiNamaLaundry(namaLaundry);
    if (galatNama != null) throw GalatValidasi(galatNama);
    final galatHp = AturanPengaturan.validasiNoHp(noHp);
    if (galatHp != null) throw GalatValidasi(galatHp);
    if (prefixNota != null) {
      final galatPrefix = FormatNota.validasiPrefix(prefixNota);
      if (galatPrefix != null) throw GalatValidasi(galatPrefix);
    }
    // P-25: teks sama dengan S&K bawaan disimpan sebagai null (bawaan,
    // ikut batas hari); teks kosong = owner sengaja tanpa S&K.
    final batas = (await ambilPengaturan()).batasTindakLanjutHari;
    final sk = catatanKakiNota?.trim();
    await _ubahPengaturan(
      PengaturanCompanion(
        namaLaundry: Value(namaLaundry.trim()),
        alamat: Value(_kosongJadiNull(alamat)),
        noHp: Value(
          _kosongJadiNull(noHp) == null
              ? null
              : AturanPengaturan.normalisasiNoHp(noHp!),
        ),
        catatanKakiNota: sk == null
            ? const Value.absent()
            : Value(sk == SyaratNota.bawaan(batas) ? null : sk),
        prefixNota: prefixNota == null
            ? const Value.absent()
            : Value(FormatNota.normalisasiPrefix(prefixNota)),
      ),
    );
  }

  /// US-203 KP1: logo usaha (path file PNG di folder aplikasi) atau null.
  Future<void> simpanLogo(String? path) =>
      _ubahPengaturan(PengaturanCompanion(logoPath: Value(path)));

  // --------------------------------------------- US-204 jam & hari libur

  Future<void> simpanJamOperasional(Map<int, JamBuka> jam) async {
    // Validasi lengkap lewat konstruktor kalender.
    try {
      final kal = KalenderOperasional(jamPerHari: jam);
      if (!kal.adaHariBuka) {
        throw const GalatValidasi('Minimal satu hari harus buka');
      }
    } on ArgumentError catch (e) {
      throw GalatValidasi('${e.message}');
    }
    final now = sekarangMs();
    await _db.batch((b) {
      for (final e in jam.entries) {
        b.insertAllOnConflictUpdate(_db.jamOperasional, [
          JamOperasionalCompanion.insert(
            hari: Value(e.key),
            tutup: Value(e.value.tutup),
            bukaMenit: e.value.bukaMenit,
            tutupMenit: e.value.tutupMenit,
            diubahPada: Value(now),
          ),
        ]);
      }
    });
    await _antrian.jadwalUlang();
  }

  Future<void> tambahHariLibur(DateTime tanggal, String keterangan) async {
    final kunci = kunciTanggal(tanggal);
    final ada = await (_db.select(
      _db.hariLibur,
    )..where((h) => h.tanggal.equals(kunci))).getSingleOrNull();
    if (ada != null) {
      throw GalatValidasi(
        '${formatTanggal(tanggal)} sudah ada di daftar libur',
      );
    }
    await _db
        .into(_db.hariLibur)
        .insert(
          HariLiburCompanion.insert(
            tanggal: kunci,
            keterangan: Value(keterangan.trim()),
          ),
        );
    await _antrian.jadwalUlang();
  }

  Future<void> hapusHariLibur(String tanggal) async {
    await (_db.delete(
      _db.hariLibur,
    )..where((h) => h.tanggal.equals(tanggal))).go();
    await _antrian.jadwalUlang();
  }

  // ----------------------------------------- US-205 aturan jam tutup

  Future<void> simpanAturanAntrian({
    required PengaturanJamTutup aturan,
    required int horizonHari,
  }) async {
    final galatHorizon = AturanPengaturan.validasiHorizon(horizonHari);
    if (galatHorizon != null) throw GalatValidasi(galatHorizon);
    if (aturan.aturan == AturanJamTutup.toleransi) {
      final g = AturanPengaturan.validasiToleransi(aturan.toleransiMenit);
      if (g != null) throw GalatValidasi(g);
    }
    await _ubahPengaturan(
      PengaturanCompanion(
        aturanJamTutup: Value(aturan.aturan.kode),
        toleransiMenit: aturan.aturan == AturanJamTutup.toleransi
            ? Value(aturan.toleransiMenit)
            : const Value.absent(),
        horizonAntrianHari: Value(horizonHari),
      ),
    );
    await _antrian.jadwalUlang();
  }

  // ----------------------------------------- US-206 batas tidak diambil

  Future<void> simpanBatasTidakDiambil({
    required int belumDiambilHari,
    required int tindakLanjutHari,
  }) async {
    final g = AturanPengaturan.validasiBatasTidakDiambil(
      belumDiambil: belumDiambilHari,
      tindakLanjut: tindakLanjutHari,
    );
    if (g != null) throw GalatValidasi(g);
    await _ubahPengaturan(
      PengaturanCompanion(
        batasBelumDiambilHari: Value(belumDiambilHari),
        batasTindakLanjutHari: Value(tindakLanjutHari),
      ),
    );
  }

  // ---------------------------------------------------------- US-201 PIN

  Future<void> simpanPin({required String hash, required String salt}) =>
      _ubahPengaturan(
        PengaturanCompanion(
          pinHash: Value(hash),
          pinSalt: Value(salt),
          pinGagal: const Value(0),
          pinTerkunciSampai: const Value(null),
        ),
      );

  Future<void> catatPinGagal({
    required int jumlahGagal,
    DateTime? terkunciSampai,
  }) => _ubahPengaturan(
    PengaturanCompanion(
      pinGagal: Value(jumlahGagal),
      pinTerkunciSampai: Value(terkunciSampai?.millisecondsSinceEpoch),
    ),
  );

  Future<void> resetPinGagal() => _ubahPengaturan(
    const PengaturanCompanion(
      pinGagal: Value(0),
      pinTerkunciSampai: Value(null),
    ),
  );

  /// P-07 Lupa PIN (setelah No. Lisensi + Kode diverifikasi): PIN dihapus
  /// agar owner membuat PIN baru; data tidak disentuh (LT-11).
  Future<void> hapusPin() => _ubahPengaturan(
    const PengaturanCompanion(
      pinHash: Value(null),
      pinSalt: Value(null),
      pinGagal: Value(0),
      pinTerkunciSampai: Value(null),
    ),
  );

  // ------------------------------------------------------ US-202 wizard

  Future<void> simpanLangkahSetup(int langkah) =>
      _ubahPengaturan(PengaturanCompanion(langkahSetup: Value(langkah)));

  Future<void> selesaikanSetup() async {
    final p = await ambilPengaturan();
    final g = AturanPengaturan.validasiNamaLaundry(p.namaLaundry);
    if (g != null) throw GalatValidasi(g);
    final jumlahMesin = await _db.mesin.count().getSingle();
    if (jumlahMesin == 0) {
      throw const GalatValidasi('Tambahkan minimal 1 mesin cuci');
    }
    await _ubahPengaturan(const PengaturanCompanion(setupSelesai: Value(true)));
  }

  // -------------------------------------------------------------- util

  Future<void> _ubahPengaturan(PengaturanCompanion data) async {
    final n =
        await (_db.update(_db.pengaturan)..where((p) => p.id.equals('utama')))
            .write(data.copyWith(diubahPada: Value(sekarangMs())));
    if (n != 1) throw StateError('Baris pengaturan tidak ditemukan');
  }

  static String? _kosongJadiNull(String? s) {
    final t = s?.trim() ?? '';
    return t.isEmpty ? null : t;
  }
}
