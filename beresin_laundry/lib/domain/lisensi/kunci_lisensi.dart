import 'package:lisensi/lisensi.dart';

/// Versi mayor aplikasi untuk kode aktivasi (US-104, ARSITEKTUR A8).
/// Harus sama dengan MAYOR di `version:` pubspec.
const versiMayorAplikasi = 1;

/// Alamat tujuan tombol "Kirim via Email" di layar Aktivasi (P-28, diubah
/// owner 10 Des 2026 dari uji Sprint 6).
const emailAktivasi = 'beresinadmin@gmail.com';

/// Kunci PUBLIK lisensi produksi (P-27). Kunci rahasianya hanya ada di
/// `D:\beresin-kunci\kunci-rahasia-lisensi.json` (terenkripsi kata sandi
/// owner), tidak pernah di repositori.
const kunciPublikProduksiHex =
    'a31336a6a99f4a02de9ae6a87cfacd36fd6259ac8e067c7c1f3ebf6470680731';

/// SHA-256 sertifikat penanda tangan APK rilis (L-04, keystore
/// `beresin-laundry-upload.jks`). APK yang ditandatangani ulang (dimodifikasi)
/// punya sertifikat lain → aplikasi menolak jalan.
const sidikSertifikatRilis =
    '26e43e7fd4dce6c988455380fda58b5dde31998c4aebb1b81878b94b75432c53';

class KunciLisensi {
  const KunciLisensi._();

  /// Build `prod` memakai kunci produksi; build lain (dev, tes) kunci uji
  /// sehingga kode uji tidak pernah berlaku di `prod` (LT-09).
  static Future<Verifikator> verifikator({required bool produksi}) async {
    if (produksi) {
      if (kunciPublikProduksiHex.length != 64) {
        throw StateError('Kunci publik lisensi produksi belum diisi');
      }
      return Verifikator(
        dariHex(kunciPublikProduksiHex),
        versiMayor: versiMayorAplikasi,
      );
    }
    final uji = await KunciUji.penandatangan();
    return Verifikator(uji.kunciPublik, versiMayor: versiMayorAplikasi);
  }
}
