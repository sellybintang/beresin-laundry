import 'aturan_jam_tutup.dart';
import 'jam_buka.dart';

/// Kalender operasional laundry (SPEC-Antrian bagian 2).
///
/// Semua perhitungan memakai resolusi **menit** dan zona waktu HP
/// (`DateTime` lokal). Kelas ini Dart murni, tanpa Flutter/Drift, dan tidak
/// membaca jam sendiri: waktu "sekarang" selalu diberikan oleh pemanggil.
///
/// Istilah:
/// - **Waktu buka**: rentang `[jam buka, jam tutup)` pada hari yang bukan
///   hari libur.
/// - **Hari libur**: hari yang ditandai tutup pada jam mingguan **atau**
///   tanggal libur khusus.
class KalenderOperasional {
  KalenderOperasional({
    required Map<int, JamBuka> jamPerHari,
    Iterable<DateTime> liburKhusus = const [],
  }) : _jamPerHari = Map.unmodifiable(jamPerHari),
       _liburKhusus = {for (final t in liburKhusus) _kunciTanggal(t)} {
    for (var hari = DateTime.monday; hari <= DateTime.sunday; hari++) {
      final jam = _jamPerHari[hari];
      if (jam == null) {
        throw ArgumentError('Jam operasional hari ke-$hari belum diisi');
      }
      final galat = jam.validasi();
      if (galat != null) throw ArgumentError('Hari ke-$hari: $galat');
    }
  }

  /// Kalender dengan jam yang sama setiap hari (berguna untuk tes & bawaan).
  factory KalenderOperasional.setiapHari(
    JamBuka jam, {
    Iterable<DateTime> liburKhusus = const [],
  }) => KalenderOperasional(
    jamPerHari: {for (var h = 1; h <= 7; h++) h: jam},
    liburKhusus: liburKhusus,
  );

  /// Batas pencarian hari buka berikutnya. Bila dalam rentang ini tidak ada
  /// satu pun hari buka, pengaturan dianggap tidak masuk akal.
  static const int batasPencarianHari = 400;

  final Map<int, JamBuka> _jamPerHari;
  final Set<int> _liburKhusus;

  /// Jam buka untuk hari dalam seminggu (1 = Senin … 7 = Minggu).
  JamBuka jamHari(int hari) => _jamPerHari[hari]!;

  /// Apakah ada minimal satu hari buka dalam seminggu.
  bool get adaHariBuka => _jamPerHari.values.any((j) => !j.tutup);

  /// `true` bila [tanggal] adalah hari libur (tutup mingguan atau libur khusus).
  bool isHariLibur(DateTime tanggal) =>
      jamHari(tanggal.weekday).tutup ||
      _liburKhusus.contains(_kunciTanggal(tanggal));

  /// Waktu buka pada tanggal [hari], atau `null` bila hari libur.
  DateTime? jamBukaPada(DateTime hari) {
    if (isHariLibur(hari)) return null;
    return _pukul(hari, jamHari(hari.weekday).bukaMenit);
  }

  /// Waktu tutup pada tanggal [hari], atau `null` bila hari libur.
  DateTime? jamTutupPada(DateTime hari) {
    if (isHariLibur(hari)) return null;
    return _pukul(hari, jamHari(hari.weekday).tutupMenit);
  }

  /// `true` bila [t] berada di dalam waktu buka.
  bool diDalamWaktuBuka(DateTime t) {
    final buka = jamBukaPada(t);
    if (buka == null) return false;
    final tutup = jamTutupPada(t)!;
    return !t.isBefore(buka) && t.isBefore(tutup);
  }

  /// SPEC 2.2 `bukaBerikutnya(t)`: bila [t] di dalam waktu buka → [t]
  /// (dibulatkan ke menit). Bila tidak → jam buka paling awal setelah [t].
  DateTime bukaBerikutnya(DateTime t) {
    final waktu = _keMenit(t);
    if (diDalamWaktuBuka(waktu)) return waktu;

    var hari = _tanggal(waktu);
    for (var i = 0; i < batasPencarianHari; i++) {
      final buka = jamBukaPada(hari);
      if (buka != null && buka.isAfter(waktu)) return buka;
      hari = _hariBerikutnya(hari);
    }
    throw StateError(
      'Tidak ada hari buka dalam $batasPencarianHari hari ke depan',
    );
  }

  /// SPEC 2.2 `tambahMenitOperasional(t, m)`: mulai dari `bukaBerikutnya(t)`,
  /// menghabiskan [menit] hanya di dalam waktu buka. Sisa menit saat jam tutup
  /// dilanjutkan pada jam buka berikutnya.
  DateTime tambahMenitOperasional(DateTime t, int menit) {
    if (menit < 0) {
      throw ArgumentError.value(menit, 'menit', 'tidak boleh negatif');
    }
    var sekarang = bukaBerikutnya(t);
    var sisa = menit;
    for (var i = 0; i < batasPencarianHari * 2; i++) {
      final tutup = jamTutupPada(sekarang)!;
      final tersedia = tutup.difference(sekarang).inMinutes;
      if (sisa <= tersedia) return _tambahMenit(sekarang, sisa);
      sisa -= tersedia;
      sekarang = bukaBerikutnya(tutup);
    }
    throw StateError('Durasi terlalu panjang untuk kalender operasional');
  }

  /// SPEC 2.2 `tambahJamKalenderTanpaLibur(t, h)`: menambah [jam] waktu
  /// kalender, tetapi seluruh 24 jam hari libur dilewati (tidak dihitung).
  ///
  /// Bila [t] jatuh pada hari libur, penghitungan dimulai pukul 00.00 hari
  /// bukan-libur berikutnya.
  DateTime tambahJamKalenderTanpaLibur(DateTime t, int jam) {
    if (jam < 0) throw ArgumentError.value(jam, 'jam', 'tidak boleh negatif');
    var sekarang = _keMenit(t);
    var sisa = jam * 60;
    for (var i = 0; i < batasPencarianHari * 2; i++) {
      if (isHariLibur(sekarang)) {
        sekarang = _hariBerikutnya(_tanggal(sekarang));
        continue;
      }
      if (sisa == 0) return sekarang;
      final tengahMalam = _hariBerikutnya(_tanggal(sekarang));
      final tersedia = tengahMalam.difference(sekarang).inMinutes;
      if (sisa < tersedia) return _tambahMenit(sekarang, sisa);
      sisa -= tersedia;
      sekarang = tengahMalam;
    }
    throw StateError(
      'Tidak ada hari buka dalam $batasPencarianHari hari ke depan',
    );
  }

  /// SPEC 2.2 `waktuMulaiSah(t, durasi)`: waktu mulai paling awal ≥ [t] yang
  /// memenuhi aturan jam tutup (SPEC 2.3). Siklus selalu dimulai di dalam
  /// waktu buka.
  DateTime waktuMulaiSah(
    DateTime t,
    int durasiMenit,
    PengaturanJamTutup aturan,
  ) {
    if (durasiMenit <= 0) {
      throw ArgumentError.value(durasiMenit, 'durasiMenit', 'harus > 0');
    }
    var mulai = bukaBerikutnya(t);
    for (var i = 0; i < batasPencarianHari; i++) {
      final tutup = jamTutupPada(mulai)!;
      if (_bolehMulai(mulai, tutup, durasiMenit, aturan)) return mulai;
      mulai = bukaBerikutnya(tutup);
    }
    throw StateError(
      'Siklus $durasiMenit menit tidak pernah muat dalam jam buka. '
      'Periksa durasi mesin atau jam operasional.',
    );
  }

  /// Jumlah siklus maksimal satu mesin pada tanggal [hari] bila mesin terus
  /// dipakai sejak jam buka (SPEC bagian 8, TC-21).
  int kuotaSiklusHarian(
    DateTime hari,
    int durasiMenit,
    PengaturanJamTutup aturan,
  ) {
    if (durasiMenit <= 0) {
      throw ArgumentError.value(durasiMenit, 'durasiMenit', 'harus > 0');
    }
    final buka = jamBukaPada(hari);
    if (buka == null) return 0;
    final tutup = jamTutupPada(hari)!;
    var jumlah = 0;
    var mulai = buka;
    while (mulai.isBefore(tutup) &&
        _bolehMulai(mulai, tutup, durasiMenit, aturan)) {
      jumlah++;
      mulai = _tambahMenit(mulai, durasiMenit);
    }
    return jumlah;
  }

  bool _bolehMulai(
    DateTime mulai,
    DateTime tutup,
    int durasiMenit,
    PengaturanJamTutup aturan,
  ) {
    final selesai = _tambahMenit(mulai, durasiMenit);
    return switch (aturan.aturan) {
      AturanJamTutup.harusSelesai => !selesai.isAfter(tutup),
      AturanJamTutup.toleransi => !selesai.isAfter(
        _tambahMenit(tutup, aturan.toleransiMenit),
      ),
      AturanJamTutup.bebas => mulai.isBefore(tutup),
    };
  }

  // ---- util tanggal (aman terhadap pergantian hari & zona waktu lokal) ----

  static int _kunciTanggal(DateTime t) =>
      t.year * 10000 + t.month * 100 + t.day;

  static DateTime _tanggal(DateTime t) => DateTime(t.year, t.month, t.day);

  static DateTime _hariBerikutnya(DateTime tanggal) =>
      DateTime(tanggal.year, tanggal.month, tanggal.day + 1);

  static DateTime _pukul(DateTime tanggal, int menit) =>
      DateTime(tanggal.year, tanggal.month, tanggal.day, 0, menit);

  static DateTime _keMenit(DateTime t) =>
      DateTime(t.year, t.month, t.day, t.hour, t.minute);

  static DateTime _tambahMenit(DateTime t, int menit) =>
      DateTime(t.year, t.month, t.day, t.hour, t.minute + menit);
}
