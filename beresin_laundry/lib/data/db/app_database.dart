import 'package:drift/drift.dart';

import 'data_bawaan.dart';
import 'tabel.dart';

export 'tabel.dart' show sekarangMs, uuidBaru;

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Pengaturan,
    JamOperasional,
    HariLibur,
    KelasKecepatan,
    SatuanHitung,
    Layanan,
    LayananPascaCuci,
    Mesin,
    KategoriPengeluaran,
    Pelanggan,
    Pesanan,
    ItemPesanan,
    Siklus,
    Pembayaran,
    Pengeluaran,
    TindakLanjut,
    RiwayatPesanan,
    FotoPesanan,
    PenghitungNota,
    Lisensi,
    Printer,
    LogBackup,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// ARSITEKTUR B8: dimulai dari 1; setiap perubahan skema menaikkan versi
  /// dengan langkah migrasi tertulis + tes migrasi.
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _buatTriggerAudit();
      await DataBawaan.isi(this);
    },
    onUpgrade: (m, dari, ke) async {
      // Belum ada migrasi: skema v1 adalah versi pertama.
      throw StateError('Migrasi skema $dari → $ke belum didefinisikan');
    },
    beforeOpen: (detail) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  /// `riwayat_pesanan` hanya bisa ditambah (ARSITEKTUR B4).
  Future<void> _buatTriggerAudit() async {
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS riwayat_pesanan_tanpa_ubah
      BEFORE UPDATE ON riwayat_pesanan
      BEGIN SELECT RAISE(ABORT, 'riwayat_pesanan tidak boleh diubah'); END;
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS riwayat_pesanan_tanpa_hapus
      BEFORE DELETE ON riwayat_pesanan
      BEGIN SELECT RAISE(ABORT, 'riwayat_pesanan tidak boleh dihapus'); END;
    ''');
  }
}
