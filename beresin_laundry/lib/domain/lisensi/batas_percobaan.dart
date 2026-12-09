/// US-102 KP4 / LT-10: setelah 5 kali gagal berturut-turut, tombol
/// Aktifkan dinonaktifkan 1 menit.
class BatasPercobaan {
  const BatasPercobaan({this.gagal = 0, this.terkunciSampai});

  static const maksGagal = 5;
  static const jeda = Duration(minutes: 1);

  final int gagal;
  final DateTime? terkunciSampai;

  bool terkunci(DateTime sekarang) =>
      terkunciSampai != null && sekarang.isBefore(terkunciSampai!);

  Duration sisa(DateTime sekarang) =>
      terkunci(sekarang) ? terkunciSampai!.difference(sekarang) : Duration.zero;

  BatasPercobaan setelahGagal(DateTime sekarang) {
    final n = gagal + 1;
    if (n >= maksGagal) {
      return BatasPercobaan(terkunciSampai: sekarang.add(jeda));
    }
    return BatasPercobaan(gagal: n);
  }

  BatasPercobaan setelahBerhasil() => const BatasPercobaan();
}
