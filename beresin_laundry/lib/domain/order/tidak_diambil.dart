/// Penanda cucian belum diambil (US-704, BR-PCK-04, D-28).
library;

enum PenandaAmbil {
  belumDiambil('Belum Diambil'),
  perluTindakLanjut('Perlu Tindak Lanjut');

  const PenandaAmbil(this.label);
  final String label;
}

class AturanTidakDiambil {
  const AturanTidakDiambil._();

  /// Order *Siap Diambil* yang melewati batas hari dihitung dari estimasi
  /// selesai di nota. [batasBelum] (bawaan 7) < [batasTindakLanjut]
  /// (bawaan 30). `null` = belum perlu ditandai.
  static PenandaAmbil? penanda({
    required bool siapDiambil,
    required DateTime estimasiNota,
    required DateTime sekarang,
    required int batasBelum,
    required int batasTindakLanjut,
  }) {
    if (!siapDiambil) return null;
    final lewat = lewatHari(estimasiNota, sekarang);
    if (lewat >= batasTindakLanjut) return PenandaAmbil.perluTindakLanjut;
    if (lewat >= batasBelum) return PenandaAmbil.belumDiambil;
    return null;
  }

  /// Jumlah hari penuh (24 jam) sejak estimasi selesai; 0 bila belum lewat.
  static int lewatHari(DateTime estimasiNota, DateTime sekarang) {
    if (!sekarang.isAfter(estimasiNota)) return 0;
    return sekarang.difference(estimasiNota).inHours ~/ 24;
  }
}
