/// Aturan siklus mesin di sekitar jam tutup (BRD 8.2.2, SPEC-Antrian 2.3).
enum AturanJamTutup {
  /// Siklus harus selesai sebelum jam tutup.
  harusSelesai('harus_selesai'),

  /// Siklus boleh selesai paling lambat X menit setelah jam tutup (bawaan).
  toleransi('toleransi'),

  /// Siklus boleh dimulai kapan saja selama masih jam buka.
  bebas('bebas');

  const AturanJamTutup(this.kode);

  /// Nilai yang disimpan di kolom `pengaturan.aturan_jam_tutup`.
  final String kode;

  static AturanJamTutup dariKode(String kode) =>
      AturanJamTutup.values.firstWhere(
        (a) => a.kode == kode,
        orElse: () => AturanJamTutup.toleransi,
      );
}

/// Pengaturan lengkap aturan jam tutup.
class PengaturanJamTutup {
  const PengaturanJamTutup({
    this.aturan = AturanJamTutup.toleransi,
    this.toleransiMenit = toleransiBawaan,
  });

  static const int toleransiBawaan = 30;

  final AturanJamTutup aturan;

  /// Hanya dipakai bila [aturan] = [AturanJamTutup.toleransi].
  final int toleransiMenit;

  @override
  bool operator ==(Object other) =>
      other is PengaturanJamTutup &&
      other.aturan == aturan &&
      other.toleransiMenit == toleransiMenit;

  @override
  int get hashCode => Object.hash(aturan, toleransiMenit);
}
