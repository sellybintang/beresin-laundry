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
    LayananBiayaKelas,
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
  ///
  /// v1 (Sprint 1) → v2 (Sprint 2): tabel `layanan_biaya_kelas` (P-16),
  /// kolom diskon isian di `pesanan`, kolom biaya kelas & snapshot di
  /// `item_pesanan`, pasca-cuci layanan satuan bawaan (P-13).
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _buatTriggerAudit();
      await DataBawaan.isi(this);
    },
    onUpgrade: (m, dari, ke) async {
      if (ke > schemaVersion) {
        throw StateError('Versi skema $ke lebih baru dari aplikasi');
      }
      if (dari < 2) {
        await m.createTable(layananBiayaKelas);
        await m.addColumn(pesanan, pesanan.diskonJenis);
        await m.addColumn(pesanan, pesanan.diskonNilai);
        await m.addColumn(itemPesanan, itemPesanan.biayaKelasRp);
        await m.addColumn(itemPesanan, itemPesanan.biayaJenisSnapshot);
        await m.addColumn(itemPesanan, itemPesanan.biayaNilaiSnapshot);
        await m.addColumn(itemPesanan, itemPesanan.beratMinimalGSnapshot);
        await m.addColumn(itemPesanan, itemPesanan.pembulatanGSnapshot);
        await m.addColumn(itemPesanan, itemPesanan.urutan);
        await customStatement(
          "UPDATE kelas_kecepatan SET jenis_biaya = 'nominal' "
          "WHERE jenis_biaya = 'per_kg'",
        );
        await DataBawaan.isiPascaCuciSatuanP13(this);
      }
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
