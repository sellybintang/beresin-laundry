import 'package:drift/drift.dart';

import '../db/app_database.dart';
import 'pengaturan_repository.dart';

/// Master mesin & layanan yang dibutuhkan wizard setup (US-202).
/// Form master lengkap menyusul di Sprint 2 (US-301..303) & 3 (US-304).
class MasterRepository {
  MasterRepository(this._db);

  final AppDatabase _db;

  static const kapasitasMaksG = 100000; // 100 kg
  static const durasiMaksMenit = 600; // 10 jam

  // ---------------------------------------------------------------- mesin

  Stream<List<MesinRow>> pantauMesin() =>
      (_db.select(_db.mesin)
            ..where((m) => m.status.equals('nonaktif').not())
            ..orderBy([(m) => OrderingTerm(expression: m.urutan)]))
          .watch();

  static String? validasiMesin({
    required String nama,
    required int? kapasitasG,
    required int? durasiMenit,
  }) {
    if (nama.trim().isEmpty) return 'Nama mesin wajib diisi';
    if (kapasitasG == null || kapasitasG <= 0) {
      return 'Kapasitas harus lebih dari 0 kg';
    }
    if (kapasitasG > kapasitasMaksG) return 'Kapasitas maksimal 100 kg';
    if (durasiMenit == null || durasiMenit <= 0) {
      return 'Durasi siklus harus lebih dari 0 menit';
    }
    if (durasiMenit > durasiMaksMenit) return 'Durasi maksimal 600 menit';
    return null;
  }

  Future<void> tambahMesin({
    required String nama,
    required int kapasitasG,
    required int durasiMenit,
  }) async {
    final g = validasiMesin(
      nama: nama,
      kapasitasG: kapasitasG,
      durasiMenit: durasiMenit,
    );
    if (g != null) throw GalatValidasi(g);
    await _db.transaction(() async {
      final maks = _db.mesin.urutan.max();
      final urutanTerakhir = await (_db.selectOnly(
        _db.mesin,
      )..addColumns([maks])).map((r) => r.read(maks)).getSingle();
      await _db
          .into(_db.mesin)
          .insert(
            MesinCompanion.insert(
              nama: nama.trim(),
              urutan: (urutanTerakhir ?? 0) + 1,
              kapasitasG: kapasitasG,
              durasiSiklusMenit: durasiMenit,
            ),
          );
    });
  }

  Future<void> ubahMesin({
    required String id,
    required String nama,
    required int kapasitasG,
    required int durasiMenit,
  }) async {
    final g = validasiMesin(
      nama: nama,
      kapasitasG: kapasitasG,
      durasiMenit: durasiMenit,
    );
    if (g != null) throw GalatValidasi(g);
    await (_db.update(_db.mesin)..where((m) => m.id.equals(id))).write(
      MesinCompanion(
        nama: Value(nama.trim()),
        kapasitasG: Value(kapasitasG),
        durasiSiklusMenit: Value(durasiMenit),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  /// US-304 KP3: mesin yang punya riwayat siklus hanya bisa dinonaktifkan.
  Future<void> hapusMesin(String id) async {
    await _db.transaction(() async {
      final dipakai =
          await (_db.select(_db.siklus)
                ..where((s) => s.mesinId.equals(id))
                ..limit(1))
              .getSingleOrNull();
      if (dipakai != null) {
        await (_db.update(_db.mesin)..where((m) => m.id.equals(id))).write(
          MesinCompanion(
            status: const Value('nonaktif'),
            diubahPada: Value(sekarangMs()),
          ),
        );
      } else {
        await (_db.delete(_db.mesin)..where((m) => m.id.equals(id))).go();
      }
    });
  }

  // -------------------------------------------------------------- layanan

  Stream<List<LayananDenganSatuan>> pantauLayanan() {
    final q =
        _db.select(_db.layanan).join([
          leftOuterJoin(
            _db.satuanHitung,
            _db.satuanHitung.id.equalsExp(_db.layanan.satuanHitungId),
          ),
        ])..orderBy([
          OrderingTerm(expression: _db.layanan.tipe),
          OrderingTerm(expression: _db.layanan.nama),
        ]);
    return q.watch().map(
      (rows) => [
        for (final r in rows)
          LayananDenganSatuan(
            r.readTable(_db.layanan),
            r.readTableOrNull(_db.satuanHitung)?.nama,
          ),
      ],
    );
  }

  /// US-301 KP2: harga tidak boleh 0 atau negatif.
  Future<void> ubahHargaLayanan(String id, int hargaRp) async {
    if (hargaRp <= 0) throw const GalatValidasi('Harga harus lebih dari Rp 0');
    await (_db.update(_db.layanan)..where((l) => l.id.equals(id))).write(
      LayananCompanion(
        hargaRp: Value(hargaRp),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }

  Future<void> aturLayananAktif(String id, {required bool aktif}) async {
    await (_db.update(_db.layanan)..where((l) => l.id.equals(id))).write(
      LayananCompanion(
        nonaktif: Value(!aktif),
        diubahPada: Value(sekarangMs()),
      ),
    );
  }
}

class LayananDenganSatuan {
  const LayananDenganSatuan(this.layanan, this.satuan);
  final LayananRow layanan;
  final String? satuan;
}
