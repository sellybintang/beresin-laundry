/// Perintah ESC/POS untuk printer thermal Bluetooth 58/80 mm (BR-PRT-01).
///
/// Dart murni: menghasilkan byte yang dikirim apa adanya ke printer.
library;

import 'dart:typed_data';

import 'isi_nota.dart';

/// Gambar hitam-putih 1 bit per titik (untuk logo).
class GambarRaster {
  const GambarRaster({
    required this.lebar,
    required this.tinggi,
    required this.data,
  });

  /// Lebar dalam titik, kelipatan 8.
  final int lebar;
  final int tinggi;

  /// `lebar ~/ 8` byte per baris, bit 1 = hitam, bit tertinggi di kiri.
  final Uint8List data;

  /// Dari piksel RGBA (mis. hasil `Image.toByteData`). Piksel transparan
  /// dianggap putih; ambang kecerahan 128.
  static GambarRaster dariRgba(Uint8List rgba, int lebar, int tinggi) {
    final lebarByte = (lebar + 7) ~/ 8;
    final data = Uint8List(lebarByte * tinggi);
    for (var y = 0; y < tinggi; y++) {
      for (var x = 0; x < lebar; x++) {
        final i = (y * lebar + x) * 4;
        final a = rgba[i + 3];
        // Campur dengan latar putih sesuai transparansi.
        int campur(int c) => (c * a + 255 * (255 - a)) ~/ 255;
        final terang =
            (299 * campur(rgba[i]) +
                587 * campur(rgba[i + 1]) +
                114 * campur(rgba[i + 2])) ~/
            1000;
        if (terang < 128) {
          data[y * lebarByte + (x >> 3)] |= 0x80 >> (x & 7);
        }
      }
    }
    return GambarRaster(lebar: lebarByte * 8, tinggi: tinggi, data: data);
  }
}

class EscPos {
  const EscPos._();

  static const _esc = 0x1B;
  static const _gs = 0x1D;

  static const inisialisasi = [_esc, 0x40];

  /// Byte lengkap satu dokumen: inisialisasi, isi, umpan kertas & potong.
  static Uint8List dokumen(
    List<BarisCetak> baris, {
    GambarRaster? logo,
    int umpanAkhir = 3,
  }) {
    final b = BytesBuilder();
    b.add(inisialisasi);
    // Kode halaman PC437 (ASCII aman di hampir semua printer).
    b.add([_esc, 0x74, 0x00]);
    for (final x in baris) {
      if (x.logo) {
        if (logo != null) {
          b.add([_esc, 0x61, 0x01]);
          b.add(raster(logo));
        }
        continue;
      }
      b.add([_esc, 0x61, x.rata == RataNota.tengah ? 0x01 : 0x00]);
      b.add([_esc, 0x45, x.tebal ? 1 : 0]);
      b.add([_gs, 0x21, x.besar ? 0x11 : 0x00]);
      b.add(x.teks.codeUnits.map((c) => c < 128 ? c : 0x3F).toList());
      b.addByte(0x0A);
    }
    b.add([_esc, 0x61, 0x00, _esc, 0x45, 0, _gs, 0x21, 0]);
    // Umpan kertas agar sobekan melewati isi, lalu potong (bila ada pisau).
    b.add([_esc, 0x64, umpanAkhir]);
    b.add([_gs, 0x56, 0x42, 0x00]);
    return b.toBytes();
  }

  /// `GS v 0`: cetak gambar raster.
  static List<int> raster(GambarRaster g) {
    final lebarByte = g.lebar ~/ 8;
    return [
      _gs, 0x76, 0x30, 0x00, //
      lebarByte & 0xFF, (lebarByte >> 8) & 0xFF,
      g.tinggi & 0xFF, (g.tinggi >> 8) & 0xFF,
      ...g.data,
      0x0A,
    ];
  }
}
