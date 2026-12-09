import 'dart:io';

import 'package:flutter/services.dart';

/// Backup di folder Documents/BeresIn (P-29) & pemilih berkas (US-1203).
/// Diimplementasikan di `Berkas.kt`.
class DokumenBackup {
  const DokumenBackup({
    required this.id,
    required this.nama,
    required this.ukuran,
    required this.waktu,
  });

  /// Uri `content://` (Android 10+) atau path berkas (Android 8–9).
  final String id;
  final String nama;
  final int ukuran;
  final DateTime waktu;
}

abstract interface class LayananBerkas {
  /// `true` bila boleh menulis ke Documents (selalu `true` di Android 10+).
  Future<bool> izinPenyimpanan();
  Future<bool> mintaIzinPenyimpanan();

  /// Menyalin [sumber] ke Documents/BeresIn/[nama]; mengembalikan id.
  Future<String> simpanDokumen(File sumber, String nama);
  Future<List<DokumenBackup>> daftarDokumen();
  Future<bool> hapusDokumen(String id);

  /// Pemilih berkas sistem; salinan berkas di cache, atau `null` bila batal.
  Future<File?> pilihBerkas();
}

class BerkasAndroid implements LayananBerkas {
  const BerkasAndroid();

  static const _kanal = MethodChannel('id.beresin.laundry/berkas');

  @override
  Future<bool> izinPenyimpanan() async =>
      await _kanal.invokeMethod<bool>('izinPenyimpanan') ?? false;

  @override
  Future<bool> mintaIzinPenyimpanan() async =>
      await _kanal.invokeMethod<bool>('mintaIzinPenyimpanan') ?? false;

  @override
  Future<String> simpanDokumen(File sumber, String nama) async =>
      (await _kanal.invokeMethod<String>('simpanDokumen', {
        'sumber': sumber.path,
        'nama': nama,
      }))!;

  @override
  Future<List<DokumenBackup>> daftarDokumen() async {
    final l = await _kanal.invokeListMethod<Map<Object?, Object?>>(
      'daftarDokumen',
    );
    return [
      for (final m in l ?? const <Map<Object?, Object?>>[])
        DokumenBackup(
          id: m['id']! as String,
          nama: m['nama']! as String,
          ukuran: (m['ukuran']! as num).toInt(),
          waktu: DateTime.fromMillisecondsSinceEpoch(
            (m['waktu']! as num).toInt(),
          ),
        ),
    ];
  }

  @override
  Future<bool> hapusDokumen(String id) async =>
      await _kanal.invokeMethod<bool>('hapusDokumen', {'id': id}) ?? false;

  @override
  Future<File?> pilihBerkas() async {
    final p = await _kanal.invokeMethod<String>('pilihBerkas');
    return p == null ? null : File(p);
  }
}

/// Untuk tes: "Documents" = folder sementara.
class BerkasTiruan implements LayananBerkas {
  BerkasTiruan(this.folder);

  final Directory folder;
  File? dipilih;

  @override
  Future<bool> izinPenyimpanan() async => true;
  @override
  Future<bool> mintaIzinPenyimpanan() async => true;

  @override
  Future<String> simpanDokumen(File sumber, String nama) async {
    folder.createSync(recursive: true);
    return sumber.copySync('${folder.path}/$nama').path;
  }

  @override
  Future<List<DokumenBackup>> daftarDokumen() async => [
    if (folder.existsSync())
      for (final f in folder.listSync().whereType<File>())
        DokumenBackup(
          id: f.path,
          nama: f.uri.pathSegments.last,
          ukuran: f.lengthSync(),
          waktu: f.lastModifiedSync(),
        ),
  ];

  @override
  Future<bool> hapusDokumen(String id) async {
    final f = File(id);
    if (!f.existsSync()) return false;
    f.deleteSync();
    return true;
  }

  @override
  Future<File?> pilihBerkas() async => dipilih;
}
