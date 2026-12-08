import '../kalender/kalender_operasional.dart';

/// Validasi isian order & estimasi sementara (US-501, US-502, SPEC 4.4).
class AturanOrder {
  const AturanOrder._();

  static const int beratMaksG = 500000; // 500 kg per baris
  static const int jumlahMaksMilli = 1000000; // 1.000 satuan per baris
  static const int panjangAlasanMin = 3;
  static const int jumlahPotongMaks = 9999;

  /// Pilihan cepat kondisi cucian (US-502 KP1).
  static const pilihanKondisi = [
    'Noda',
    'Luntur',
    'Robek',
    'Barang di saku',
    'Lainnya',
  ];

  /// P-01: berat manual, **1 desimal**, lebih dari 0.
  static String? validasiBerat(int? beratG) {
    if (beratG == null || beratG <= 0) return 'Isi berat lebih dari 0 kg';
    if (beratG % 100 != 0) return 'Berat maksimal 1 angka di belakang koma';
    if (beratG > beratMaksG) return 'Berat maksimal 500 kg per baris';
    return null;
  }

  /// US-302 KP1: jumlah desimal hanya bila layanan mengizinkan.
  static String? validasiJumlah(int? jumlahMilli, {required bool desimal}) {
    if (jumlahMilli == null || jumlahMilli <= 0) return 'Isi lebih dari 0';
    if (!desimal && jumlahMilli % 1000 != 0) {
      return 'Layanan ini tidak boleh desimal';
    }
    if (desimal && jumlahMilli % 100 != 0) {
      return 'Maksimal 1 angka di belakang koma';
    }
    if (jumlahMilli > jumlahMaksMilli) return 'Jumlah terlalu besar';
    return null;
  }

  /// USERFLOW F02 D1: satu item satuan yang lebih berat dari kapasitas mesin
  /// terbesar tidak bisa dicuci. `null` = boleh.
  static String? validasiBobotItem({
    required int? bobotSetaraG,
    required int? kapasitasTerbesarG,
  }) {
    if (bobotSetaraG == null || kapasitasTerbesarG == null) return null;
    if (bobotSetaraG > kapasitasTerbesarG) {
      return 'Satu item lebih berat dari kapasitas mesin terbesar';
    }
    return null;
  }

  /// US-505 / US-506: alasan wajib.
  static String? validasiAlasan(String? alasan) {
    final a = (alasan ?? '').trim();
    if (a.length < panjangAlasanMin) return 'Alasan wajib diisi';
    return null;
  }

  /// Berat yang masuk mesin (SPEC 3, US-601 KP1): berat kiloan yang pakai
  /// mesin + jumlah × bobot setara untuk satuan yang pakai mesin.
  static int beratMesinG(Iterable<({int beratG, bool kiloan, int? bobotG})> b) {
    var total = 0;
    for (final x in b) {
      if (x.kiloan) {
        total += x.beratG;
      } else if (x.bobotG != null) {
        // jumlah (milli) × bobot (gram) ÷ 1000, dibulatkan ke atas.
        total += (x.beratG * x.bobotG! + 999) ~/ 1000;
      }
    }
    return total;
  }

  /// SPEC 4.4: `estimasiJanji = bukaBerikutnya(tambahJamKalenderTanpaLibur(
  /// dibuat, janjiMinimum))`.
  static DateTime estimasiJanji(
    KalenderOperasional kalender,
    DateTime dibuat,
    int janjiJam,
  ) => kalender.bukaBerikutnya(
    kalender.tambahJamKalenderTanpaLibur(dibuat, janjiJam),
  );

  /// Estimasi di nota **sementara** (Sprint 2, sebelum mesin antrian dibuat
  /// di Sprint 3):
  /// - order tanpa mesin: maks(dibuat + pasca-cuci operasional, janji)
  ///   — sama dengan SPEC TC-15;
  /// - order dengan mesin: janji minimum kelas. Sprint 3 menghitung ulang
  ///   memakai antrian.
  static DateTime estimasiSementara({
    required KalenderOperasional kalender,
    required DateTime dibuat,
    required int janjiJam,
    required int pascaCuciMenit,
    required bool pakaiMesin,
  }) {
    final janji = estimasiJanji(kalender, dibuat, janjiJam);
    if (pakaiMesin) return janji;
    final antrian = kalender.tambahMenitOperasional(dibuat, pascaCuciMenit);
    return antrian.isAfter(janji) ? antrian : janji;
  }
}
