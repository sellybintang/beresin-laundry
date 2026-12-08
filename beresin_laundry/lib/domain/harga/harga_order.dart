/// Perhitungan harga order (US-501 KP3–KP4, RB-01, BR-ORD-06).
///
/// Keputusan owner (PRD P-16, P-17, 8 Des 2026):
/// - biaya kelas diatur **per layanan per kelas**, berbentuk **persen** dari
///   harga normal atau **nominal** per satuan hitung (per kg untuk kiloan,
///   per pcs/pasang/m² untuk satuan). Bila layanan belum punya pengaturan
///   sendiri, dipakai nilai bawaan kelas;
/// - diskon dihitung **sesudah** biaya kelas;
/// - tanpa pembulatan otomatis (P-09): hanya dibulatkan ke rupiah terdekat.
///
/// Satuan internal: uang = Rupiah int, berat = gram int, jumlah satuan =
/// mili-unit int, persen = persen × 100 (50% = 5000).
library;

enum TipeLayanan {
  kiloan,
  satuan;

  static TipeLayanan dariKode(String kode) =>
      kode == 'kiloan' ? TipeLayanan.kiloan : TipeLayanan.satuan;
}

enum JenisBiaya {
  persen('persen'),
  nominal('nominal');

  const JenisBiaya(this.kode);
  final String kode;

  /// `per_kg` (skema v1) diperlakukan sebagai nominal per satuan hitung.
  static JenisBiaya dariKode(String kode) =>
      kode == 'persen' ? JenisBiaya.persen : JenisBiaya.nominal;
}

/// Biaya tambahan kelas untuk satu layanan.
class BiayaKelas {
  const BiayaKelas(this.jenis, this.nilai);

  static const nol = BiayaKelas(JenisBiaya.nominal, 0);

  final JenisBiaya jenis;

  /// Persen × 100, atau Rupiah per satuan hitung.
  final int nilai;

  static const int persenMaks = 100000; // 1000%

  static String? validasi(JenisBiaya jenis, int? nilai) {
    if (nilai == null || nilai < 0) return 'Tidak boleh negatif';
    if (jenis == JenisBiaya.persen && nilai > persenMaks) {
      return 'Maksimal 1000%';
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is BiayaKelas && other.jenis == jenis && other.nilai == nilai;

  @override
  int get hashCode => Object.hash(jenis, nilai);

  @override
  String toString() => '${jenis.kode}:$nilai';
}

/// Masukan satu baris layanan di order.
class MasukanItem {
  const MasukanItem.kiloan({
    required this.hargaRp,
    required int beratInputG,
    this.beratMinimalG = 0,
    this.pembulatanG = 100,
    this.biaya = BiayaKelas.nol,
  }) : tipe = TipeLayanan.kiloan,
       jumlah = beratInputG;

  const MasukanItem.satuan({
    required this.hargaRp,
    required int jumlahMilli,
    this.biaya = BiayaKelas.nol,
  }) : tipe = TipeLayanan.satuan,
       jumlah = jumlahMilli,
       beratMinimalG = 0,
       pembulatanG = 0;

  final TipeLayanan tipe;
  final int hargaRp;

  /// Berat yang diketik (gram) untuk kiloan, jumlah (mili-unit) untuk satuan.
  final int jumlah;
  final int beratMinimalG;
  final int pembulatanG;
  final BiayaKelas biaya;
}

class HasilItem {
  const HasilItem({
    required this.jumlahTagih,
    required this.subtotalRp,
    required this.biayaKelasRp,
  });

  /// Berat tertagih (gram, setelah pembulatan & minimal) atau jumlah (milli).
  final int jumlahTagih;

  /// Harga normal: jumlah tertagih × harga.
  final int subtotalRp;
  final int biayaKelasRp;

  int get totalRp => subtotalRp + biayaKelasRp;
}

/// Diskon order: nominal (Rp) atau persen (×100).
class Diskon {
  const Diskon.nominal(this.nilai) : persen = false;
  const Diskon.persen(this.nilai) : persen = true;

  static const tidakAda = Diskon.nominal(0);

  final bool persen;
  final int nilai;

  bool get ada => nilai > 0;
}

class HasilOrder {
  const HasilOrder({
    required this.item,
    required this.subtotalRp,
    required this.biayaKelasRp,
    required this.diskonRp,
  });

  final List<HasilItem> item;
  final int subtotalRp;
  final int biayaKelasRp;
  final int diskonRp;

  int get sebelumDiskonRp => subtotalRp + biayaKelasRp;
  int get totalRp => sebelumDiskonRp - diskonRp;
}

class HargaOrder {
  const HargaOrder._();

  /// Pilihan pembulatan berat (BR-SVC-08): 0,1 / 0,5 / 1 kg ke atas.
  static const pilihanPembulatanG = [100, 500, 1000];

  /// RB-01: max(berat dibulatkan ke atas, berat minimal).
  static int beratTagihG(int beratInputG, int pembulatanG, int beratMinimalG) {
    final dibulatkan = pembulatanG <= 1
        ? beratInputG
        : ((beratInputG + pembulatanG - 1) ~/ pembulatanG) * pembulatanG;
    return dibulatkan < beratMinimalG ? beratMinimalG : dibulatkan;
  }

  static HasilItem hitungItem(MasukanItem m) {
    final tagih = m.tipe == TipeLayanan.kiloan
        ? beratTagihG(m.jumlah, m.pembulatanG, m.beratMinimalG)
        : m.jumlah;
    // gram/milli × Rp per kg/satuan ÷ 1000
    final subtotal = bagiBulat(tagih * m.hargaRp, 1000);
    final biaya = switch (m.biaya.jenis) {
      JenisBiaya.persen => bagiBulat(subtotal * m.biaya.nilai, 10000),
      JenisBiaya.nominal => bagiBulat(tagih * m.biaya.nilai, 1000),
    };
    return HasilItem(
      jumlahTagih: tagih,
      subtotalRp: subtotal,
      biayaKelasRp: biaya,
    );
  }

  /// Melempar [ArgumentError] bila diskon membuat total negatif
  /// (US-501 KP4) — layar memeriksanya lebih dulu dengan [validasiDiskon].
  static HasilOrder hitung(
    List<MasukanItem> item, {
    Diskon diskon = Diskon.tidakAda,
  }) {
    final hasil = [for (final m in item) hitungItem(m)];
    final subtotal = hasil.fold(0, (a, h) => a + h.subtotalRp);
    final biaya = hasil.fold(0, (a, h) => a + h.biayaKelasRp);
    final galat = validasiDiskon(diskon, subtotal + biaya);
    if (galat != null) throw ArgumentError(galat);
    return HasilOrder(
      item: hasil,
      subtotalRp: subtotal,
      biayaKelasRp: biaya,
      diskonRp: diskonRp(diskon, subtotal + biaya),
    );
  }

  static int diskonRp(Diskon d, int sebelumDiskonRp) =>
      d.persen ? bagiBulat(sebelumDiskonRp * d.nilai, 10000) : d.nilai;

  static String? validasiDiskon(Diskon d, int sebelumDiskonRp) {
    if (d.nilai < 0) return 'Diskon tidak boleh negatif';
    if (d.persen && d.nilai > 10000) return 'Diskon maksimal 100%';
    if (!d.persen && d.nilai > sebelumDiskonRp) {
      return 'Diskon melebihi total';
    }
    return null;
  }

  /// Pembagian bilangan bulat non-negatif, dibulatkan ke terdekat
  /// (setengah ke atas).
  static int bagiBulat(int a, int b) => (a + b ~/ 2) ~/ b;
}
