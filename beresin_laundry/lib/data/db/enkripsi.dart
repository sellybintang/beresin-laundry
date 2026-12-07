import 'dart:math';

import 'package:sqlite3/common.dart';

/// Enkripsi database (NFR-05, ARSITEKTUR A6, ADR-08, ADR-09).
///
/// Database memakai SQLite3MultipleCiphers (`hooks.user_defines.sqlite3.source:
/// sqlite3mc` di pubspec). Kuncinya 256-bit acak, disimpan di Android
/// Keystore, dan TIDAK diturunkan dari PIN.
class EnkripsiDatabase {
  const EnkripsiDatabase._();

  static final _polaHex = RegExp(r'^[0-9a-f]{64}$');

  /// Kunci baru: 32 byte acak dalam hex huruf kecil.
  static String buatKunciHex([Random? random]) {
    final r = random ?? Random.secure();
    return List.generate(
      32,
      (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }

  /// Dipanggil tepat setelah file database dibuka, sebelum query lain.
  ///
  /// Melempar [StateError] bila library SQLite yang termuat bukan
  /// SQLite3MultipleCiphers (mis. jatuh ke SQLite bawaan sistem), supaya data
  /// tidak pernah tersimpan tanpa enkripsi.
  static void pasangKunci(CommonDatabase db, String kunciHex) {
    if (!_polaHex.hasMatch(kunciHex)) {
      throw ArgumentError('Format kunci database tidak valid');
    }
    // PRAGMA hexkey tidak membaca file; pada SQLite biasa diabaikan diam-diam.
    db.execute("PRAGMA hexkey = '$kunciHex'");
    try {
      // Menyiapkan query membaca skema → gagal SQLITE_NOTADB bila kunci salah.
      db.select('SELECT sqlite3mc_version(), count(*) FROM sqlite_master');
    } on SqliteException catch (e) {
      if (e.resultCode == _sqliteNotADb) {
        throw StateError('Kunci database salah atau file rusak');
      }
      throw StateError(
        'Library enkripsi database tidak termuat (bukan SQLite3MultipleCiphers)',
      );
    }
  }

  static const _sqliteNotADb = 26;
}
