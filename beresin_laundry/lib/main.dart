import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'data/db/koneksi.dart';
import 'data/repository/backup_repository.dart';
import 'platform/logo.dart';
import 'platform/notifikasi_hp.dart';
import 'platform/penyimpan_kunci.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final penyimpan = PenyimpanKunciKeystore();
  final db = await bukaDatabase(penyimpan);
  final kunciDb = await penyimpan.ambilAtauBuatKunciDatabase();
  final notifikasi = await NotifikasiAndroid.siapkan();
  runApp(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        layananNotifikasiProvider.overrideWithValue(notifikasi),
        pemuatLogoProvider.overrideWithValue(LogoUsaha.keRaster),
        // ADR-13: backup memakai salinan database tanpa kunci perangkat.
        penyalinDatabaseProvider.overrideWithValue(
          PenyalinDatabase(kunciHex: kunciDb),
        ),
      ],
      child: const BeresinApp(),
    ),
  );
}
