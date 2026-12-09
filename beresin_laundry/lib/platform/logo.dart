import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../domain/nota/escpos.dart';

/// Logo usaha untuk kepala nota (US-203 KP1).
class LogoUsaha {
  const LogoUsaha._();

  /// Lebar simpan maksimum (cukup untuk kertas 80 mm).
  static const _lebarSimpan = 384;

  /// Tinggi logo di nota (titik printer), agar nota tidak boros kertas.
  static const _tinggiCetakMaks = 160;

  /// Owner memilih gambar dari galeri; disimpan ulang sebagai PNG kecil di
  /// folder aplikasi. `null` bila batal.
  static Future<String?> pilihDanSimpan() async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (x == null) return null;
    final asli = await x.readAsBytes();
    final codec = await ui.instantiateImageCodec(asli);
    final f = (await codec.getNextFrame()).image;
    final lebar = math.min(f.width, _lebarSimpan);
    f.dispose();
    final kecil = await ui.instantiateImageCodec(asli, targetWidth: lebar);
    final g = (await kecil.getNextFrame()).image;
    final png = await g.toByteData(format: ui.ImageByteFormat.png);
    g.dispose();
    if (png == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    // Nama baru setiap kali agar gambar lama di layar tidak tersimpan cache.
    final path = p.join(
      dir.path,
      'logo_${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await File(path).writeAsBytes(png.buffer.asUint8List());
    return path;
  }

  static Future<void> hapusFile(String? path) async {
    if (path == null) return;
    try {
      await File(path).delete();
    } catch (_) {
      // sudah tidak ada
    }
  }

  /// Logo menjadi gambar 1 bit selebar maks. 2/3 kertas.
  static Future<GambarRaster?> keRaster(String path, int lebarTitik) async {
    final f = File(path);
    if (!f.existsSync()) return null;
    final byte = await f.readAsBytes();
    final c0 = await ui.instantiateImageCodec(byte);
    final a = (await c0.getNextFrame()).image;
    var lebar = math.min(a.width, lebarTitik * 2 ~/ 3);
    final tinggi = a.height * lebar / a.width;
    if (tinggi > _tinggiCetakMaks) {
      lebar = (lebar * _tinggiCetakMaks / tinggi).floor();
    }
    a.dispose();
    lebar = math.max(8, lebar);
    final c = await ui.instantiateImageCodec(byte, targetWidth: lebar);
    final g = (await c.getNextFrame()).image;
    final rgba = await g.toByteData(format: ui.ImageByteFormat.rawRgba);
    final w = g.width, h = g.height;
    g.dispose();
    if (rgba == null) return null;
    return GambarRaster.dariRgba(Uint8List.view(rgba.buffer), w, h);
  }
}
