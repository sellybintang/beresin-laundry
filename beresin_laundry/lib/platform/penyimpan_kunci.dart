import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../data/db/enkripsi.dart';

/// Tempat menyimpan kunci rahasia perangkat (ARSITEKTUR A2: Android Keystore).
abstract interface class PenyimpanKunci {
  /// Mengambil kunci database; membuat & menyimpan kunci baru bila belum ada.
  Future<String> ambilAtauBuatKunciDatabase();
}

class PenyimpanKunciKeystore implements PenyimpanKunci {
  PenyimpanKunciKeystore([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  static const _kunciDb = 'kunci_database_v1';

  final FlutterSecureStorage _storage;

  @override
  Future<String> ambilAtauBuatKunciDatabase() async {
    final ada = await _storage.read(key: _kunciDb);
    if (ada != null) return ada;
    final baru = EnkripsiDatabase.buatKunciHex();
    await _storage.write(key: _kunciDb, value: baru);
    return baru;
  }
}
