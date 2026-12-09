/// Aturan pembayaran (PRD E8: US-801, 802, 805; BRD BR-PAY-01..05).
///
/// Dart murni: tanpa Flutter & database, diuji di `test/domain/bayar/`.
library;

/// BR-PAY-02: metode bayar yang dicatat.
enum MetodeBayar {
  tunai('tunai', 'Tunai'),
  transfer('transfer', 'Transfer'),
  qris('qris', 'QRIS'),
  ewallet('ewallet', 'E-wallet');

  const MetodeBayar(this.kode, this.label);
  final String kode;
  final String label;

  static MetodeBayar dariKode(String k) =>
      values.firstWhere((m) => m.kode == k, orElse: () => tunai);
}

/// BR-PAY-01: waktu bayar saat order dibuat.
enum WaktuBayar {
  lunas('Lunas'),
  dp('DP'),
  saatAmbil('Bayar saat ambil');

  const WaktuBayar(this.label);
  final String label;
}

/// Jenis baris pembayaran (ARSITEKTUR B4 `pembayaran.jenis`).
class JenisBayar {
  const JenisBayar._();
  static const dp = 'dp';
  static const lunas = 'lunas';
  static const pelunasan = 'pelunasan';
  static const tambahan = 'tambahan';
  static const pengembalian = 'pengembalian';

  static String label(String j) => switch (j) {
    dp => 'DP',
    lunas => 'Lunas',
    pelunasan => 'Pelunasan',
    tambahan => 'Pembayaran',
    pengembalian => 'Pengembalian dana',
    _ => j,
  };
}

/// Status bayar order (US-701 KP1).
enum StatusBayar {
  lunas('Lunas'),
  sebagian('DP'),
  belum('Belum bayar');

  const StatusBayar(this.label);
  final String label;
}

/// Satu pembayaran yang akan dicatat.
class InputBayar {
  const InputBayar({
    required this.metode,
    required this.nominalRp,
    this.diterimaRp,
  });

  final MetodeBayar metode;

  /// Yang masuk ke tagihan (tanpa kembalian).
  final int nominalRp;

  /// Uang yang diserahkan pelanggan (hanya tunai). `null` = pas.
  final int? diterimaRp;

  int get kembalianRp => AturanBayar.kembalian(this);
}

/// Pilihan di layar pembayaran order baru (SCR-09).
class PilihanBayar {
  const PilihanBayar._(this.waktu, this.bayar);

  const PilihanBayar.saatAmbil() : this._(WaktuBayar.saatAmbil, null);

  const PilihanBayar.lunas(InputBayar bayar) : this._(WaktuBayar.lunas, bayar);

  const PilihanBayar.dp(InputBayar bayar) : this._(WaktuBayar.dp, bayar);

  /// UF-02: Lunas Tunai Pas, 1 ketukan.
  factory PilihanBayar.lunasTunaiPas(int totalRp) => PilihanBayar.lunas(
    InputBayar(metode: MetodeBayar.tunai, nominalRp: totalRp),
  );

  final WaktuBayar waktu;
  final InputBayar? bayar;

  String? validasi(int totalRp) => switch (waktu) {
    WaktuBayar.saatAmbil => null,
    WaktuBayar.lunas => AturanBayar.validasiLunas(bayar!, totalRp),
    WaktuBayar.dp => AturanBayar.validasiDp(bayar!, totalRp),
  };

  /// Jenis baris yang dicatat, atau `null` bila tidak ada pembayaran.
  String? get jenis => switch (waktu) {
    WaktuBayar.saatAmbil => null,
    WaktuBayar.lunas => JenisBayar.lunas,
    WaktuBayar.dp => JenisBayar.dp,
  };
}

class AturanBayar {
  const AturanBayar._();

  /// BR-PAY-03: kembalian tunai. Non-tunai selalu 0.
  static int kembalian(InputBayar b) {
    if (b.metode != MetodeBayar.tunai || b.diterimaRp == null) return 0;
    final k = b.diterimaRp! - b.nominalRp;
    return k < 0 ? 0 : k;
  }

  static String? _validasiUang(InputBayar b) {
    if (b.nominalRp <= 0) return 'Nominal harus lebih dari Rp 0';
    if (b.metode == MetodeBayar.tunai &&
        b.diterimaRp != null &&
        b.diterimaRp! < b.nominalRp) {
      return 'Uang diterima kurang dari nominal';
    }
    return null;
  }

  /// US-801 KP3: pada opsi Lunas, nominal kurang dari tagihan ditolak.
  static String? validasiLunas(InputBayar b, int tagihanRp) {
    if (tagihanRp <= 0) return 'Tidak ada tagihan';
    if (b.nominalRp != tagihanRp) {
      return 'Lunas harus sebesar tagihan';
    }
    if (b.metode == MetodeBayar.tunai &&
        b.diterimaRp != null &&
        b.diterimaRp! < tagihanRp) {
      return 'Uang diterima kurang dari tagihan';
    }
    return null;
  }

  /// P-24: DP bebas, asal lebih dari Rp 0 dan kurang dari total.
  static String? validasiDp(InputBayar b, int totalRp) {
    final g = _validasiUang(b);
    if (g != null) return g;
    if (b.nominalRp >= totalRp) {
      return 'DP harus kurang dari total. Pilih Lunas bila dibayar penuh';
    }
    return null;
  }

  /// US-802 KP1: pembayaran tambahan kapan saja, tidak melebihi sisa.
  static String? validasiTambahan(InputBayar b, int sisaRp) {
    if (sisaRp <= 0) return 'Order sudah lunas';
    final g = _validasiUang(b);
    if (g != null) return g;
    if (b.nominalRp > sisaRp) return 'Melebihi sisa tagihan';
    return null;
  }

  /// P-23: pengembalian saat order dibatalkan, Rp 0 sampai yang sudah
  /// dibayar.
  static String? validasiPengembalian(int nominalRp, int dibayarRp) {
    if (nominalRp < 0) return 'Nominal tidak valid';
    if (nominalRp > dibayarRp) {
      return 'Melebihi yang sudah dibayar';
    }
    return null;
  }

  /// Jenis baris untuk pembayaran sesudah order dibuat.
  static String jenisTambahan(int nominalRp, int sisaRp) =>
      nominalRp >= sisaRp ? JenisBayar.pelunasan : JenisBayar.tambahan;

  static StatusBayar status(int totalRp, int dibayarRp) {
    if (dibayarRp >= totalRp) return StatusBayar.lunas;
    if (dibayarRp > 0) return StatusBayar.sebagian;
    return StatusBayar.belum;
  }

  /// US-802 KP2: umur piutang dalam hari kalender sejak order dibuat.
  static int umurHari(DateTime dibuat, DateTime sekarang) {
    final a = DateTime(dibuat.year, dibuat.month, dibuat.day);
    final b = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final h = b.difference(a).inHours;
    // Pembulatan aman untuk pergantian jam musim panas (bila ada).
    final hari = (h + 12) ~/ 24;
    return hari < 0 ? 0 : hari;
  }
}
