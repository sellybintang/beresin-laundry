import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/providers.dart';
import 'data/db/koneksi.dart';
import 'platform/penyimpan_kunci.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await bukaDatabase(PenyimpanKunciKeystore());
  runApp(
    ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: const BeresinApp(),
    ),
  );
}
