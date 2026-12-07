/// Nomor nota (US-203 KP2, P-02, ARSITEKTUR A5.3).
///
/// Bentuk: `PREFIX-YYYYMMDD-NNNN`, nomor urut reset setiap hari.
/// Bawaan prefix: `BRS`.
class FormatNota {
  const FormatNota._();

  static const String prefixBawaan = 'BRS';
  static const int panjangPrefixMaks = 6;

  /// `BRS`, `20270111`, `1` → `BRS-20270111-0001`.
  static String bentuk(String prefix, DateTime tanggal, int urut) {
    if (urut < 1) throw ArgumentError.value(urut, 'urut', 'mulai dari 1');
    final ymd =
        '${tanggal.year.toString().padLeft(4, '0')}'
        '${tanggal.month.toString().padLeft(2, '0')}'
        '${tanggal.day.toString().padLeft(2, '0')}';
    return '${normalisasiPrefix(prefix)}-$ymd-${urut.toString().padLeft(4, '0')}';
  }

  /// Huruf besar, tanpa spasi. Kosong → bawaan.
  static String normalisasiPrefix(String prefix) {
    final p = prefix.trim().toUpperCase();
    return p.isEmpty ? prefixBawaan : p;
  }

  /// Pesan galat atau `null` bila valid. Hanya huruf A–Z dan angka.
  static String? validasiPrefix(String prefix) {
    final p = prefix.trim().toUpperCase();
    if (p.isEmpty) return 'Prefix wajib diisi';
    if (p.length > panjangPrefixMaks) {
      return 'Prefix maksimal $panjangPrefixMaks karakter';
    }
    if (!RegExp(r'^[A-Z0-9]+$').hasMatch(p)) {
      return 'Hanya huruf dan angka, tanpa spasi atau simbol';
    }
    return null;
  }
}
