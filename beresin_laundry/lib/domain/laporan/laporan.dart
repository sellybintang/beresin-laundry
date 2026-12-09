/// Laporan keuangan sederhana (PRD E10, BR-RPT-01..05, RB-15, D-27).
///
/// - **Omzet**: total order pada tanggal order dibuat; order dibatalkan
///   tidak dihitung.
/// - **Uang Masuk**: pembayaran pada tanggal diterima; pembayaran yang
///   dibatalkan (koreksi, US-805) tidak dihitung; pengembalian dana saat
///   order batal (P-23) mengurangi Uang Masuk pada tanggal dikembalikan.
/// - **Laba** = Uang Masuk − Pengeluaran.
library;

/// Rentang tanggal lokal, keduanya termasuk.
class Periode {
  Periode(DateTime dari, DateTime sampai)
    : dari = _tgl(dari),
      sampai = _tgl(sampai) {
    if (this.sampai.isBefore(this.dari)) {
      throw ArgumentError('Tanggal akhir sebelum tanggal awal');
    }
  }

  factory Periode.hariIni(DateTime sekarang) => Periode(sekarang, sekarang);

  factory Periode.tujuhHari(DateTime sekarang) =>
      Periode(sekarang.subtract(const Duration(days: 6)), sekarang);

  factory Periode.bulanIni(DateTime sekarang) =>
      Periode(DateTime(sekarang.year, sekarang.month), sekarang);

  final DateTime dari;
  final DateTime sampai;

  /// Awal hari pertama (inklusif) & awal hari sesudah hari terakhir
  /// (eksklusif), waktu lokal.
  DateTime get mulai => dari;
  DateTime get akhir => DateTime(sampai.year, sampai.month, sampai.day + 1);

  bool memuat(DateTime t) => !t.isBefore(mulai) && t.isBefore(akhir);

  bool memuatTanggal(String yyyyMmDd) {
    final t = DateTime.parse(yyyyMmDd);
    return memuat(DateTime(t.year, t.month, t.day));
  }

  String get kodeDari => kodeTanggal(dari);
  String get kodeSampai => kodeTanggal(sampai);

  static DateTime _tgl(DateTime t) => DateTime(t.year, t.month, t.day);

  @override
  bool operator ==(Object other) =>
      other is Periode && other.dari == dari && other.sampai == sampai;

  @override
  int get hashCode => Object.hash(dari, sampai);
}

/// `YYYY-MM-DD` (format kolom tanggal pengeluaran).
String kodeTanggal(DateTime t) =>
    '${t.year.toString().padLeft(4, '0')}-'
    '${t.month.toString().padLeft(2, '0')}-'
    '${t.day.toString().padLeft(2, '0')}';

class OrderLaporan {
  const OrderLaporan({
    required this.dibuatPada,
    required this.totalRp,
    this.dibatalkan = false,
    this.beratG = 0,
  });
  final DateTime dibuatPada;
  final int totalRp;
  final bool dibatalkan;
  final int beratG;
}

class BayarLaporan {
  const BayarLaporan({
    required this.dibayarPada,
    required this.jenis,
    required this.metode,
    required this.nominalRp,
    this.dibatalkan = false,
  });
  final DateTime dibayarPada;

  /// dp / lunas / pelunasan / tambahan / pengembalian.
  final String jenis;
  final String metode;
  final int nominalRp;
  final bool dibatalkan;

  /// Arah uang: pengembalian = keluar.
  int get bersihRp => jenis == 'pengembalian' ? -nominalRp : nominalRp;
}

class PengeluaranLaporan {
  const PengeluaranLaporan({
    required this.tanggal,
    required this.kategori,
    required this.nominalRp,
    this.dibatalkan = false,
  });

  /// `YYYY-MM-DD`.
  final String tanggal;
  final String kategori;
  final int nominalRp;
  final bool dibatalkan;
}

class RingkasanLaporan {
  const RingkasanLaporan({
    required this.jumlahOrder,
    required this.beratG,
    required this.omzetRp,
    required this.uangMasukRp,
    required this.uangMasukPerMetode,
    required this.pengeluaranRp,
    required this.pengeluaranPerKategori,
  });

  final int jumlahOrder;
  final int beratG;
  final int omzetRp;
  final int uangMasukRp;

  /// Kode metode → Rp (urut terbesar dulu).
  final Map<String, int> uangMasukPerMetode;
  final int pengeluaranRp;

  /// Nama kategori → Rp (urut terbesar dulu).
  final Map<String, int> pengeluaranPerKategori;

  int get labaRp => uangMasukRp - pengeluaranRp;
}

class HitungLaporan {
  const HitungLaporan._();

  static RingkasanLaporan hitung({
    required Periode periode,
    required Iterable<OrderLaporan> order,
    required Iterable<BayarLaporan> bayar,
    required Iterable<PengeluaranLaporan> pengeluaran,
  }) {
    var jumlah = 0, berat = 0, omzet = 0;
    for (final o in order) {
      if (o.dibatalkan || !periode.memuat(o.dibuatPada)) continue;
      jumlah++;
      berat += o.beratG;
      omzet += o.totalRp;
    }
    var masuk = 0;
    final perMetode = <String, int>{};
    for (final b in bayar) {
      if (b.dibatalkan || !periode.memuat(b.dibayarPada)) continue;
      masuk += b.bersihRp;
      perMetode[b.metode] = (perMetode[b.metode] ?? 0) + b.bersihRp;
    }
    var keluar = 0;
    final perKategori = <String, int>{};
    for (final p in pengeluaran) {
      if (p.dibatalkan || !periode.memuatTanggal(p.tanggal)) continue;
      keluar += p.nominalRp;
      perKategori[p.kategori] = (perKategori[p.kategori] ?? 0) + p.nominalRp;
    }
    return RingkasanLaporan(
      jumlahOrder: jumlah,
      beratG: berat,
      omzetRp: omzet,
      uangMasukRp: masuk,
      uangMasukPerMetode: _urut(perMetode),
      pengeluaranRp: keluar,
      pengeluaranPerKategori: _urut(perKategori),
    );
  }

  static Map<String, int> _urut(Map<String, int> m) => Map.fromEntries(
    m.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
  );
}
