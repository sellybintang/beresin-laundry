import 'dart:io';

import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pelanggan_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/harga/harga_order.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late MasterRepository master;
  late PelangganRepository pelanggan;
  late PesananRepository pesanan;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    master = MasterRepository(db);
    pelanggan = PelangganRepository(db);
    pesanan = PesananRepository(db, PengaturanRepository(db));
  });
  tearDown(() => db.close());

  Future<KelasKecepatanRow> kelas(String id) =>
      (db.select(db.kelasKecepatan)..where((k) => k.id.equals(id))).getSingle();

  Future<LayananDetail> layanan(String id) async =>
      (await master.ambilSemuaLayanan()).firstWhere((l) => l.layanan.id == id);

  Future<DraftOrder> draft({
    String kelasId = DataBawaan.reguler,
    List<(String, int)> isi = const [('layanan-cs', 5300)],
    Diskon diskon = Diskon.tidakAda,
    String? pelangganId,
  }) async {
    final k = await kelas(kelasId);
    return DraftOrder(
      pelangganId: pelangganId,
      namaPelanggan: 'Bu Rina',
      kelas: KelasOrder.dariRow(k),
      item: [
        for (final (id, jumlah) in isi)
          DraftItem.dariLayanan(await layanan(id), k, jumlah),
      ],
      diskon: diskon,
    );
  }

  group('skema v2', () {
    test('P-13: pasca-cuci layanan satuan bawaan', () async {
      final bc = await layanan('layanan-bc-single');
      expect(bc.pascaCuciMenit, {
        DataBawaan.reguler: 240,
        DataBawaan.express: 120,
        DataBawaan.kilat: 60,
      });
      final sepatu = await layanan('layanan-sepatu');
      expect(sepatu.pascaCuciMenit, {
        DataBawaan.reguler: 1440,
        DataBawaan.express: 720,
        DataBawaan.kilat: 360,
      });
    });

    test('migrasi v1 → v2 mempertahankan data', () async {
      final dir = Directory.systemTemp.createTempSync('beresin_migrasi');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = File('${dir.path}/v1.db');

      // Buat database v2, lalu turunkan ke bentuk v1 (tanpa tabel/kolom v2
      // dan tanpa pasca-cuci satuan) seperti di HP yang memasang Sprint 1.
      final a = AppDatabase(NativeDatabase(file));
      await a.into(a.pelanggan).insert(PelangganCompanion.insert(nama: 'Lama'));
      await a.customStatement('DROP TABLE layanan_biaya_kelas');
      for (final k in [
        'biaya_kelas_rp',
        'biaya_jenis_snapshot',
        'biaya_nilai_snapshot',
        'berat_minimal_g_snapshot',
        'pembulatan_g_snapshot',
        'urutan',
      ]) {
        await a.customStatement('ALTER TABLE item_pesanan DROP COLUMN $k');
      }
      await a.customStatement('ALTER TABLE pesanan DROP COLUMN diskon_jenis');
      await a.customStatement('ALTER TABLE pesanan DROP COLUMN diskon_nilai');
      await a.customStatement(
        'DELETE FROM layanan_pasca_cuci WHERE layanan_id IN '
        "(SELECT id FROM layanan WHERE tipe = 'satuan')",
      );
      await a.customStatement('PRAGMA user_version = 1');
      await a.close();

      final b = AppDatabase(NativeDatabase(file));
      addTearDown(b.close);
      expect((await b.select(b.pelanggan).getSingle()).nama, 'Lama');
      expect(await b.select(b.layananBiayaKelas).get(), isEmpty);
      final pasca = await (b.select(
        b.layananPascaCuci,
      )..where((p) => p.layananId.equals('layanan-karpet'))).get();
      expect(pasca, hasLength(3));
      // Order bisa disimpan di database hasil migrasi.
      final r = PesananRepository(b, PengaturanRepository(b));
      final m = MasterRepository(b);
      final k = await (b.select(
        b.kelasKecepatan,
      )..where((x) => x.id.equals(DataBawaan.reguler))).getSingle();
      final l = (await m.ambilSemuaLayanan()).firstWhere(
        (x) => x.layanan.id == 'layanan-karpet',
      );
      final o = await r.buat(
        DraftOrder(
          namaPelanggan: 'Lama',
          kelas: KelasOrder.dariRow(k),
          item: [DraftItem.dariLayanan(l, k, 3500)],
        ),
      );
      expect(o.totalRp, 52500);
    });
  });

  group('US-301/302 layanan', () {
    test('tambah layanan satuan dengan biaya kelas khusus (P-16)', () async {
      final id = await master.simpanLayanan(
        const DataLayanan(
          nama: 'Helm',
          tipe: TipeLayanan.satuan,
          hargaRp: 20000,
          satuanHitungId: 'satuan-pcs',
          pakaiMesin: false,
          pascaCuciMenit: {DataBawaan.reguler: 1440},
          biaya: {
            // sama dengan bawaan kelas → tidak disimpan tersendiri
            DataBawaan.express: BiayaKelas(JenisBiaya.persen, 5000),
            DataBawaan.kilat: BiayaKelas(JenisBiaya.nominal, 15000),
          },
        ),
      );
      final l = await layanan(id);
      expect(l.biayaKhusus, {
        DataBawaan.kilat: const BiayaKelas(JenisBiaya.nominal, 15000),
      });
      expect(
        l.biayaUntuk(await kelas(DataBawaan.express)),
        const BiayaKelas(JenisBiaya.persen, 5000),
      );
      expect(l.pascaCuciMenit[DataBawaan.reguler], 1440);
    });

    test('validasi: harga > 0, bobot setara wajib bila pakai mesin', () async {
      await expectLater(
        master.simpanLayanan(
          const DataLayanan(nama: 'X', tipe: TipeLayanan.kiloan, hargaRp: 0),
        ),
        throwsA(isA<GalatValidasi>()),
      );
      await expectLater(
        master.simpanLayanan(
          const DataLayanan(
            nama: 'Gorden',
            tipe: TipeLayanan.satuan,
            hargaRp: 10000,
            satuanHitungId: 'satuan-m',
          ),
        ),
        throwsA(
          isA<GalatValidasi>().having(
            (e) => e.pesan,
            'pesan',
            contains('bobot'),
          ),
        ),
      );
    });
  });

  group('US-303 kelas', () {
    test('minimal 1 kelas aktif', () async {
      await master.aturKelasAktif(DataBawaan.kilat, aktif: false);
      await master.aturKelasAktif(DataBawaan.express, aktif: false);
      await expectLater(
        master.aturKelasAktif(DataBawaan.reguler, aktif: false),
        throwsA(isA<GalatValidasi>()),
      );
    });

    test('urutan prioritas diubah', () async {
      await master.urutkanKelas([
        DataBawaan.express,
        DataBawaan.kilat,
        DataBawaan.reguler,
      ]);
      expect((await kelas(DataBawaan.express)).prioritas, 1);
      expect((await kelas(DataBawaan.kilat)).prioritas, 2);
    });

    test('kelas baru: prioritas terendah, pasca-cuci disalin', () async {
      final id = await master.simpanKelas(
        nama: 'Santai',
        biaya: const BiayaKelas(JenisBiaya.nominal, 0),
        janjiJam: 72,
        bolehMenyalip: false,
      );
      expect((await kelas(id)).prioritas, 4);
      final cs = await layanan('layanan-cs');
      expect(cs.pascaCuciMenit[id], 480); // dari Reguler
      await expectLater(
        master.simpanKelas(
          nama: 'santai',
          biaya: BiayaKelas.nol,
          janjiJam: 1,
          bolehMenyalip: false,
        ),
        throwsA(isA<GalatValidasi>()),
      );
    });
  });

  group('US-302/305 satuan & kategori', () {
    test('nama unik, bisa ditambah & dinonaktifkan', () async {
      await master.simpanSatuan(nama: 'lembar');
      await expectLater(
        master.simpanSatuan(nama: 'PCS'),
        throwsA(isA<GalatValidasi>()),
      );
      await master.simpanKategoriPengeluaran(nama: 'Bensin');
      final k = (await db.select(db.kategoriPengeluaran).get()).firstWhere(
        (k) => k.nama == 'Bensin',
      );
      await master.aturKategoriAktif(k.id, aktif: false);
      expect(
        (await db.select(db.kategoriPengeluaran).get())
            .firstWhere((x) => x.id == k.id)
            .nonaktif,
        isTrue,
      );
    });
  });

  group('US-401..403 pelanggan', () {
    test('tambah, cari nama/no. HP, HP duplikat', () async {
      final id = await pelanggan.simpan(
        nama: 'Rina Wulandari',
        noHp: '+62 812-3456-7890',
      );
      await pelanggan.simpan(nama: 'Dedi', noHp: '0857 1111 2222');
      Future<List<String>> cari(String q) async =>
          (await pelanggan.pantauCari(q).first)
              .map((p) => p.pelanggan.nama)
              .toList();
      expect(await cari('rina'), ['Rina Wulandari']);
      expect(await cari('0812 3456'), ['Rina Wulandari']);
      expect(await cari('628571111'), ['Dedi']);

      await expectLater(
        pelanggan.simpan(nama: 'Rina 2', noHp: '081234567890'),
        throwsA(isA<GalatNoHpSama>().having((e) => e.pelanggan.id, 'id', id)),
      );
      // Owner memilih tetap membuat pelanggan baru.
      await pelanggan.simpan(
        nama: 'Rina 2',
        noHp: '081234567890',
        izinkanNoHpSama: true,
      );
      // P-15: 10–13 digit.
      await expectLater(
        pelanggan.simpan(nama: 'X', noHp: '081234'),
        throwsA(isA<GalatValidasi>()),
      );
    });

    test('pencarian 10.000 pelanggan ≤ 1 detik (US-401 KP1)', () async {
      await db.batch((b) {
        for (var i = 0; i < 10000; i++) {
          b.insert(
            db.pelanggan,
            PelangganCompanion.insert(
              nama: 'Pelanggan $i',
              noHp: Value('0812${i.toString().padLeft(8, '0')}'),
            ),
          );
        }
      });
      final sw = Stopwatch()..start();
      final hasil = await pelanggan.pantauCari('9999').first;
      sw.stop();
      expect(hasil.map((p) => p.pelanggan.nama), contains('Pelanggan 9999'));
      expect(sw.elapsedMilliseconds, lessThan(1000));
    });

    test('riwayat: jumlah order, total belanja, piutang', () async {
      final id = await pelanggan.simpan(nama: 'Rina');
      await pesanan.buat(await draft(pelangganId: id));
      final batal = await pesanan.buat(await draft(pelangganId: id));
      await pesanan.batalkan(batal.id, 'Salah input');
      final ringkas = (await pelanggan.pantauCari('Rina').first).single;
      expect(ringkas.jumlahOrder, 1);
      expect(ringkas.piutangRp, 37100); // belum ada pembayaran (Sprint 5)
      final d = await pelanggan.pantauDetail(id).first;
      expect(d!.order, hasLength(2));
      expect(d.totalBelanjaRp, 37100);
      expect(d.piutangRp, 37100);
    });
  });

  group('US-501/504 order baru', () {
    test('simpan order multi-layanan dengan biaya kelas & diskon', () async {
      final t = DateTime(2027, 1, 11, 10);
      final o = await withClock(
        Clock.fixed(t),
        () async => pesanan.buat(
          await draft(
            kelasId: DataBawaan.express,
            isi: [('layanan-cs', 5000), ('layanan-sepatu', 1000)],
            diskon: const Diskon.persen(1000),
          ),
        ),
      );
      expect(o.noNota, 'BRS-20270111-0001');
      expect(o.subtotalRp, 65000);
      expect(o.biayaKelasRp, 32500);
      expect(o.diskonRp, 9750);
      expect(o.totalRp, 87750);
      expect(o.status, StatusPesanan.antri);
      expect(o.beratMesinG, 5000);
      expect(o.pascaCuciMenitSnapshot, 720); // sepatu Express 12 jam
      expect(o.kelasNamaSnapshot, 'Express');
      expect(o.berisikoTerlambat, isTrue); // belum ada mesin aktif

      final item = await db.select(db.itemPesanan).get();
      expect(item, hasLength(2));
      expect(item.first.biayaKelasRp, 17500);

      final riwayat = await db.select(db.riwayatPesanan).get();
      expect(riwayat.single.jenis, 'dibuat');
    });

    test('nomor nota berurutan per hari, tidak dipakai ulang', () async {
      final h1 = DateTime(2027, 1, 11, 9);
      Future<String> buat(DateTime t) async => (await withClock(
        Clock.fixed(t),
        () async => pesanan.buat(await draft()),
      )).noNota;
      final a = await buat(h1);
      final b = await buat(h1);
      final idB = (await db.select(db.pesanan).get()).last.id;
      await pesanan.batalkan(idB, 'Dobel');
      final c = await buat(h1);
      final d = await buat(DateTime(2027, 1, 12, 9));
      expect(
        [a, b, c, d],
        [
          'BRS-20270111-0001',
          'BRS-20270111-0002',
          'BRS-20270111-0003',
          'BRS-20270112-0001',
        ],
      );
    });

    test('order tanpa mesin langsung Diproses (TC-15)', () async {
      final o = await withClock(
        Clock.fixed(DateTime(2027, 1, 11, 10)),
        () async => pesanan.buat(await draft(isi: [('layanan-ss', 5000)])),
      );
      expect(o.status, StatusPesanan.diproses);
      expect(o.beratMesinG, 0);
      expect(
        DateTime.fromMillisecondsSinceEpoch(o.estimasiNotaPada),
        DateTime(2027, 1, 13, 10),
      );
    });

    test('order wajib berisi layanan & diskon tidak melebihi total', () async {
      final k = await kelas(DataBawaan.reguler);
      await expectLater(
        pesanan.buat(
          DraftOrder(
            namaPelanggan: 'X',
            kelas: KelasOrder.dariRow(k),
            item: const [],
          ),
        ),
        throwsA(isA<GalatValidasi>()),
      );
      await expectLater(
        pesanan.buat(await draft(diskon: const Diskon.nominal(999999))),
        throwsA(isA<GalatValidasi>()),
      );
    });
  });

  group('US-505/506 ubah & batal', () {
    test(
      'ubah: alasan wajib, total dihitung ulang, harga lama tetap',
      () async {
        final o = await pesanan.buat(await draft());
        // Harga master naik setelah order dibuat (RB-12).
        await master.ubahHargaLayanan('layanan-cs', 9000);
        final d = await pesanan.draftDariPesanan(o.id);
        final ubah = DraftOrder(
          namaPelanggan: d.namaPelanggan,
          kelas: d.kelas,
          item: [d.item.single.denganJumlah(6000)],
          diskon: const Diskon.nominal(2000),
        );
        await expectLater(
          pesanan.ubah(o.id, ubah, ''),
          throwsA(isA<GalatValidasi>()),
        );
        await pesanan.ubah(o.id, ubah, 'Salah timbang');
        final baru = await (db.select(
          db.pesanan,
        )..where((x) => x.id.equals(o.id))).getSingle();
        expect(baru.totalRp, 6 * 7000 - 2000);
        expect(baru.estimasiNotaPada, o.estimasiNotaPada); // RB-09
        final r = await (db.select(
          db.riwayatPesanan,
        )..where((x) => x.jenis.equals('diubah'))).getSingle();
        expect(r.alasan, 'Salah timbang');
        expect(r.sebelum, contains('5,3 kg'));
        expect(r.sesudah, contains('6 kg'));
      },
    );

    test('batal: alasan wajib; order batal tidak bisa diubah', () async {
      final o = await pesanan.buat(await draft());
      await expectLater(
        pesanan.batalkan(o.id, ''),
        throwsA(isA<GalatValidasi>()),
      );
      await pesanan.batalkan(o.id, 'Pelanggan batal');
      final b = await (db.select(
        db.pesanan,
      )..where((x) => x.id.equals(o.id))).getSingle();
      expect(b.status, StatusPesanan.dibatalkan);
      expect(b.alasanBatal, 'Pelanggan batal');
      await expectLater(
        pesanan.ubah(o.id, await draft(), 'coba ubah'),
        throwsA(isA<GalatValidasi>()),
      );
    });
  });
}
