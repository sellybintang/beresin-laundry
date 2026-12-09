import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import '../../platform/penyimpan_kunci.dart';
import '../repository/backup_repository.dart';
import 'app_database.dart';
import 'enkripsi.dart';

/// Nama file database di folder data aplikasi.
const namaDatabase = 'beresin_laundry';

/// Membuka database terenkripsi milik aplikasi.
Future<AppDatabase> bukaDatabase(PenyimpanKunci penyimpanKunci) async {
  final kunci = await penyimpanKunci.ambilAtauBuatKunciDatabase();
  // US-1203: data pulihan disiapkan sebelum aplikasi dibuka ulang.
  BackupRepository.terapkanPulihanBilaAda(
    await getApplicationDocumentsDirectory(),
  );
  return AppDatabase(
    driftDatabase(
      name: namaDatabase,
      native: DriftNativeOptions(
        setup: (db) => EnkripsiDatabase.pasangKunci(db, kunci),
      ),
    ),
  );
}
