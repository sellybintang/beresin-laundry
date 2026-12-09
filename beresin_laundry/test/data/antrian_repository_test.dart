import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/kalender/aturan_jam_tutup.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Mesin antrian lewat database (US-601..608, US-613, P-18). Data bawaan =
/// Setup S0 SPEC-Antrian (08.00–20.00, kelas & pasca-cuci bawaan).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  DateTime h(int hariKe, int jam, [int menit = 0]) =>
      DateTime(2027, 1, 11 + hariKe, jam, menit);

  late AppDatabase db;
  late AntrianRepository antrian;
  late MasterRepository master;
  late PesananRepository pesanan;
  var sekarang = h(0, 8);

  Future<T> pada<T>(DateTime t, Future<T> Function() f) {
    sekarang = t;
    return withClock(Clock(() => sekarang), f);
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    antrian = AntrianRepository(db);
    master = MasterRepository(db, antrian);
    pesanan = PesananRepository(db, PengaturanRepository(db, antrian), antrian);
    await pada(h(0, 7), () async {
      await master.tambahMesin(nama: 'A', kapasitasG: 8000, durasiMenit: 50);
      await master.tambahMesin(nama: 'B', kapasitasG: 8000, durasiMenit: 50);
      await master.tambahMesin(nama: 'C', kapasitasG: 10000, durasiMenit: 60);
    });
  });
  tearDown(() => db.close());

  Future<MesinRow> mesin(String nama) =>
      (db.select(db.mesin)..where((m) => m.nama.equals(nama))).getSingle();

  Future<DraftOrder> draft(
    String kelasId,
    List<(String, int)> isi, {
    DateTime? manual,
  }) async {
    final k = await (db.select(
      db.kelasKecepatan,
    )..where((x) => x.id.equals(kelasId))).getSingle();
    final semua = await master.ambilSemuaLayanan();
    return DraftOrder(
      namaPelanggan: 'Bu Rina',
      kelas: KelasOrder.dariRow(k),
      item: [
        for (final (id, j) in isi)
          DraftItem.dariLayanan(
            semua.firstWhere((l) => l.layanan.id == id),
            k,
            j,
          ),
      ],
      estimasiManual: manual,
    );
  }

  Future<List<SiklusRow>> siklus(String pesananId, [String? status]) =>
      (db.select(db.siklus)
            ..where(
              (s) =>
                  s.pesananId.equals(pesananId) &
                  (status == null
                      ? const Constant(true)
                      : s.status.equals(status)),
            )
            ..orderBy([(s) => OrderingTerm(expression: s.mulaiRencanaPada)]))
          .get();

  Future<PesananRow> baca(String id) =>
      (db.select(db.pesanan)..where((o) => o.id.equals(id))).getSingle();

  String ringkas(SiklusRow s, Map<String, String> nama) {
    final m = DateTime.fromMillisecondsSinceEpoch(s.mulaiRencanaPada!);
    final hh =
        '${m.hour.toString().padLeft(2, '0')}.'
        '${m.minute.toString().padLeft(2, '0')}';
    return '${nama[s.mesinId]} $hh ${s.beratG}';
  }

  Future<Map<String, String>> namaMesin() async => {
    for (final m in await db.select(db.mesin).get()) m.id: m.nama,
  };

  test(
    'TC-01 lewat database: pratinjau, simpan, siklus Rencana, nota',
    () async {
      final d = await draft(DataBawaan.reguler, [('layanan-cs', 12000)]);
      final p = await pada(h(0, 8, 10), () => pesanan.pratinjau(d));
      expect(p.antrian.jumlahSiklusRencana, 2);
      expect(p.antrian.noAntrian, 1);
      expect(p.antrian.mulaiCuci, h(0, 8, 10));
      expect(p.antrian.estimasiAntrian, h(0, 17));
      expect(p.estimasi, h(2, 8, 10));
      expect(p.antrian.antrianPenuh, isFalse);

      final o = await pada(h(0, 8, 10), () => pesanan.buat(d));
      expect(o.status, 'antri');
      expect(o.estimasiNotaPada, h(2, 8, 10).millisecondsSinceEpoch);
      expect(o.berisikoTerlambat, isFalse);
      final nama = await namaMesin();
      expect((await siklus(o.id, 'rencana')).map((s) => ringkas(s, nama)), [
        'A 08.10 8000',
        'B 08.10 4000',
      ]);
    },
  );

  test(
    'Mulai & Selesai (P-18): status order antri → dicuci → diproses',
    () async {
      final d = await draft(DataBawaan.reguler, [('layanan-cs', 12000)]);
      final o = await pada(h(0, 8, 10), () => pesanan.buat(d));
      for (final s in await siklus(o.id, 'rencana')) {
        await pada(h(0, 8, 10), () => antrian.mulaiSiklus(s.id));
      }
      expect((await baca(o.id)).status, 'dicuci');
      expect(await siklus(o.id, 'rencana'), isEmpty);
      final berjalan = await siklus(o.id, 'berjalan');
      expect(berjalan, hasLength(2));

      await pada(h(0, 9), () => antrian.selesaiSiklus(berjalan[0].id));
      expect((await baca(o.id)).status, 'dicuci');
      await pada(h(0, 9), () => antrian.selesaiSiklus(berjalan[1].id));
      final akhir = await baca(o.id);
      expect(akhir.status, 'diproses');
      expect(akhir.estimasiTerkiniPada, h(2, 8, 10).millisecondsSinceEpoch);
      final riwayat = await (db.select(
        db.riwayatPesanan,
      )..where((r) => r.pesananId.equals(o.id))).get();
      expect(riwayat.where((r) => r.jenis == 'siklus_mulai'), hasLength(2));
      expect(riwayat.where((r) => r.jenis == 'siklus_selesai'), hasLength(2));
    },
  );

  test(
    'Mulai ditolak bila mesin masih berjalan atau id rencana lama',
    () async {
      final o1 = await pada(
        h(0, 8),
        () async => pesanan.buat(
          await draft(DataBawaan.reguler, [('layanan-cs', 8000)]),
        ),
      );
      final r1 = (await siklus(o1.id, 'rencana')).single;
      await pada(h(0, 8), () => antrian.mulaiSiklus(r1.id));
      await expectLater(
        pada(h(0, 8, 1), () => antrian.mulaiSiklus(r1.id)),
        throwsA(isA<GalatValidasi>()),
      );
    },
  );

  test('TC-18 lewat database: mesin Rusak saat berjalan → siklus batal, '
      'kembali paling depan', () async {
    final o1 = await pada(
      h(0, 8),
      () async =>
          pesanan.buat(await draft(DataBawaan.reguler, [('layanan-cs', 8000)])),
    );
    final o2 = await pada(
      h(0, 8),
      () async =>
          pesanan.buat(await draft(DataBawaan.reguler, [('layanan-cs', 8000)])),
    );
    for (final o in [o1, o2]) {
      final s = (await siklus(o.id, 'rencana')).single;
      await pada(h(0, 8), () => antrian.mulaiSiklus(s.id));
    }
    final a = await mesin('A');
    await pada(h(0, 8, 30), () => antrian.ubahStatusMesin(a.id, 'rusak'));
    final batal = await siklus(o1.id, 'dibatalkan');
    expect(batal.single.posisiDarurat, isTrue);
    final nama = await namaMesin();
    expect((await siklus(o1.id, 'rencana')).map((s) => ringkas(s, nama)), [
      'C 08.30 8000',
    ]);
    expect((await baca(o1.id)).status, 'antri');
  });

  test('batalkan order → siklus Rencana dihapus, order lain maju', () async {
    final o1 = await pada(
      h(0, 8),
      () async => pesanan.buat(
        await draft(DataBawaan.reguler, [('layanan-cs', 30000)]),
      ),
    );
    final o2 = await pada(
      h(0, 8),
      () async =>
          pesanan.buat(await draft(DataBawaan.reguler, [('layanan-cs', 8000)])),
    );
    final sebelum = (await siklus(o2.id, 'rencana')).single.mulaiRencanaPada;
    await pada(h(0, 8, 5), () => pesanan.batalkan(o1.id, 'Pelanggan batal'));
    expect(await siklus(o1.id), isEmpty);
    final sesudah = (await siklus(o2.id, 'rencana')).single.mulaiRencanaPada;
    expect(sesudah! < sebelum!, isTrue);
  });

  test(
    'TC-20 lewat database: tanpa mesin aktif → nota = janji, Berisiko',
    () async {
      for (final n in ['A', 'B', 'C']) {
        final m = await mesin(n);
        await pada(h(0, 9), () => antrian.ubahStatusMesin(m.id, 'perawatan'));
      }
      final d = await draft(DataBawaan.reguler, [('layanan-cs', 5000)]);
      final p = await pada(h(0, 10), () => pesanan.pratinjau(d));
      expect(p.adaMesinAktif, isFalse);
      expect(p.antrian.tidakAdaMesin, isTrue);
      final o = await pada(h(0, 10), () => pesanan.buat(d));
      expect(o.estimasiNotaPada, h(2, 10).millisecondsSinceEpoch);
      expect(o.berisikoTerlambat, isTrue);
    },
  );

  test(
    'TC-14 lewat database: item satuan > mesin aktif terbesar ditolak',
    () async {
      for (final n in ['B', 'C']) {
        final m = await mesin(n);
        await pada(h(0, 9), () => antrian.ubahStatusMesin(m.id, 'rusak'));
      }
      final a = await mesin('A');
      await pada(
        h(0, 9),
        () => master.ubahMesin(
          id: a.id,
          nama: 'A',
          kapasitasG: 4000,
          durasiMenit: 50,
        ),
      );
      final d = await draft(DataBawaan.reguler, [('layanan-bc-queen', 1000)]);
      await expectLater(
        pada(h(0, 10), () => pesanan.pratinjau(d)),
        throwsA(
          isA<GalatValidasi>().having(
            (g) => g.pesan,
            'pesan',
            'Bed Cover Queen/King (5 kg) melebihi kapasitas mesin terbesar '
                '(4 kg).',
          ),
        ),
      );
    },
  );

  test('estimasi manual P-06: hanya boleh memundurkan', () async {
    final cepat = await draft(DataBawaan.reguler, [
      ('layanan-cs', 5000),
    ], manual: h(1, 8));
    await expectLater(
      pada(h(0, 10), () => pesanan.buat(cepat)),
      throwsA(isA<GalatValidasi>()),
    );
    final lambat = await draft(DataBawaan.reguler, [
      ('layanan-cs', 5000),
    ], manual: h(3, 17));
    final o = await pada(h(0, 10), () => pesanan.buat(lambat));
    expect(o.estimasiNotaPada, h(3, 17).millisecondsSinceEpoch);
    expect(o.estimasiManual, isTrue);
  });

  test(
    'US-613 kapasitas hari ini & 7 hari: 42 siklus/hari (toleransi 30)',
    () async {
      await pada(
        h(0, 8),
        () async => pesanan.buat(
          await draft(DataBawaan.reguler, [('layanan-cs', 20000)]),
        ),
      );
      final k = await pada(h(0, 8), () => antrian.kapasitas(h(0, 8), 7));
      expect(k, hasLength(7));
      expect(k.first.kuota, 42);
      expect(k.first.terpakai, 3);
      expect(k[1].terpakai, 0);
    },
  );

  test('jam operasional diubah → antrian dihitung ulang', () async {
    final pengaturan = PengaturanRepository(db, antrian);
    final o = await pada(
      h(0, 19, 15),
      () async =>
          pesanan.buat(await draft(DataBawaan.reguler, [('layanan-cs', 8000)])),
    );
    expect(
      (await siklus(o.id, 'rencana')).first.mulaiRencanaPada,
      h(0, 19, 15).millisecondsSinceEpoch,
    );
    // Aturan "harus selesai sebelum tutup" → pindah ke H+1 08.00 (TC-07).
    await pada(h(0, 19, 15), () async {
      final p = await db.select(db.pengaturan).getSingle();
      await pengaturan.simpanAturanAntrian(
        aturan: const PengaturanJamTutup(aturan: AturanJamTutup.harusSelesai),
        horizonHari: p.horizonAntrianHari,
      );
    });
    expect(
      (await siklus(o.id, 'rencana')).first.mulaiRencanaPada,
      h(1, 8).millisecondsSinceEpoch,
    );
  });
}
