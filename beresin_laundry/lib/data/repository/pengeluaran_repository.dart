import 'package:clock/clock.dart';
import 'package:drift/drift.dart';

import '../../domain/laporan/laporan.dart';
import '../db/app_database.dart';

class PengeluaranDenganKategori {
  const PengeluaranDenganKategori(this.pengeluaran, this.kategori);
  final PengeluaranRow pengeluaran;
  final String kategori;
}

/// US-901 catat pengeluaran: ubah & batal (soft delete, dengan alasan).
class PengeluaranRepository {
  PengeluaranRepository(this._db);

  final AppDatabase _db;

  static String? validasi({
    required int nominalRp,
    required String? kategoriId,
  }) {
    if (kategoriId == null) return 'Pilih kategori';
    if (nominalRp <= 0) return 'Nominal harus lebih dari 0';
    return null;
  }

  Future<String> simpan({
    String? id,
    required DateTime tanggal,
    required String kategoriId,
    required int nominalRp,
    String? catatan,
  }) async {
    final galat = validasi(nominalRp: nominalRp, kategoriId: kategoriId);
    if (galat != null) throw ArgumentError(galat);
    final c = catatan?.trim();
    final sekarang = clock.now().millisecondsSinceEpoch;
    if (id == null) {
      final baris = await _db
          .into(_db.pengeluaran)
          .insertReturning(
            PengeluaranCompanion.insert(
              tanggal: kodeTanggal(tanggal),
              kategoriId: kategoriId,
              nominalRp: nominalRp,
              catatan: Value(c == null || c.isEmpty ? null : c),
              dibuatPada: Value(sekarang),
              diubahPada: Value(sekarang),
            ),
          );
      return baris.id;
    }
    await (_db.update(_db.pengeluaran)..where((p) => p.id.equals(id))).write(
      PengeluaranCompanion(
        tanggal: Value(kodeTanggal(tanggal)),
        kategoriId: Value(kategoriId),
        nominalRp: Value(nominalRp),
        catatan: Value(c == null || c.isEmpty ? null : c),
        diubahPada: Value(sekarang),
      ),
    );
    return id;
  }

  Future<void> batalkan(String id, String alasan) async {
    if (alasan.trim().length < 3) {
      throw ArgumentError('Alasan wajib diisi (min. 3 huruf)');
    }
    final sekarang = clock.now().millisecondsSinceEpoch;
    await (_db.update(_db.pengeluaran)..where((p) => p.id.equals(id))).write(
      PengeluaranCompanion(
        dibatalkanPada: Value(sekarang),
        alasanBatal: Value(alasan.trim()),
        diubahPada: Value(sekarang),
      ),
    );
  }

  /// Pengeluaran dalam [periode] (termasuk yang dibatalkan, untuk dicoret),
  /// terbaru dulu.
  Stream<List<PengeluaranDenganKategori>> pantau(Periode periode) {
    final q =
        _db.select(_db.pengeluaran).join([
            innerJoin(
              _db.kategoriPengeluaran,
              _db.kategoriPengeluaran.id.equalsExp(_db.pengeluaran.kategoriId),
            ),
          ])
          ..where(
            _db.pengeluaran.tanggal.isBetweenValues(
              periode.kodeDari,
              periode.kodeSampai,
            ),
          )
          ..orderBy([
            OrderingTerm.desc(_db.pengeluaran.tanggal),
            OrderingTerm.desc(_db.pengeluaran.dibuatPada),
          ]);
    return q.watch().map(
      (rows) => [
        for (final r in rows)
          PengeluaranDenganKategori(
            r.readTable(_db.pengeluaran),
            r.readTable(_db.kategoriPengeluaran).nama,
          ),
      ],
    );
  }
}
