import 'package:drift/drift.dart';

import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../db/app_database.dart';
import 'pengaturan_repository.dart';

/// Pelanggan (PRD E4: US-401..403).
class PelangganRepository {
  PelangganRepository(this._db);

  final AppDatabase _db;

  static const int panjangNamaMaks = 60;

  /// Sisa tagihan satu pesanan (tidak dibatalkan): total − pembayaran bersih,
  /// minimal 0 (ARSITEKTUR B6 "Piutang").
  static const _sqlSisa = '''
    MAX(o.total_rp - COALESCE((
      SELECT SUM(CASE WHEN b.jenis = 'pengembalian'
                      THEN -b.nominal_rp ELSE b.nominal_rp END)
      FROM pembayaran b
      WHERE b.pesanan_id = o.id AND b.dibatalkan_pada IS NULL), 0), 0)
  ''';

  /// US-401: cari nama atau no. HP; hasil memuat jumlah order & piutang.
  /// Kosong → pelanggan terbaru.
  Stream<List<PelangganRingkas>> pantauCari(String kueri, {int batas = 50}) {
    final q = kueri.trim();
    final angka = q.replaceAll(RegExp(r'[^0-9]'), '');
    final cariHp = angka.length >= 3
        ? AturanPengaturan.normalisasiNoHp(angka)
        : null;
    final syarat = StringBuffer('p.nonaktif = 0');
    final variabel = <Variable<Object>>[];
    if (q.isNotEmpty) {
      syarat.write(' AND (p.nama LIKE ? ESCAPE \'\\\'');
      variabel.add(Variable.withString('%${_escapeLike(q)}%'));
      if (cariHp != null) {
        // Cocokkan tanpa awalan 0 agar "812…" & "0812…" sama-sama ketemu.
        final inti = cariHp.startsWith('0') ? cariHp.substring(1) : cariHp;
        syarat.write(' OR p.no_hp LIKE ?');
        variabel.add(Variable.withString('%$inti%'));
      }
      syarat.write(')');
    }
    variabel.add(Variable.withInt(batas));
    return _db
        .customSelect(
          '''
          SELECT p.*,
                 COUNT(o.id) AS jumlah_order,
                 COALESCE(SUM($_sqlSisa), 0) AS piutang
          FROM pelanggan p
          LEFT JOIN pesanan o
                 ON o.pelanggan_id = p.id AND o.dibatalkan_pada IS NULL
          WHERE $syarat
          GROUP BY p.id
          ORDER BY ${q.isEmpty ? 'p.diubah_pada DESC' : 'p.nama COLLATE NOCASE'}
          LIMIT ?
          ''',
          variables: variabel,
          readsFrom: {_db.pelanggan, _db.pesanan, _db.pembayaran},
        )
        .watch()
        .map(
          (rows) => [
            for (final r in rows)
              PelangganRingkas(
                pelanggan: _db.pelanggan.map(r.data),
                jumlahOrder: r.read<int>('jumlah_order'),
                piutangRp: r.read<int>('piutang'),
              ),
          ],
        );
  }

  static String _escapeLike(String s) =>
      s.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_');

  Future<PelangganRow?> ambil(String id) => (_db.select(
    _db.pelanggan,
  )..where((p) => p.id.equals(id))).getSingleOrNull();

  /// US-402 KP2: pelanggan aktif lain dengan no. HP yang sama.
  Future<PelangganRow?> cariNoHpSama(String? noHp, {String? kecualiId}) async {
    final n = (noHp ?? '').trim();
    if (n.isEmpty) return null;
    final norm = AturanPengaturan.normalisasiNoHp(n);
    final q = _db.select(_db.pelanggan)
      ..where((p) => p.noHp.equals(norm) & p.nonaktif.equals(false));
    final hasil = await q.get();
    return hasil.where((p) => p.id != kecualiId).firstOrNull;
  }

  static String? validasiNama(String? nama) {
    final n = (nama ?? '').trim();
    if (n.isEmpty) return 'Nama wajib diisi';
    if (n.length > panjangNamaMaks) {
      return 'Nama maksimal $panjangNamaMaks karakter';
    }
    return null;
  }

  /// US-402 KP1. No. HP opsional; bila diisi 10–13 digit (P-15).
  /// Duplikat no. HP ditolak kecuali [izinkanNoHpSama] (owner sudah melihat
  /// peringatan dan memilih tetap membuat pelanggan baru).
  Future<String> simpan({
    String? id,
    required String nama,
    String? noHp,
    String? alamat,
    String? catatan,
    bool izinkanNoHpSama = false,
  }) async {
    final g = validasiNama(nama) ?? AturanPengaturan.validasiNoHp(noHp);
    if (g != null) throw GalatValidasi(g);
    final hp = _kosong(noHp) == null
        ? null
        : AturanPengaturan.normalisasiNoHp(noHp!);
    return _db.transaction(() async {
      if (!izinkanNoHpSama) {
        final sama = await cariNoHpSama(hp, kecualiId: id);
        if (sama != null) throw GalatNoHpSama(sama);
      }
      final isi = PelangganCompanion(
        nama: Value(nama.trim()),
        noHp: Value(hp),
        alamat: Value(_kosong(alamat)),
        catatan: Value(_kosong(catatan)),
        diubahPada: Value(sekarangMs()),
      );
      if (id == null) {
        final idBaru = uuidBaru();
        await _db.into(_db.pelanggan).insert(isi.copyWith(id: Value(idBaru)));
        return idBaru;
      }
      await (_db.update(
        _db.pelanggan,
      )..where((p) => p.id.equals(id))).write(isi);
      return id;
    });
  }

  /// US-403: detail pelanggan dengan daftar order, total belanja & piutang.
  Stream<PelangganDetail?> pantauDetail(String id) {
    final q = _db.customSelect(
      '''
      SELECT o.*, $_sqlSisa AS sisa
      FROM pesanan o
      WHERE o.pelanggan_id = ?
      ORDER BY o.dibuat_pada DESC
      ''',
      variables: [Variable.withString(id)],
      readsFrom: {_db.pesanan, _db.pembayaran, _db.pelanggan},
    );
    return q.watch().asyncMap((rows) async {
      final p = await ambil(id);
      if (p == null) return null;
      final order = [
        for (final r in rows)
          (pesanan: _db.pesanan.map(r.data), sisaRp: r.read<int>('sisa')),
      ];
      final aktif = order.where((o) => o.pesanan.dibatalkanPada == null);
      return PelangganDetail(
        pelanggan: p,
        order: order,
        totalBelanjaRp: aktif.fold(0, (a, o) => a + o.pesanan.totalRp),
        piutangRp: aktif.fold(0, (a, o) => a + o.sisaRp),
      );
    });
  }

  static String? _kosong(String? s) {
    final t = s?.trim() ?? '';
    return t.isEmpty ? null : t;
  }
}

/// US-402 KP2: no. HP sudah dipakai pelanggan lain.
class GalatNoHpSama extends GalatValidasi {
  GalatNoHpSama(this.pelanggan)
    : super('No. HP sudah dipakai pelanggan "${pelanggan.nama}"');
  final PelangganRow pelanggan;
}

class PelangganRingkas {
  const PelangganRingkas({
    required this.pelanggan,
    required this.jumlahOrder,
    required this.piutangRp,
  });
  final PelangganRow pelanggan;
  final int jumlahOrder;
  final int piutangRp;
}

class PelangganDetail {
  const PelangganDetail({
    required this.pelanggan,
    required this.order,
    required this.totalBelanjaRp,
    required this.piutangRp,
  });
  final PelangganRow pelanggan;
  final List<({PesananRow pesanan, int sisaRp})> order;
  final int totalBelanjaRp;
  final int piutangRp;
}
