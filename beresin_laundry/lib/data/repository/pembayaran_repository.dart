import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';

import '../../core/format.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../db/app_database.dart';
import 'pengaturan_repository.dart';

/// Order belum lunas untuk daftar piutang (US-802 KP2).
class Piutang {
  const Piutang({
    required this.pesanan,
    required this.dibayarRp,
    required this.umurHari,
  });
  final PesananRow pesanan;
  final int dibayarRp;
  final int umurHari;
  int get sisaRp => pesanan.totalRp - dibayarRp;
}

/// Pembayaran & piutang (PRD E8: US-801, 802, 805; BR-PAY-01..05).
///
/// Pembayaran tidak pernah dihapus (RB-13): koreksi = dibatalkan dengan
/// alasan, tetap terlihat, laporan menyesuaikan.
class PembayaranRepository {
  PembayaranRepository(this._db);

  final AppDatabase _db;

  /// Pembayaran bersih (tanpa yang dibatalkan, dikurangi pengembalian).
  Future<int> dibayarRp(String pesananId) async =>
      bersih(await _berlaku(pesananId));

  static int bersih(Iterable<PembayaranRow> bayar) => bayar.fold<int>(
    0,
    (a, b) => b.dibatalkanPada != null
        ? a
        : b.jenis == JenisBayar.pengembalian
        ? a - b.nominalRp
        : a + b.nominalRp,
  );

  Future<List<PembayaranRow>> _berlaku(String pesananId) =>
      (_db.select(_db.pembayaran)..where(
            (b) => b.pesananId.equals(pesananId) & b.dibatalkanPada.isNull(),
          ))
          .get();

  /// Menyisipkan satu baris pembayaran + riwayat. Dipanggil di dalam
  /// transaksi pemanggil (order baru, pengambilan) atau sendiri.
  Future<PembayaranRow> sisipkan(
    String pesananId,
    String jenis,
    InputBayar b, {
    String? jenisRiwayat,
  }) async {
    final ms = clock.now().millisecondsSinceEpoch;
    final kembali = b.kembalianRp;
    final baris = await _db
        .into(_db.pembayaran)
        .insertReturning(
          PembayaranCompanion.insert(
            pesananId: pesananId,
            jenis: jenis,
            metode: b.metode.kode,
            nominalRp: b.nominalRp,
            diterimaRp: Value(
              b.metode == MetodeBayar.tunai
                  ? (b.diterimaRp ?? b.nominalRp)
                  : null,
            ),
            kembalianRp: Value(b.metode == MetodeBayar.tunai ? kembali : null),
            dibayarPada: ms,
          ),
        );
    await _riwayat(
      pesananId,
      jenisRiwayat ?? 'bayar',
      sesudah: jsonEncode({
        'jenis': jenis,
        'metode': b.metode.kode,
        'nominal': b.nominalRp,
        if (kembali > 0) 'kembalian': kembali,
      }),
    );
    return baris;
  }

  /// US-802 KP1: pembayaran tambahan dari detail order.
  Future<PembayaranRow> catatTambahan(String pesananId, InputBayar b) =>
      _db.transaction(() async {
        final o = await _pesanan(pesananId);
        if (o.status == 'dibatalkan') {
          throw const GalatValidasi('Order sudah dibatalkan');
        }
        final sisa = o.totalRp - await dibayarRp(pesananId);
        final g = AturanBayar.validasiTambahan(b, sisa);
        if (g != null) throw GalatValidasi(g);
        return sisipkan(
          pesananId,
          AturanBayar.jenisTambahan(b.nominalRp, sisa),
          b,
        );
      });

  /// US-805 KP1: koreksi = batalkan dengan alasan (tidak dihapus).
  Future<void> batalkan(
    String pembayaranId,
    String alasan,
  ) => _db.transaction(() async {
    final a = alasan.trim();
    if (a.length < 3) {
      throw const GalatValidasi('Alasan wajib diisi (min. 3 huruf)');
    }
    final p = await (_db.select(
      _db.pembayaran,
    )..where((x) => x.id.equals(pembayaranId))).getSingleOrNull();
    if (p == null) throw const GalatValidasi('Pembayaran tidak ditemukan');
    if (p.dibatalkanPada != null) {
      throw const GalatValidasi('Pembayaran sudah dibatalkan');
    }
    final o = await _pesanan(p.pesananId);
    // RB-10: order Selesai harus tetap lunas.
    if (o.status == 'selesai' && p.jenis != JenisBayar.pengembalian) {
      throw const GalatValidasi(
        'Order sudah Selesai (diambil). Pembayarannya tidak bisa '
        'dibatalkan',
      );
    }
    final ms = clock.now().millisecondsSinceEpoch;
    await (_db.update(
      _db.pembayaran,
    )..where((x) => x.id.equals(pembayaranId))).write(
      PembayaranCompanion(
        dibatalkanPada: Value(ms),
        alasanBatal: Value(a),
        diubahPada: Value(ms),
      ),
    );
    await _riwayat(
      p.pesananId,
      'bayar_batal',
      sesudah:
          '${JenisBayar.label(p.jenis)} ${MetodeBayar.dariKode(p.metode).label} '
          '${formatRupiah(p.nominalRp)} dibatalkan',
      alasan: a,
    );
  });

  Stream<List<PembayaranRow>> pantauPembayaran(String pesananId) =>
      (_db.select(_db.pembayaran)
            ..where((b) => b.pesananId.equals(pesananId))
            ..orderBy([(b) => OrderingTerm(expression: b.dibayarPada)]))
          .watch();

  /// Jumlah bersih per order (untuk status bayar di daftar order).
  Future<Map<String, int>> dibayarPer(Iterable<String> ids) async {
    final daftar = ids.toList();
    if (daftar.isEmpty) return const {};
    final bayar =
        await (_db.select(_db.pembayaran)..where(
              (b) => b.pesananId.isIn(daftar) & b.dibatalkanPada.isNull(),
            ))
            .get();
    final hasil = <String, int>{};
    for (final b in bayar) {
      hasil[b.pesananId] =
          (hasil[b.pesananId] ?? 0) +
          (b.jenis == JenisBayar.pengembalian ? -b.nominalRp : b.nominalRp);
    }
    return hasil;
  }

  /// US-802 KP2: order belum lunas (selain yang dibatalkan), paling lama
  /// di atas.
  Stream<List<Piutang>> pantauPiutang() async* {
    Future<List<Piutang>> muat() async {
      final o =
          await (_db.select(_db.pesanan)
                ..where((p) => p.status.isNotIn(['dibatalkan', 'selesai']))
                ..orderBy([(p) => OrderingTerm(expression: p.dibuatPada)]))
              .get();
      final bayar = await dibayarPer(o.map((x) => x.id));
      final sekarang = clock.now();
      return [
        for (final p in o)
          if (p.totalRp > (bayar[p.id] ?? 0))
            Piutang(
              pesanan: p,
              dibayarRp: bayar[p.id] ?? 0,
              umurHari: AturanBayar.umurHari(
                DateTime.fromMillisecondsSinceEpoch(p.dibuatPada),
                sekarang,
              ),
            ),
      ];
    }

    yield await muat();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables({_db.pesanan, _db.pembayaran}),
    )) {
      yield await muat();
    }
  }

  Future<PesananRow> _pesanan(String id) async {
    final o = await (_db.select(
      _db.pesanan,
    )..where((x) => x.id.equals(id))).getSingleOrNull();
    if (o == null) throw const GalatValidasi('Order tidak ditemukan');
    return o;
  }

  Future<void> _riwayat(
    String id,
    String jenis, {
    String? sebelum,
    String? sesudah,
    String? alasan,
  }) => _db
      .into(_db.riwayatPesanan)
      .insert(
        RiwayatPesananCompanion.insert(
          pesananId: id,
          terjadiPada: clock.now().millisecondsSinceEpoch,
          jenis: jenis,
          sebelum: Value(sebelum),
          sesudah: Value(sesudah),
          alasan: Value(alasan),
        ),
      );
}
