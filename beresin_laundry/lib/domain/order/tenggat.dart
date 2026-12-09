/// Penanda tenggat order di daftar order (BR-PRC-03, US-701 KP1, P-21).
enum PenandaTenggat {
  /// Sudah lewat estimasi di nota tetapi belum Siap Diambil.
  terlambat('Terlambat'),

  /// Sisa ≤ 2 jam sebelum estimasi di nota (P-21).
  mendekati('Mendekati tenggat'),

  /// Hasil hitung ulang antrian melewati estimasi di nota (US-608).
  berisiko('Berisiko Terlambat');

  const PenandaTenggat(this.label);
  final String label;
}

class AturanTenggat {
  const AturanTenggat._();

  /// P-21: "mendekati tenggat" bila sisa waktu ≤ 2 jam.
  static const mendekatiSebelum = Duration(hours: 2);

  /// Status yang masih dikejar tenggat (belum Siap Diambil).
  static const statusDikejar = {'diterima', 'antri', 'dicuci', 'diproses'};

  static List<PenandaTenggat> penanda({
    required String status,
    required DateTime estimasiNota,
    required bool berisikoTerlambat,
    required DateTime sekarang,
  }) {
    if (!statusDikejar.contains(status)) return const [];
    if (sekarang.isAfter(estimasiNota)) {
      return const [PenandaTenggat.terlambat];
    }
    return [
      if (estimasiNota.difference(sekarang) <= mendekatiSebelum)
        PenandaTenggat.mendekati,
      if (berisikoTerlambat) PenandaTenggat.berisiko,
    ];
  }
}
