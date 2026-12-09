/// Crockford Base32 (LISENSI bagian 2): `0–9`, `A–Z` tanpa `I L O U`.
class Base32 {
  const Base32._();

  static const alfabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';

  /// Nilai 0–31 sebuah karakter (sudah dinormalisasi), atau `-1`.
  static int nilai(String c) => alfabet.indexOf(c);

  /// Huruf kapital, `O`→`0`, `I`/`L`→`1`; spasi, baris baru, dan tanda
  /// hubung dibuang. Karakter lain dibiarkan (nanti gagal validasi).
  static String normalisasi(String teks) {
    final b = StringBuffer();
    for (final r in teks.toUpperCase().runes) {
      final c = String.fromCharCode(r);
      if (c.trim().isEmpty || c == '-' || c == '–' || c == '_') continue;
      b.write(switch (c) {
        'O' => '0',
        'I' || 'L' => '1',
        _ => c,
      });
    }
    return b.toString();
  }

  /// `true` bila semua karakter ada di alfabet.
  static bool sah(String teks) => teks.split('').every((c) => nilai(c) >= 0);

  /// Huruf cek: (jumlah nilai karakter) mod 32 (LISENSI bagian 3 & 4).
  static String hurufCek(String data) {
    var jumlah = 0;
    for (final c in data.split('')) {
      final v = nilai(c);
      if (v < 0) throw ArgumentError('Karakter bukan Base32: $c');
      jumlah += v;
    }
    return alfabet[jumlah % 32];
  }

  /// [jumlahBit] bit pertama [bytes] (big-endian) → karakter Base32;
  /// sisa bit karakter terakhir diisi 0.
  static String enkode(List<int> bytes, {int? jumlahBit}) {
    final total = jumlahBit ?? bytes.length * 8;
    final b = StringBuffer();
    for (var i = 0; i < total; i += 5) {
      var v = 0;
      for (var j = 0; j < 5; j++) {
        v <<= 1;
        final bit = i + j;
        if (bit < total && (bytes[bit >> 3] >> (7 - (bit & 7))) & 1 == 1) {
          v |= 1;
        }
      }
      b.write(alfabet[v]);
    }
    return b.toString();
  }

  /// Kebalikan [enkode]: menghasilkan [jumlahByte] byte. `null` bila ada
  /// karakter tidak sah, panjang tidak pas, atau bit sisa bukan 0.
  static List<int>? dekode(String teks, int jumlahByte) {
    final totalBit = jumlahByte * 8;
    if (teks.length != (totalBit + 4) ~/ 5) return null;
    final hasil = List<int>.filled(jumlahByte, 0);
    for (var i = 0; i < teks.length; i++) {
      final v = nilai(teks[i]);
      if (v < 0) return null;
      for (var j = 0; j < 5; j++) {
        final bit = i * 5 + j;
        final satu = (v >> (4 - j)) & 1 == 1;
        if (bit >= totalBit) {
          if (satu) return null;
          continue;
        }
        if (satu) hasil[bit >> 3] |= 1 << (7 - (bit & 7));
      }
    }
    return hasil;
  }

  /// Dikelompokkan per [n] karakter dengan [pemisah].
  static String kelompokkan(String teks, int n, [String pemisah = ' ']) {
    final bagian = <String>[];
    for (var i = 0; i < teks.length; i += n) {
      bagian.add(teks.substring(i, i + n > teks.length ? teks.length : i + n));
    }
    return bagian.join(pemisah);
  }
}
