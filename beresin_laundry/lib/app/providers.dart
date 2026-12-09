import 'dart:io';

import 'package:clock/clock.dart';
import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lisensi/lisensi.dart';
import 'package:path_provider/path_provider.dart';

import '../data/db/app_database.dart';
import '../data/repository/antrian_repository.dart';
import '../data/repository/backup_repository.dart';
import '../data/repository/laporan_repository.dart';
import '../data/repository/lisensi_repository.dart';
import '../data/repository/master_repository.dart';
import '../data/repository/nota_repository.dart';
import '../data/repository/notifikasi_repository.dart';
import '../data/repository/pelanggan_repository.dart';
import '../data/repository/pembayaran_repository.dart';
import '../data/repository/pengaturan_repository.dart';
import '../data/repository/pengeluaran_repository.dart';
import '../data/repository/pesanan_repository.dart';
import '../domain/kalender/jam_buka.dart';
import '../domain/lisensi/kunci_lisensi.dart';
import '../domain/pin/pin.dart';
import '../platform/berkas.dart';
import '../platform/notifikasi_hp.dart';
import '../platform/perangkat.dart';
import '../platform/printer_bluetooth.dart';

/// Jam yang dipakai seluruh aplikasi (ARSITEKTUR A1 "waktu bisa disuntik").
final clockProvider = Provider<Clock>((ref) => const Clock());

/// Diisi di `main()` setelah database terenkripsi dibuka.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider harus di-override'),
);

/// Mesin antrian (SPEC-Antrian) di lapisan data.
final antrianRepositoryProvider = Provider<AntrianRepository>(
  (ref) => AntrianRepository(ref.watch(databaseProvider)),
);

final pengaturanRepositoryProvider = Provider<PengaturanRepository>(
  (ref) => PengaturanRepository(
    ref.watch(databaseProvider),
    ref.watch(antrianRepositoryProvider),
  ),
);

final masterRepositoryProvider = Provider<MasterRepository>(
  (ref) => MasterRepository(
    ref.watch(databaseProvider),
    ref.watch(antrianRepositoryProvider),
  ),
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

final pelangganRepositoryProvider = Provider<PelangganRepository>(
  (ref) => PelangganRepository(ref.watch(databaseProvider)),
);

final pesananRepositoryProvider = Provider<PesananRepository>(
  (ref) => PesananRepository(
    ref.watch(databaseProvider),
    ref.watch(pengaturanRepositoryProvider),
    ref.watch(antrianRepositoryProvider),
  ),
);

/// Semua layanan (aktif & nonaktif) dengan pasca-cuci & biaya kelas.
final layananDetailProvider = StreamProvider<List<LayananDetail>>(
  (ref) => ref.watch(masterRepositoryProvider).pantauLayananDetail(),
);

/// Semua kelas kecepatan, urut prioritas.
final kelasProvider = StreamProvider<List<KelasKecepatanRow>>(
  (ref) => ref.watch(masterRepositoryProvider).pantauKelas(),
);

final satuanProvider = StreamProvider<List<SatuanHitungRow>>(
  (ref) => ref.watch(masterRepositoryProvider).pantauSatuan(),
);

final kategoriPengeluaranProvider =
    StreamProvider<List<KategoriPengeluaranRow>>(
      (ref) => ref.watch(masterRepositoryProvider).pantauKategoriPengeluaran(),
    );

/// Tab Mesin: kartu mesin + antrian (versi dasar papan mesin, P-18).
final papanMesinProvider = StreamProvider<PapanMesin>(
  (ref) => ref.watch(antrianRepositoryProvider).pantauPapan(),
);

/// Semua mesin termasuk yang nonaktif (nama mesin di riwayat siklus).
final mesinSemuaProvider = StreamProvider<List<MesinRow>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.select(db.mesin).watch();
});

/// Notifikasi lokal HP (US-611). Di `main` di-override dengan
/// [NotifikasiAndroid]; bawaan tidak melakukan apa pun (tes).
final layananNotifikasiProvider = Provider<LayananNotifikasi>(
  (ref) => NotifikasiNonaktif(),
);

final notifikasiRepositoryProvider = Provider<NotifikasiRepository>(
  (ref) => NotifikasiRepository(
    ref.watch(databaseProvider),
    ref.watch(antrianRepositoryProvider),
    ref.watch(layananNotifikasiProvider),
  ),
);

final perangkatProvider = Provider<Perangkat>((ref) => const Perangkat());

final pembayaranRepositoryProvider = Provider<PembayaranRepository>(
  (ref) => PembayaranRepository(ref.watch(databaseProvider)),
);

/// Printer thermal Bluetooth (US-1101). Bawaan: kanal Android; di tes
/// di-override dengan [PrinterTiruan].
final layananPrinterProvider = Provider<LayananPrinter>(
  (ref) => const PrinterAndroid(),
);

/// Pemuat logo untuk dicetak (butuh Flutter); `null` di tes.
final pemuatLogoProvider = Provider<PemuatLogo?>((ref) => null);

final notaRepositoryProvider = Provider<NotaRepository>(
  (ref) => NotaRepository(
    ref.watch(databaseProvider),
    ref.watch(layananPrinterProvider),
    muatLogo: ref.watch(pemuatLogoProvider),
  ),
);

final printerProvider = StreamProvider<PrinterRow?>(
  (ref) => ref.watch(notaRepositoryProvider).pantauPrinter(),
);

// ---------------------------------------------------------------- Sprint 6

/// `true` di build `prod` (kunci lisensi produksi, cek sertifikat APK).
final produksiProvider = Provider<bool>((ref) => appFlavor == 'prod');

/// ID Perangkat HP ini (US-101 KP2), dari Android ID.
final idPerangkatProvider = FutureProvider<String>((ref) async {
  final androidId = await ref.watch(perangkatProvider).androidId();
  return IdPerangkat.dariAndroidId(androidId);
});

final verifikatorProvider = FutureProvider<Verifikator>(
  (ref) => KunciLisensi.verifikator(produksi: ref.watch(produksiProvider)),
);

final lisensiRepositoryProvider = Provider<LisensiRepository>(
  (ref) => LisensiRepository(
    ref.watch(databaseProvider),
    sumberVerifikator: () => ref.read(verifikatorProvider.future),
    sumberIdPerangkat: () => ref.read(idPerangkatProvider.future),
  ),
);

/// Status aktivasi; diverifikasi ulang setiap aplikasi dibuka (LISENSI 5.4).
class StatusLisensiNotifier extends AsyncNotifier<StatusLisensi> {
  @override
  Future<StatusLisensi> build() =>
      ref.watch(lisensiRepositoryProvider).periksa();

  /// US-102: mengaktifkan; status berubah bila berhasil.
  Future<HasilVerifikasi> aktifkan(String noLisensi, String kode) async {
    final h = await ref
        .read(lisensiRepositoryProvider)
        .aktifkan(noLisensi, kode);
    if (h is Aktif) {
      state = AsyncData(await ref.read(lisensiRepositoryProvider).periksa());
    }
    return h;
  }
}

final statusLisensiProvider =
    AsyncNotifierProvider<StatusLisensiNotifier, StatusLisensi>(
      StatusLisensiNotifier.new,
    );

/// L-04: APK prod harus bertanda tangan sertifikat rilis BeresIn.
final keaslianProvider = FutureProvider<bool>((ref) async {
  if (!ref.watch(produksiProvider)) return true;
  final sidik = await ref.watch(perangkatProvider).sidikSertifikat();
  // Kanal tak terbaca (mis. Android aneh): jangan kunci pemilik sah.
  return sidik == null || sidik == sidikSertifikatRilis;
});

final versiAplikasiProvider = FutureProvider<({String nama, int kode})>(
  (ref) => ref.watch(perangkatProvider).versiAplikasi(),
);

final pengeluaranRepositoryProvider = Provider<PengeluaranRepository>(
  (ref) => PengeluaranRepository(ref.watch(databaseProvider)),
);

final laporanRepositoryProvider = Provider<LaporanRepository>(
  (ref) => LaporanRepository(ref.watch(databaseProvider)),
);

/// Documents/BeresIn & pemilih berkas (P-29). Tes: [BerkasTiruan].
final layananBerkasProvider = Provider<LayananBerkas>(
  (ref) => const BerkasAndroid(),
);

/// Di `main` di-override dengan kunci database perangkat.
final penyalinDatabaseProvider = Provider<PenyalinDatabase>(
  (ref) => const PenyalinDatabase(),
);

/// Folder data aplikasi (database, logo, backup lokal).
final folderDataProvider = Provider<Future<Directory> Function()>(
  (ref) => getApplicationDocumentsDirectory,
);

final backupRepositoryProvider = Provider<BackupRepository>(
  (ref) => BackupRepository(
    ref.watch(databaseProvider),
    berkas: ref.watch(layananBerkasProvider),
    penyalin: ref.watch(penyalinDatabaseProvider),
    folderData: ref.watch(folderDataProvider),
    versiAplikasi: () async {
      final v = await ref.read(versiAplikasiProvider.future);
      return '${v.nama}+${v.kode}';
    },
    pakaiIsolate: ref.watch(produksiProvider) || appFlavor == 'dev',
  ),
);
