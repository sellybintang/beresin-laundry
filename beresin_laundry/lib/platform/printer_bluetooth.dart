import 'package:flutter/services.dart';

/// Printer yang sudah dipasangkan (paired) di Pengaturan Bluetooth HP.
class PerangkatPrinter {
  const PerangkatPrinter({required this.nama, required this.alamat});
  final String nama;
  final String alamat;
}

class GalatPrinter implements Exception {
  const GalatPrinter(this.pesan);
  final String pesan;
  @override
  String toString() => pesan;
}

/// Jembatan ke printer thermal Bluetooth (US-1101). Diganti tiruan di tes.
abstract interface class LayananPrinter {
  Future<bool> izinDiberikan();
  Future<bool> mintaIzin();
  Future<bool> aktif();
  Future<List<PerangkatPrinter>> daftar();

  /// Melempar [GalatPrinter] bila gagal (printer mati, jauh, dll.).
  Future<void> cetak(String alamat, Uint8List data);
  Future<void> bukaPengaturanBluetooth();
}

class PrinterAndroid implements LayananPrinter {
  const PrinterAndroid();

  static const _kanal = MethodChannel('id.beresin.laundry/printer');

  Future<T?> _panggil<T>(String m, [Object? a]) async {
    try {
      return await _kanal.invokeMethod<T>(m, a);
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<bool> izinDiberikan() async => await _panggil<bool>('izin') ?? false;

  @override
  Future<bool> mintaIzin() async => await _panggil<bool>('mintaIzin') ?? false;

  @override
  Future<bool> aktif() async => await _panggil<bool>('aktif') ?? false;

  @override
  Future<List<PerangkatPrinter>> daftar() async {
    final d = await _panggil<List<Object?>>('daftar') ?? const [];
    return [
      for (final x in d.whereType<Map<Object?, Object?>>())
        PerangkatPrinter(
          nama: '${x['nama'] ?? ''}',
          alamat: '${x['alamat'] ?? ''}',
        ),
    ];
  }

  @override
  Future<void> cetak(String alamat, Uint8List data) async {
    try {
      await _kanal.invokeMethod<bool>('cetak', {
        'alamat': alamat,
        'data': data,
      });
    } on PlatformException catch (e) {
      throw GalatPrinter(switch (e.code) {
        'mati' => 'Bluetooth HP mati. Nyalakan dulu.',
        'izin' => 'Izin Bluetooth belum diberikan.',
        'tanpa_bluetooth' => 'HP ini tidak punya Bluetooth.',
        _ =>
          'Printer tidak tersambung. Pastikan printer menyala, ada kertas, '
              'dan dekat dengan HP.',
      });
    } on MissingPluginException {
      throw const GalatPrinter('Printer tidak tersedia di perangkat ini.');
    }
  }

  @override
  Future<void> bukaPengaturanBluetooth() => _panggil<void>('bukaPengaturan');
}

/// Tiruan untuk tes & mode tanpa printer: menyimpan apa yang dicetak.
class PrinterTiruan implements LayananPrinter {
  PrinterTiruan({
    this.perangkat = const [
      PerangkatPrinter(nama: 'RPP02N', alamat: '00:11:22:33:44:55'),
    ],
  });

  final List<PerangkatPrinter> perangkat;
  final List<Uint8List> tercetak = [];
  bool gagal = false;

  @override
  Future<bool> izinDiberikan() async => true;

  @override
  Future<bool> mintaIzin() async => true;

  @override
  Future<bool> aktif() async => true;

  @override
  Future<List<PerangkatPrinter>> daftar() async => perangkat;

  @override
  Future<void> cetak(String alamat, Uint8List data) async {
    if (gagal) {
      throw const GalatPrinter('Printer tidak tersambung.');
    }
    tercetak.add(data);
  }

  @override
  Future<void> bukaPengaturanBluetooth() async {}
}
