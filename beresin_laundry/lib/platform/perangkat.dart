import 'package:flutter/services.dart';

/// Akses kecil ke pengaturan Android untuk panduan penghemat baterai
/// (P-22): tanpa izin ini, sebagian merek HP menunda/membuang notifikasi
/// saat aplikasi ditutup. Diimplementasikan di `MainActivity.kt`.
class Perangkat {
  const Perangkat();

  static const _kanal = MethodChannel('id.beresin.laundry/perangkat');

  Future<T?> _panggil<T>(String metode, [Object? argumen]) async {
    try {
      return await _kanal.invokeMethod<T>(metode, argumen);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Merek HP (huruf kecil), mis. `xiaomi`, `samsung`, `oppo`.
  Future<String> merek() async =>
      (await _panggil<String>('merek'))?.toLowerCase() ?? '';

  /// `true` bila BeresIn sudah dikecualikan dari optimasi baterai.
  Future<bool> bebasOptimasiBaterai() async =>
      await _panggil<bool>('bebasOptimasiBaterai') ?? true;

  /// Dialog sistem "Izinkan BeresIn berjalan di latar belakang?".
  Future<void> mintaBebasOptimasiBaterai() =>
      _panggil<void>('mintaBebasOptimasiBaterai');

  /// Halaman Info aplikasi BeresIn di Pengaturan HP.
  Future<void> bukaInfoAplikasi() => _panggil<void>('bukaInfoAplikasi');

  /// Halaman "Mulai otomatis"/Autostart khusus merek. `false` bila HP ini
  /// tidak punya halaman tersebut (lalu dibuka Info aplikasi).
  Future<bool> bukaMulaiOtomatis() async =>
      await _panggil<bool>('bukaMulaiOtomatis') ?? false;

  /// US-704 KP2: buka aplikasi telepon dengan nomor terisi.
  Future<bool> telepon(String noHp) async =>
      await _panggil<bool>('telepon', {'no': noHp}) ?? false;

  /// Android ID aplikasi: sumber ID Perangkat (LISENSI bagian 3).
  Future<String> androidId() async => await _panggil<String>('androidId') ?? '';

  /// Versi APK terpasang, mis. (nama: '1.0.0', kode: 6).
  Future<({String nama, int kode})> versiAplikasi() async {
    final m = await _panggil<Map<Object?, Object?>>('versiAplikasi');
    return (
      nama: (m?['nama'] as String?) ?? '',
      kode: (m?['kode'] as num?)?.toInt() ?? 0,
    );
  }

  /// SHA-256 sertifikat penanda tangan APK (L-04), `null` bila tak terbaca.
  Future<String?> sidikSertifikat() => _panggil<String>('sidikSertifikat');

  /// US-101 KP4: buka aplikasi email dengan subjek & isi terisi.
  Future<bool> kirimEmail(String kepada, String subjek, String isi) async =>
      await _panggil<bool>('kirimEmail', {
        'kepada': kepada,
        'subjek': subjek,
        'isi': isi,
      }) ??
      false;

  /// Membuka ulang aplikasi dari awal (setelah pulihkan backup).
  Future<void> mulaiUlang() => _panggil<void>('mulaiUlang');
}

/// Panduan per merek HP sasaran (P-22).
class PanduanBaterai {
  const PanduanBaterai(
    this.merek,
    this.langkah, {
    this.adaMulaiOtomatis = false,
  });

  final String merek;
  final List<String> langkah;
  final bool adaMulaiOtomatis;

  static const umum = PanduanBaterai('HP Android', [
    'Tekan "Matikan penghemat baterai" di atas lalu pilih Izinkan.',
    'Bila notifikasi masih telat: Pengaturan HP › Aplikasi › BeresIn › '
        'Baterai › pilih "Tidak dibatasi".',
  ]);

  static PanduanBaterai untuk(String merek) {
    final m = merek.toLowerCase();
    if (['xiaomi', 'redmi', 'poco'].any(m.contains)) {
      return const PanduanBaterai('Xiaomi / Redmi / POCO', [
        'Tekan "Buka Mulai otomatis" lalu aktifkan BeresIn.',
        'Info aplikasi › Penghemat baterai › pilih "Tanpa batasan".',
        'Di layar aplikasi terbaru, tekan lama BeresIn lalu pilih ikon gembok '
            'agar tidak ikut dibersihkan.',
      ], adaMulaiOtomatis: true);
    }
    if (m.contains('samsung')) {
      return const PanduanBaterai('Samsung', [
        'Info aplikasi › Baterai › pilih "Tidak dibatasi".',
        'Pengaturan › Perawatan baterai & perangkat › Baterai › Batas '
            'penggunaan latar belakang: pastikan BeresIn tidak ada di '
            '"Aplikasi tidur" atau "Aplikasi tidur nyenyak".',
      ]);
    }
    if (['oppo', 'realme', 'oneplus'].any(m.contains)) {
      return const PanduanBaterai('Oppo / Realme / OnePlus', [
        'Info aplikasi › Penggunaan baterai › aktifkan "Izinkan aktivitas '
            'latar belakang" dan "Izinkan mulai otomatis".',
        'Di layar aplikasi terbaru, tekan lama BeresIn lalu pilih "Kunci".',
      ], adaMulaiOtomatis: true);
    }
    if (['vivo', 'iqoo'].any(m.contains)) {
      return const PanduanBaterai('Vivo / iQOO', [
        'Pengaturan › Baterai › Konsumsi daya latar belakang tinggi › '
            'aktifkan BeresIn.',
        'i Manager › Manajemen aplikasi › Mulai otomatis › aktifkan BeresIn.',
      ], adaMulaiOtomatis: true);
    }
    if (['infinix', 'tecno', 'itel', 'transsion'].any(m.contains)) {
      return const PanduanBaterai('Infinix / Tecno / itel', [
        'Phone Master › Peluncuran otomatis › aktifkan BeresIn.',
        'Info aplikasi › Baterai › pilih "Tidak dibatasi".',
      ], adaMulaiOtomatis: true);
    }
    if (['huawei', 'honor'].any(m.contains)) {
      return const PanduanBaterai('Huawei / Honor', [
        'Pengaturan › Baterai › Peluncuran aplikasi › BeresIn › matikan '
            '"Kelola otomatis", lalu aktifkan ketiga pilihan.',
      ], adaMulaiOtomatis: true);
    }
    return umum;
  }
}
