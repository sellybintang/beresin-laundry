import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/db/app_database.dart';
import '../data/repository/master_repository.dart';
import '../data/repository/pengaturan_repository.dart';
import '../domain/kalender/jam_buka.dart';
import '../domain/pin/pin.dart';

/// Jam yang dipakai seluruh aplikasi (ARSITEKTUR A1 "waktu bisa disuntik").
final clockProvider = Provider<Clock>((ref) => const Clock());

/// Diisi di `main()` setelah database terenkripsi dibuka.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider harus di-override'),
);

final pengaturanRepositoryProvider = Provider<PengaturanRepository>(
  (ref) => PengaturanRepository(ref.watch(databaseProvider)),
);

final masterRepositoryProvider = Provider<MasterRepository>(
  (ref) => MasterRepository(ref.watch(databaseProvider)),
);

final pinHasherProvider = Provider<PinHasher>((ref) => PinHasher());

final pengaturanProvider = StreamProvider<PengaturanRow>(
  (ref) => ref.watch(pengaturanRepositoryProvider).pantauPengaturan(),
);

final jamOperasionalProvider = StreamProvider<Map<int, JamBuka>>(
  (ref) => ref.watch(pengaturanRepositoryProvider).pantauJamOperasional(),
);

final hariLiburProvider = StreamProvider<List<HariLiburRow>>(
  (ref) => ref.watch(pengaturanRepositoryProvider).pantauHariLibur(),
);

final mesinProvider = StreamProvider<List<MesinRow>>(
  (ref) => ref.watch(masterRepositoryProvider).pantauMesin(),
);

final layananProvider = StreamProvider<List<LayananDenganSatuan>>(
  (ref) => ref.watch(masterRepositoryProvider).pantauLayanan(),
);
