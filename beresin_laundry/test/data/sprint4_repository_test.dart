import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/notifikasi_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/notifikasi/rencana_notifikasi.dart';
import 'package:beresin_laundry/platform/notifikasi_hp.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Sprint 4 lewat database: atur antrian manual (US-612), Siap Diambil
/// (US-702), riwayat status (US-703), daftar per status (US-701), dan
/// penyelarasan notifikasi (US-611, US-614).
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
    });
  });
  tearDown(() => db.close());

  Future<MesinRow> mesin(String nama) =>
      (db.select(db.mesin)..where((m) => m.nama.equals(nama))).getSingle();

  Future<PesananRow> buat(
    DateTime t,
    String kelasId,
    List<(String, int)> isi, {
    String nama = 'Bu Rina',
    String? noHp,
  }) => pada(t, () async {
    final k = await (db.select(
      db.kelasKecepatan,
    )..where((x) => x.id.equals(kelasId))).getSingle();
    final semua = await master.ambilSemuaLayanan();
    return pesanan.buat(
      DraftOrder(
        namaPelanggan: nama,
        noHp: noHp,
        kelas: KelasOrder.dariRow(k),
        item: [
          for (final (id, j) in isi)
            DraftItem.dariLayanan(
              semua.firstWhere((l) => l.layanan.id == id),
              k,
              j,
            ),
        ],
      ),
    );
  });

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

  Future<int> noAntrian(String id) async =>
      (await siklus(id, 'rencana')).first.urutanAntrian;

  Future<List<RiwayatPesananRow>> riwayat(String id, String jenis) =>
      (db.select(db.riwayatPesanan)
            ..where((r) => r.pesananId.equals(id) & r.jenis.equals(jenis))
            ..orderBy([(r) => OrderingTerm(expression: r.terjadiPada)]))
          .get();

  group('US-612 atur antrian manual (SPEC 7.2)', () {
    test('naik/turun hanya di antara order kelas yang sama', () async {
      // A & B dipakai #1 & #2; #3 dan #4 menunggu.
      final o1 = await buat(h(0, 8), DataBawaan.reguler, [
        ('layanan-cs', 8000),
      ]);
      await buat(h(0, 8, 1), DataBawaan.reguler, [('layanan-cs', 8000)]);
      final o3 = await buat(h(0, 8, 2), DataBawaan.reguler, [
        ('layanan-cs', 8000),
      ]);
      final o4 = await buat(h(0, 8, 3), DataBawaan.reguler, [
        ('layanan-cs', 8000),
      ]);
      expect(await noAntrian(o3.id), 3);
      expect(await noAntrian(o4.id), 4);

      await pada(h(0, 8, 5), () => antrian.geserOrder(o4.id, naik: true));
      expect(await noAntrian(o4.id), 3);
      expect(await noAntrian(o3.id), 4);
      expect(
        (await riwayat(o4.id, 'antrian_manual')).single.sesudah,
        'Dinaikkan di antrian',
      );

      await pada(h(0, 8, 6), () => antrian.geserOrder(o4.id, naik: false));
      expect(await noAntrian(o3.id), 3);
      expect(await noAntrian(o4.id), 4);

      // Paling depan Reguler; Express tidak bisa dilewati (Q-01).
      await buat(h(0, 8, 7), DataBawaan.express, [('layanan-cs', 8000)]);
      await expectLater(
        pada(h(0, 8, 8), () => antrian.geserOrder(o1.id, naik: true)),
        throwsA(
          isA<GalatValidasi>().having(
            (e) => e.pesan,
            'pesan',
            contains('Sudah paling depan di kelasnya'),
          ),
        ),
      );
      await expectLater(
        pada(h(0, 8, 8), () => antrian.geserOrder(o4.id, naik: false)),
        throwsA(isA<GalatValidasi>()),
      );
    });

    test('kunci ke mesin, item tidak muat ditolak, mesin rusak melepas '
        'kunci', () async {
      final o = await buat(h(0, 8), DataBawaan.reguler, [
        ('layanan-cs', 12000),
      ]);
      final b = await mesin('B');
      await pada(h(0, 8, 1), () => antrian.kunciKeMesin(o.id, b.id));
      final r = await siklus(o.id, 'rencana');
      expect(r.map((s) => s.mesinId).toSet(), {b.id});
      expect(r.map((s) => s.beratG), [8000, 4000]);
      expect((await baca(o.id)).kunciMesinId, b.id);

      // Mesin kecil 4 kg: bed cover 5 kg tidak muat.
      await pada(
        h(0, 8, 2),
        () => master.tambahMesin(nama: 'D', kapasitasG: 4000, durasiMenit: 40),
      );
      final bc = await buat(h(0, 8, 3), DataBawaan.reguler, [
        ('layanan-bc-queen', 1000),
      ]);
      final d = await mesin('D');
      await expectLater(
        pada(h(0, 8, 4), () => antrian.kunciKeMesin(bc.id, d.id)),
        throwsA(
          isA<GalatValidasi>().having(
            (e) => e.pesan,
            'pesan',
            contains('tidak muat di D'),
          ),
        ),
      );

      // SPEC 7.2: mesin tujuan rusak → kunci dilepas, owner diberi tahu.
      final dilepas = await pada(
        h(0, 8, 5),
        () => antrian.ubahStatusMesin(b.id, StatusMesin.rusak),
      );
      expect(dilepas, [o.noNota]);
      expect((await baca(o.id)).kunciMesinId, isNull);
      expect(
        (await siklus(o.id, 'rencana')).every((s) => s.mesinId != b.id),
        isTrue,
      );
      expect((await riwayat(o.id, 'kunci_mesin')).map((r) => r.sesudah), [
        'Dikunci ke B',
        'Kunci mesin dilepas (mesin tidak aktif)',
      ]);
    });
  });

  test('US-703 perubahan status tercatat di riwayat', () async {
    final o = await buat(h(0, 8), DataBawaan.reguler, [('layanan-cs', 5000)]);
    final s = (await siklus(o.id, 'rencana')).single;
    await pada(h(0, 8, 1), () => antrian.mulaiSiklus(s.id));
    await pada(h(0, 8, 51), () => antrian.selesaiSiklus(s.id));
    final st = await riwayat(o.id, 'status');
    expect(st.map((r) => '${r.sebelum}→${r.sesudah}'), [
      'antri→dicuci',
      'dicuci→diproses',
    ]);
  });

  group('US-702 Siap Diambil', () {
    test('dari Diproses, bisa dibatalkan (5 detik)', () async {
      // Setrika Saja tidak memakai mesin → langsung Diproses.
      final o = await buat(h(0, 9), DataBawaan.reguler, [('layanan-ss', 3000)]);
      expect(o.status, StatusPesanan.diproses);
      await pada(h(0, 10), () => pesanan.tandaiSiapDiambil(o.id));
      var x = await baca(o.id);
      expect(x.status, StatusPesanan.siapDiambil);
      expect(x.siapDiambilPada, h(0, 10).millisecondsSinceEpoch);
      expect((await riwayat(o.id, 'status')).single.sesudah, 'siap_diambil');

      // Riwayat tidak pernah dihapus: pengurungan dicatat baris baru.
      await pada(h(0, 10), () => pesanan.batalkanSiapDiambil(o.id));
      x = await baca(o.id);
      expect(x.status, StatusPesanan.diproses);
      expect(x.siapDiambilPada, isNull);
      final r = await riwayat(o.id, 'status');
      expect(r.map((e) => '${e.sebelum}→${e.sesudah}'), [
        'diproses→siap_diambil',
        'siap_diambil→diproses',
      ]);
      expect(r.last.alasan, 'Tanda Siap Diambil dibatalkan');
    });

    test('order yang masih antri tidak bisa Siap Diambil', () async {
      final o = await buat(h(0, 8), DataBawaan.reguler, [('layanan-cs', 5000)]);
      await expectLater(
        pada(h(0, 8, 1), () => pesanan.tandaiSiapDiambil(o.id)),
        throwsA(isA<GalatValidasi>()),
      );
    });
  });

  test(
    'US-701 daftar per status, tenggat terdekat di atas, cari no. HP',
    () async {
      final a = await buat(
        h(0, 8),
        DataBawaan.reguler,
        [('layanan-ss', 3000)],
        nama: 'Ani',
        noHp: '081234567890',
      );
      final b = await buat(h(0, 8, 5), DataBawaan.kilat, [
        ('layanan-ss', 3000),
      ], nama: 'Budi');
      await buat(h(0, 8, 10), DataBawaan.reguler, [
        ('layanan-cs', 5000),
      ], nama: 'Cici');

      final diproses = await pesanan
          .pantauDaftar('', status: {StatusPesanan.diproses})
          .first;
      // Kilat (Budi) tenggatnya lebih dekat.
      expect(diproses.map((o) => o.namaPelangganSnapshot), ['Budi', 'Ani']);
      final antri = await pesanan
          .pantauDaftar(
            '',
            status: {StatusPesanan.diterima, StatusPesanan.antri},
          )
          .first;
      expect(antri.map((o) => o.namaPelangganSnapshot), ['Cici']);

      final hp = await pesanan.pantauDaftar('4567').first;
      expect(hp.map((o) => o.id), [a.id]);
      expect(b.status, StatusPesanan.diproses);
    },
  );

  group('US-611 / US-614 notifikasi terjadwal', () {
    test(
      'Mulai → selesai & pengingat; Selesai → dibatalkan; uji tetap',
      () async {
        final hp = NotifikasiNonaktif();
        final notif = NotifikasiRepository(db, antrian, hp);
        final o = await buat(h(0, 8), DataBawaan.reguler, [
          ('layanan-cs', 5000),
        ]);
        final s = (await siklus(o.id, 'rencana')).single;
        await pada(h(0, 8), () => antrian.mulaiSiklus(s.id));
        await hp.jadwalkan(
          NotifikasiTerjadwal(
            kunci: NotifikasiTerjadwal.kunciUji,
            jenis: JenisNotifikasi.siklusSelesai,
            waktu: h(0, 8, 1),
            judul: 'uji',
            isi: '',
          ),
        );

        await pada(h(0, 8), notif.sinkronkan);
        final n =
            hp.dijadwalkan.values
                .where((x) => x.kunci != NotifikasiTerjadwal.kunciUji)
                .toList()
              ..sort((a, b) => a.waktu.compareTo(b.waktu));
        expect(n.map((x) => (x.jenis, x.waktu)), [
          (JenisNotifikasi.siklusSelesai, h(0, 8, 50)),
          (JenisNotifikasi.pengingatSelesai, h(0, 9)),
        ]);
        expect(n.first.judul, 'A selesai — Bu Rina');

        await pada(h(0, 8, 52), () => antrian.selesaiSiklus(s.id));
        await pada(h(0, 8, 52), notif.sinkronkan);
        expect(hp.dijadwalkan.keys, [NotifikasiTerjadwal.idUji]);
      },
    );

    test('mesin kosong padahal ada antrian → pengingat 10 menit', () async {
      final hp = NotifikasiNonaktif();
      final notif = NotifikasiRepository(db, antrian, hp);
      await buat(h(0, 9), DataBawaan.reguler, [('layanan-cs', 5000)]);
      final rencana = await pada(h(0, 9), notif.sinkronkan);
      expect(rencana.first.jenis, JenisNotifikasi.mesinKosong);
      expect(rencana.first.judul, 'A kosong');
      expect(rencana.first.waktu, h(0, 9, 10));
      // Disinkronkan lagi 5 menit kemudian: tidak dobel.
      await pada(h(0, 9, 5), notif.sinkronkan);
      expect(
        hp.dijadwalkan.values.where((x) => x.waktu == h(0, 9, 10)).length,
        1,
      );
    });
  });
}
