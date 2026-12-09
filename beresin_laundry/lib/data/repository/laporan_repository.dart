import 'package:drift/drift.dart';

import '../../domain/laporan/laporan.dart';
import '../db/app_database.dart';

/// Data laporan (PRD E10) dari database; perhitungan di [HitungLaporan].
class LaporanRepository {
  LaporanRepository(this._db);

  final AppDatabase _db;

  /// Ringkasan [periode]; diperbarui setiap order, pembayaran, atau
  /// pengeluaran berubah.
  Stream<RingkasanLaporan> pantauRingkasan(Periode periode) {
    final pemicu = _db.tableUpdates(
      TableUpdateQuery.onAllTables([
        _db.pesanan,
        _db.pembayaran,
        _db.pengeluaran,
        _db.itemPesanan,
      ]),
    );
    return (() async* {
      yield await ringkasan(periode);
      await for (final _ in pemicu) {
        yield await ringkasan(periode);
      }
    })();
  }

  Future<RingkasanLaporan> ringkasan(Periode periode) async {
    final mulai = periode.mulai.millisecondsSinceEpoch;
    final akhir = periode.akhir.millisecondsSinceEpoch;

    final berat = _db.itemPesanan.beratG.sum();
    final qo =
        _db.select(_db.pesanan).join([
            leftOuterJoin(
              _db.itemPesanan,
              _db.itemPesanan.pesananId.equalsExp(_db.pesanan.id),
              useColumns: false,
            ),
          ])
          ..addColumns([berat])
          ..where(
            _db.pesanan.dibuatPada.isBiggerOrEqualValue(mulai) &
                _db.pesanan.dibuatPada.isSmallerThanValue(akhir),
          )
          ..groupBy([_db.pesanan.id]);
    final order = [
      for (final r in await qo.get())
        () {
          final p = r.readTable(_db.pesanan);
          return OrderLaporan(
            dibuatPada: DateTime.fromMillisecondsSinceEpoch(p.dibuatPada),
            totalRp: p.totalRp,
            dibatalkan: p.status == 'dibatalkan',
            beratG: r.read(berat) ?? 0,
          );
        }(),
    ];

    final bayar =
        await (_db.select(_db.pembayaran)..where(
              (b) =>
                  b.dibayarPada.isBiggerOrEqualValue(mulai) &
                  b.dibayarPada.isSmallerThanValue(akhir),
            ))
            .get();

    final qp =
        _db.select(_db.pengeluaran).join([
          innerJoin(
            _db.kategoriPengeluaran,
            _db.kategoriPengeluaran.id.equalsExp(_db.pengeluaran.kategoriId),
          ),
        ])..where(
          _db.pengeluaran.tanggal.isBetweenValues(
            periode.kodeDari,
            periode.kodeSampai,
          ),
        );
    final keluar = await qp.get();

    return HitungLaporan.hitung(
      periode: periode,
      order: order,
      bayar: [
        for (final b in bayar)
          BayarLaporan(
            dibayarPada: DateTime.fromMillisecondsSinceEpoch(b.dibayarPada),
            jenis: b.jenis,
            metode: b.metode,
            nominalRp: b.nominalRp,
            dibatalkan: b.dibatalkanPada != null,
          ),
      ],
      pengeluaran: [
        for (final r in keluar)
          () {
            final p = r.readTable(_db.pengeluaran);
            return PengeluaranLaporan(
              tanggal: p.tanggal,
              kategori: r.readTable(_db.kategoriPengeluaran).nama,
              nominalRp: p.nominalRp,
              dibatalkan: p.dibatalkanPada != null,
            );
          }(),
      ],
    );
  }

  /// Jumlah order Siap Diambil (kartu dashboard).
  Stream<int> pantauSiapDiambil() {
    final n = _db.pesanan.id.count();
    return (_db.selectOnly(_db.pesanan)
          ..addColumns([n])
          ..where(_db.pesanan.status.equals('siap_diambil')))
        .map((r) => r.read(n) ?? 0)
        .watchSingle();
  }
}
