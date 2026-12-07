import 'package:drift_flutter/drift_flutter.dart';

import '../../platform/penyimpan_kunci.dart';
import 'app_database.dart';
import 'enkripsi.dart';

/// Nama file database di folder data aplikasi.
const namaDatabase = 'beresin_laundry';

/// Membuka database terenkripsi milik aplikasi.
Future<AppDatabase> bukaDatabase(PenyimpanKunci penyimpanKunci) async {
  final kunci = await penyimpanKunci.ambilAtauBuatKunciDatabase();
  return AppDatabase(
    driftDatabase(
      name: namaDatabase,
      native: DriftNativeOptions(
        setup: (db) => EnkripsiDatabase.pasangKunci(db, kunci),
      ),
    ),
  );
}
