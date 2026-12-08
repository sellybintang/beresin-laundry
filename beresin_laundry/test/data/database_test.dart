import 'dart:io';

import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/db/enkripsi.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// SQLite3MultipleCiphers tidak mengizinkan kunci pada database memori;
/// enkripsi diuji terpisah dengan file sungguhan (grup "enkripsi").
AppDatabase dbMemori() => AppDatabase(NativeDatabase.memory());

void main() {
  group('skema v2 & data bawaan (ARSITEKTUR B, WBS 3.2/3.7)', () {
    late AppDatabase db;
    setUp(() => db = dbMemori());
    tearDown(() => db.close());

    test('23 tabel dibuat (v2: + layanan_biaya_kelas)', () {
      expect(db.allTables.length, 23);
    });

    test('pengaturan: 1 baris dengan nilai bawaan', () async {
      final p = await db.select(db.pengaturan).getSingle();
      expect(p.id, 'utama');
      expect(p.namaLaundry, '');
      expect(p.prefixNota, 'BRS');
      expect(p.aturanJamTutup, 'toleransi');
      expect(p.toleransiMenit, 30);
      expect(p.horizonAntrianHari, 60);
      expect(p.batasBelumDiambilHari, 7);
      expect(p.batasTindakLanjutHari, 30);
      expect(p.setupSelesai, isFalse);
      expect(p.pinHash, isNull);
    });

    test('jam operasional 08.00â€“20.00 setiap hari', () async {
      final jam = await db.select(db.jamOperasional).get();
      expect(jam, hasLength(7));
      expect(
        jam.every(
          (j) => j.bukaMenit == 480 && j.tutupMenit == 1200 && !j.tutup,
        ),
        isTrue,
      );
    });

    test('kelas kecepatan bawaan (BRD 8.2.1)', () async {
      final kelas = await (db.select(
        db.kelasKecepatan,
      )..orderBy([(k) => OrderingTerm(expression: k.prioritas)])).get();
      expect(kelas.map((k) => k.nama), ['Kilat', 'Express', 'Reguler']);
      expect(kelas.map((k) => k.nilaiBiaya), [10000, 5000, 0]);
      expect(kelas.map((k) => k.janjiMinimumJam), [6, 24, 48]);
      expect(kelas.map((k) => k.bolehMenyalip), [true, true, false]);
    });

    test('layanan, satuan, pasca-cuci, kategori pengeluaran', () async {
      final layanan = await db.select(db.layanan).get();
      expect(layanan, hasLength(DataBawaan.layanan.length));
      final cs = layanan.firstWhere((l) => l.nama == 'Cuci Setrika');
      expect(cs.hargaRp, 7000);
      expect(cs.beratMinimalG, 3000);
      final karpet = layanan.firstWhere((l) => l.nama == 'Karpet');
      expect(karpet.satuanHitungId, 'satuan-m2');
      expect(karpet.izinkanDesimal, isTrue);
      expect(karpet.pakaiMesin, isFalse);
      final queen = layanan.firstWhere((l) => l.nama == 'Bed Cover Queen/King');
      expect(queen.bobotSetaraG, 5000);

      final pasca = await (db.select(
        db.layananPascaCuci,
      )..where((p) => p.layananId.equals('layanan-cs'))).get();
      final perKelas = {for (final p in pasca) p.kelasId: p.durasiMenit};
      expect(perKelas, {
        DataBawaan.reguler: 480,
        DataBawaan.express: 180,
        DataBawaan.kilat: 120,
      });

      expect(await db.select(db.satuanHitung).get(), hasLength(5));
      expect(await db.select(db.kategoriPengeluaran).get(), hasLength(10));
    });

    test('foreign key aktif', () async {
      await expectLater(
        db
            .into(db.layananPascaCuci)
            .insert(
              LayananPascaCuciCompanion.insert(
                layananId: 'tidak-ada',
                kelasId: DataBawaan.reguler,
                durasiMenit: 60,
              ),
            ),
        throwsA(isA<SqliteException>()),
      );
    });

    test('riwayat_pesanan hanya bisa ditambah', () async {
      await db.customStatement('PRAGMA foreign_keys = OFF');
      await db
          .into(db.riwayatPesanan)
          .insert(
            RiwayatPesananCompanion.insert(
              id: const Value('r1'),
              pesananId: 'p1',
              terjadiPada: 1,
              jenis: 'dibuat',
            ),
          );
      await expectLater(
        db.customStatement("UPDATE riwayat_pesanan SET jenis = 'x'"),
        throwsA(isA<SqliteException>()),
      );
      await expectLater(
        db.customStatement('DELETE FROM riwayat_pesanan'),
        throwsA(isA<SqliteException>()),
      );
    });
  });

  group('enkripsi (spike ADR-09)', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('beresin_enc'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('file terenkripsi; kunci salah tidak bisa membuka', () async {
      final file = File('${dir.path}/uji.db');
      final kunci = EnkripsiDatabase.buatKunciHex();

      final db1 = AppDatabase(
        NativeDatabase(
          file,
          setup: (d) => EnkripsiDatabase.pasangKunci(d, kunci),
        ),
      );
      await db1
          .into(db1.pelanggan)
          .insert(PelangganCompanion.insert(nama: 'Bu Rina Rahasia'));
      await db1.close();

      final bytes = file.readAsBytesSync();
      expect(String.fromCharCodes(bytes.take(15)), isNot('SQLite format 3'));
      expect(String.fromCharCodes(bytes).contains('Bu Rina Rahasia'), isFalse);

      // Kunci benar â†’ data terbaca.
      final db2 = AppDatabase(
        NativeDatabase(
          file,
          setup: (d) => EnkripsiDatabase.pasangKunci(d, kunci),
        ),
      );
      expect(
        (await db2.select(db2.pelanggan).getSingle()).nama,
        'Bu Rina Rahasia',
      );
      await db2.close();

      // Kunci lain â†’ gagal dibuka.
      final db3 = AppDatabase(
        NativeDatabase(
          file,
          setup: (d) =>
              EnkripsiDatabase.pasangKunci(d, EnkripsiDatabase.buatKunciHex()),
        ),
      );
      await expectLater(
        db3.select(db3.pelanggan).get(),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            contains('Kunci database salah'),
          ),
        ),
      );
      await db3.close();
    });

    test('format kunci dicek', () {
      expect(
        EnkripsiDatabase.buatKunciHex(),
        matches(RegExp(r'^[0-9a-f]{64}$')),
      );
    });
  });
}
