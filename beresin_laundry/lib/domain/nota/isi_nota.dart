/// Isi nota & label (PRD E11: US-1102..1105, BRD BR-PRT-02..05).
///
/// Dart murni. Nota disusun sebagai daftar baris abstrak lalu:
/// - diubah ke perintah ESC/POS untuk printer thermal (`escpos.dart`), dan
/// - digambar ulang di layar sebagai gambar untuk dibagikan (P-26).
/// Keduanya memakai [TataNota.baris] sehingga isinya sama persis.
library;

import '../../core/format.dart';
import '../bayar/aturan_bayar.dart';

enum RataNota { kiri, tengah }

sealed class BarisNota {
  const BarisNota();
}

/// Teks satu paragraf (dibungkus otomatis bila terlalu panjang).
class TeksNota extends BarisNota {
  const TeksNota(
    this.teks, {
    this.rata = RataNota.kiri,
    this.tebal = false,
    this.besar = false,
  });
  final String teks;
  final RataNota rata;
  final bool tebal;

  /// Huruf dua kali lebar & tinggi (kolom jadi separuh).
  final bool besar;
}

/// Label di kiri, nilai rata kanan.
class DuaKolomNota extends BarisNota {
  const DuaKolomNota(this.kiri, this.kanan, {this.tebal = false});
  final String kiri;
  final String kanan;
  final bool tebal;
}

class GarisNota extends BarisNota {
  const GarisNota();
}

/// Tempat logo usaha (dilewati bila tidak ada logo).
class LogoNota extends BarisNota {
  const LogoNota();
}

/// Lebar kertas: 58 mm = 32 kolom, 80 mm = 48 kolom (font A).
class LebarKertas {
  const LebarKertas._();
  static int kolom(int lebarMm) => lebarMm >= 80 ? 48 : 32;

  /// Lebar titik printer untuk gambar (203 dpi).
  static int titik(int lebarMm) => lebarMm >= 80 ? 576 : 384;
}

// ------------------------------------------------------------------ data

class UsahaNota {
  const UsahaNota({
    required this.nama,
    this.alamat,
    this.noHp,
    this.syarat,
    this.adaLogo = false,
  });
  final String nama;
  final String? alamat;
  final String? noHp;

  /// S&K yang sudah jadi (bawaan atau isian owner). Kosong = tidak dicetak.
  final String? syarat;
  final bool adaLogo;
}

class ItemNota {
  const ItemNota({
    required this.nama,
    required this.jumlah,
    required this.hargaRp,
    required this.subtotalRp,
  });
  final String nama;

  /// `5,2 kg` / `2 pcs`.
  final String jumlah;
  final int hargaRp;
  final int subtotalRp;
}

class BayarNota {
  const BayarNota({
    required this.jenis,
    required this.metode,
    required this.nominalRp,
    required this.waktu,
    this.diterimaRp,
    this.kembalianRp,
  });
  final String jenis;
  final MetodeBayar metode;
  final int nominalRp;
  final DateTime waktu;
  final int? diterimaRp;
  final int? kembalianRp;
}

class OrderNota {
  const OrderNota({
    required this.noNota,
    required this.dibuat,
    required this.namaPelanggan,
    this.noHp,
    required this.kelas,
    required this.item,
    required this.subtotalRp,
    this.biayaKelasRp = 0,
    this.diskonRp = 0,
    required this.totalRp,
    this.pembayaran = const [],
    this.noAntrian,
    required this.estimasi,
    this.kondisi = const [],
    this.catatanKondisi,
    this.jumlahPotong,
  });
  final String noNota;
  final DateTime dibuat;
  final String namaPelanggan;
  final String? noHp;
  final String kelas;
  final List<ItemNota> item;
  final int subtotalRp;
  final int biayaKelasRp;
  final int diskonRp;
  final int totalRp;

  /// Pembayaran yang berlaku (tanpa yang dibatalkan).
  final List<BayarNota> pembayaran;
  final int? noAntrian;
  final DateTime estimasi;
  final List<String> kondisi;
  final String? catatanKondisi;
  final int? jumlahPotong;

  int get dibayarRp => pembayaran.fold(
    0,
    (a, b) =>
        b.jenis == JenisBayar.pengembalian ? a - b.nominalRp : a + b.nominalRp,
  );

  int get sisaRp {
    final s = totalRp - dibayarRp;
    return s < 0 ? 0 : s;
  }
}

// --------------------------------------------------------------- susunan

class SyaratNota {
  const SyaratNota._();

  /// P-25: S&K bawaan; batas hari mengikuti pengaturan Perlu Tindak Lanjut.
  static String bawaan(int batasTindakLanjutHari) =>
      'Cucian yang tidak diambil lebih dari $batasTindakLanjutHari hari di '
      'luar tanggung jawab kami. Kerusakan/luntur akibat sifat bahan bukan '
      'tanggung jawab laundry. Komplain maks. 1x24 jam setelah diambil, '
      'dengan menunjukkan nota.';

  /// `null` di database = belum pernah diatur → bawaan. Teks kosong = owner
  /// sengaja mengosongkan.
  static String? berlaku(String? isian, int batasTindakLanjutHari) =>
      isian == null ? bawaan(batasTindakLanjutHari) : isian.trim();
}

/// P-08: no. HP pelanggan disamarkan sebagian: `08123456789` →
/// `0812****789`.
String samarkanHp(String noHp) {
  final d = noHp.replaceAll(RegExp(r'[^0-9]'), '');
  if (d.length < 8) return d;
  return '${d.substring(0, 4)}${'*' * (d.length - 7)}'
      '${d.substring(d.length - 3)}';
}

/// `11/01/27 08.15`.
String _tanggalNota(DateTime t) =>
    '${t.day.toString().padLeft(2, '0')}/'
    '${t.month.toString().padLeft(2, '0')}/'
    '${(t.year % 100).toString().padLeft(2, '0')} ${formatJam(t)}';

List<BarisNota> _kepala(UsahaNota u, {required bool cetakUlang}) => [
  if (u.adaLogo) const LogoNota(),
  TeksNota(u.nama, rata: RataNota.tengah, tebal: true),
  if ((u.alamat ?? '').trim().isNotEmpty)
    TeksNota(u.alamat!.trim(), rata: RataNota.tengah),
  if ((u.noHp ?? '').trim().isNotEmpty)
    TeksNota('HP ${u.noHp!.trim()}', rata: RataNota.tengah),
  const GarisNota(),
  if (cetakUlang) ...const [
    TeksNota('*** CETAK ULANG ***', rata: RataNota.tengah, tebal: true),
  ],
];

class NotaTerima {
  const NotaTerima._();

  /// US-1102 KP1.
  static List<BarisNota> susun(
    UsahaNota u,
    OrderNota o, {
    bool cetakUlang = false,
  }) {
    final status = AturanBayar.status(o.totalRp, o.dibayarRp);
    return [
      ..._kepala(u, cetakUlang: cetakUlang),
      const TeksNota('NOTA TERIMA', rata: RataNota.tengah, tebal: true),
      DuaKolomNota('No. Nota', o.noNota),
      DuaKolomNota('Tanggal', _tanggalNota(o.dibuat)),
      DuaKolomNota('Pelanggan', o.namaPelanggan),
      if (o.noHp != null) DuaKolomNota('No. HP', samarkanHp(o.noHp!)),
      DuaKolomNota('Kelas', o.kelas),
      const GarisNota(),
      for (final i in o.item) ...[
        TeksNota(i.nama),
        DuaKolomNota(
          '  ${i.jumlah} x ${formatRupiah(i.hargaRp)}',
          formatRupiah(i.subtotalRp),
        ),
      ],
      const GarisNota(),
      DuaKolomNota('Subtotal', formatRupiah(o.subtotalRp)),
      if (o.biayaKelasRp > 0)
        DuaKolomNota('Biaya kelas', formatRupiah(o.biayaKelasRp)),
      if (o.diskonRp > 0)
        DuaKolomNota('Diskon', '-${formatRupiah(o.diskonRp)}'),
      DuaKolomNota('TOTAL', formatRupiah(o.totalRp), tebal: true),
      for (final b in o.pembayaran)
        DuaKolomNota(
          '${JenisBayar.label(b.jenis)} ${b.metode.label}',
          b.jenis == JenisBayar.pengembalian
              ? '-${formatRupiah(b.nominalRp)}'
              : formatRupiah(b.nominalRp),
        ),
      if (o.pembayaran.length == 1 &&
          o.pembayaran.first.diterimaRp != null &&
          (o.pembayaran.first.kembalianRp ?? 0) > 0) ...[
        DuaKolomNota('Tunai', formatRupiah(o.pembayaran.first.diterimaRp!)),
        DuaKolomNota('Kembali', formatRupiah(o.pembayaran.first.kembalianRp!)),
      ],
      if (status != StatusBayar.lunas)
        DuaKolomNota('Sisa tagihan', formatRupiah(o.sisaRp), tebal: true),
      TeksNota(
        status == StatusBayar.lunas
            ? 'LUNAS'
            : status == StatusBayar.sebagian
            ? 'BELUM LUNAS (DP)'
            : 'BAYAR SAAT AMBIL',
        rata: RataNota.tengah,
        tebal: true,
      ),
      const GarisNota(),
      if (o.noAntrian != null)
        TeksNota(
          'No. Antrian ${o.noAntrian}',
          rata: RataNota.tengah,
          tebal: true,
          besar: true,
        ),
      const TeksNota('Estimasi selesai', rata: RataNota.tengah),
      TeksNota(
        formatTanggalWaktu(o.estimasi),
        rata: RataNota.tengah,
        tebal: true,
      ),
      if (o.kondisi.isNotEmpty ||
          o.catatanKondisi != null ||
          o.jumlahPotong != null) ...[
        const GarisNota(),
        if (o.jumlahPotong != null)
          TeksNota('Jumlah: ${o.jumlahPotong} potong'),
        if (o.kondisi.isNotEmpty) TeksNota('Kondisi: ${o.kondisi.join(', ')}'),
        if (o.catatanKondisi != null) TeksNota('Catatan: ${o.catatanKondisi}'),
      ],
      if ((u.syarat ?? '').isNotEmpty) ...[
        const GarisNota(),
        TeksNota(u.syarat!),
      ],
      const GarisNota(),
      const TeksNota('Terima kasih', rata: RataNota.tengah),
    ];
  }
}

class LabelCucian {
  const LabelCucian._();

  /// US-1103 KP1: satu label per kantong.
  static List<BarisNota> susun(
    OrderNota o, {
    required int kantong,
    required int jumlahKantong,
    bool cetakUlang = false,
  }) => [
    if (cetakUlang) const TeksNota('CETAK ULANG', rata: RataNota.tengah),
    TeksNota(o.noNota, rata: RataNota.tengah, tebal: true),
    TeksNota(o.namaPelanggan, rata: RataNota.tengah, tebal: true, besar: true),
    TeksNota(o.kelas, rata: RataNota.tengah),
    TeksNota(
      'Selesai ${formatTanggalWaktu(o.estimasi)}',
      rata: RataNota.tengah,
    ),
    TeksNota(
      'Kantong $kantong dari $jumlahKantong',
      rata: RataNota.tengah,
      tebal: true,
    ),
    const GarisNota(),
  ];

  static const jumlahKantongMaks = 20;

  static String? validasiJumlah(int? n) {
    if (n == null || n < 1) return 'Minimal 1 kantong';
    if (n > jumlahKantongMaks) return 'Maksimal $jumlahKantongMaks kantong';
    return null;
  }
}

class NotaPengambilan {
  const NotaPengambilan._();

  /// US-1104 KP1. [diterimaSaatAmbil] = pembayaran yang dicatat saat
  /// pengambilan (pelunasan).
  static List<BarisNota> susun(
    UsahaNota u,
    OrderNota o, {
    required DateTime diambilPada,
    String? pengambil,
    List<BayarNota> diterimaSaatAmbil = const [],
    bool cetakUlang = false,
  }) => [
    ..._kepala(u, cetakUlang: cetakUlang),
    const TeksNota('NOTA PENGAMBILAN', rata: RataNota.tengah, tebal: true),
    DuaKolomNota('No. Nota', o.noNota),
    DuaKolomNota('Diambil', _tanggalNota(diambilPada)),
    DuaKolomNota('Pelanggan', o.namaPelanggan),
    if (pengambil != null && pengambil.trim().isNotEmpty)
      DuaKolomNota('Diambil oleh', pengambil.trim()),
    const GarisNota(),
    DuaKolomNota('Total', formatRupiah(o.totalRp)),
    for (final b in diterimaSaatAmbil) ...[
      DuaKolomNota('Dibayar ${b.metode.label}', formatRupiah(b.nominalRp)),
      if (b.diterimaRp != null && (b.kembalianRp ?? 0) > 0) ...[
        DuaKolomNota('Tunai', formatRupiah(b.diterimaRp!)),
        DuaKolomNota('Kembali', formatRupiah(b.kembalianRp!)),
      ],
    ],
    const TeksNota('LUNAS', rata: RataNota.tengah, tebal: true, besar: true),
    const GarisNota(),
    const TeksNota('Terima kasih', rata: RataNota.tengah),
  ];
}

// ------------------------------------------------------------- tata letak

/// Satu baris cetak siap pakai (sudah dipotong sesuai lebar kertas).
class BarisCetak {
  const BarisCetak(
    this.teks, {
    this.rata = RataNota.kiri,
    this.tebal = false,
    this.besar = false,
    this.logo = false,
  });
  final String teks;
  final RataNota rata;
  final bool tebal;
  final bool besar;
  final bool logo;

  @override
  String toString() => logo ? '[LOGO]' : teks;
}

class TataNota {
  const TataNota._();

  /// Memecah baris abstrak menjadi baris cetak untuk [kolom] karakter.
  static List<BarisCetak> baris(List<BarisNota> isi, int kolom) {
    final hasil = <BarisCetak>[];
    for (final b in isi) {
      switch (b) {
        case LogoNota():
          hasil.add(const BarisCetak('', logo: true));
        case GarisNota():
          hasil.add(BarisCetak('-' * kolom));
        case TeksNota():
          final lebar = b.besar ? kolom ~/ 2 : kolom;
          for (final t in bungkus(ascii(b.teks), lebar)) {
            hasil.add(
              BarisCetak(t, rata: b.rata, tebal: b.tebal, besar: b.besar),
            );
          }
        case DuaKolomNota():
          final kiri = ascii(b.kiri);
          final kanan = ascii(b.kanan);
          if (kiri.length + 1 + kanan.length <= kolom) {
            hasil.add(
              BarisCetak(
                kiri + ' ' * (kolom - kiri.length - kanan.length) + kanan,
                tebal: b.tebal,
              ),
            );
          } else {
            // Nilai panjang (mis. nama) pindah ke baris berikut, rata kanan.
            for (final t in bungkus(kiri, kolom)) {
              hasil.add(BarisCetak(t, tebal: b.tebal));
            }
            for (final t in bungkus(kanan, kolom)) {
              hasil.add(BarisCetak(t.padLeft(kolom), tebal: b.tebal));
            }
          }
      }
    }
    return hasil;
  }

  /// Teks polos untuk uji & pratinjau (rata tengah diberi spasi).
  static List<String> teks(List<BarisNota> isi, int kolom) => [
    for (final b in baris(isi, kolom))
      if (b.logo)
        '[LOGO]'
      else if (b.rata == RataNota.tengah)
        _tengah(b.teks, b.besar ? kolom ~/ 2 : kolom)
      else
        b.teks,
  ];

  static String _tengah(String t, int kolom) {
    final kiri = (kolom - t.length) ~/ 2;
    return kiri <= 0 ? t : ' ' * kiri + t;
  }

  /// Bungkus per kata; kata yang lebih panjang dari [kolom] dipotong.
  static List<String> bungkus(String teks, int kolom) {
    final hasil = <String>[];
    for (final paragraf in teks.split('\n')) {
      var baris = '';
      for (var kata in paragraf.split(' ')) {
        if (kata.isEmpty) continue;
        while (kata.length > kolom) {
          if (baris.isNotEmpty) {
            hasil.add(baris);
            baris = '';
          }
          hasil.add(kata.substring(0, kolom));
          kata = kata.substring(kolom);
        }
        if (baris.isEmpty) {
          baris = kata;
        } else if (baris.length + 1 + kata.length <= kolom) {
          baris = '$baris $kata';
        } else {
          hasil.add(baris);
          baris = kata;
        }
      }
      hasil.add(baris);
    }
    return hasil;
  }

  /// Printer thermal murah hanya punya huruf ASCII: ganti tanda khusus.
  static String ascii(String s) {
    const ganti = {
      '·': '-',
      '–': '-',
      '—': '-',
      '×': 'x',
      '‘': "'",
      '’': "'",
      '“': '"',
      '”': '"',
      '…': '...',
      '≤': '<=',
      '≥': '>=',
      '²': '2',
      'é': 'e',
      'è': 'e',
    };
    final b = StringBuffer();
    for (final r in s.runes) {
      final c = String.fromCharCode(r);
      if (r >= 32 && r < 127) {
        b.write(c);
      } else if (r == 10) {
        b.write('\n');
      } else {
        b.write(ganti[c] ?? '?');
      }
    }
    return b.toString();
  }
}
