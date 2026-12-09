import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'alur_awal_test.dart'
    show isiPin, ketikPin, layarHp, lisensiAktifTes, tunggu;

/// Tab Mesin versi dasar (P-18), kapasitas di Beranda (US-613), pratinjau
/// antrian di Order Baru (US-607).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Senin 11 Jan 2027 10.00 (buka 08.00–20.00).
  final jam = Clock.fixed(DateTime(2027, 1, 11, 10));

  Future<void> ketuk(WidgetTester tester, String kunci) async {
    final f = find.byKey(ValueKey(kunci));
    await Scrollable.ensureVisible(tester.element(f), alignment: 0.3);
    await tester.pump();
    await tester.tap(f);
    await tunggu(tester);
  }

  testWidgets('order masuk antrian → Mulai → Selesai di tab Mesin', (
    tester,
  ) async {
    await withClock(jam, () async {
      layarHp(tester);
      final db = AppDatabase(NativeDatabase.memory());
      await isiPin(tester, db, (hash, salt) async {
        await db
            .update(db.pengaturan)
            .write(
              PengaturanCompanion(
                pinHash: Value(hash),
                pinSalt: Value(salt),
                namaLaundry: const Value('Laundry Bu Rina'),
                setupSelesai: const Value(true),
              ),
            );
      });
      final antrian = AntrianRepository(db);
      final master = MasterRepository(db, antrian);
      await master.tambahMesin(
        nama: 'Mesin A',
        kapasitasG: 8000,
        durasiMenit: 50,
      );
      final mesin = await db.select(db.mesin).getSingle();
      final pesanan = PesananRepository(
        db,
        PengaturanRepository(db, antrian),
        antrian,
      );
      final kelas = await (db.select(
        db.kelasKecepatan,
      )..where((k) => k.id.equals(DataBawaan.reguler))).getSingle();
      final cs = (await master.ambilSemuaLayanan()).firstWhere(
        (l) => l.layanan.id == 'layanan-cs',
      );
      final o = await pesanan.buat(
        DraftOrder(
          namaPelanggan: 'Bu Rina',
          kelas: KelasOrder.dariRow(kelas),
          item: [DraftItem.dariLayanan(cs, kelas, 12000)],
        ),
      );
      expect(o.status, 'antri');

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            lisensiAktifTes,
            pinHasherProvider.overrideWithValue(PinHasher(iterasi: 10)),
            clockProvider.overrideWithValue(jam),
          ],
          child: const BeresinApp(),
        ),
      );
      await tunggu(tester);
      await ketikPin(tester, '135790');

      // US-613 KP1: 2 siklus rencana hari ini dari 15 (toleransi 30).
      expect(find.text('Kapasitas hari ini: 2 dari 15 siklus'), findsOneWidget);

      await ketuk(tester, 'nav.mesin');
      expect(find.byKey(ValueKey('mesin_papan.kartu_${mesin.id}')), findsOne);
      expect(find.textContaining(o.noNota), findsWidgets);

      await ketuk(tester, 'mesin_papan.mulai_${mesin.id}');
      expect(
        find.byKey(ValueKey('mesin_papan.selesai_${mesin.id}')),
        findsOneWidget,
      );
      expect(
        (await (db.select(
          db.pesanan,
        )..where((x) => x.id.equals(o.id))).getSingle()).status,
        'dicuci',
      );

      await ketuk(tester, 'mesin_papan.selesai_${mesin.id}');
      // Sisa 4 kg masih antri; tombol Mulai muncul lagi.
      expect(
        find.byKey(ValueKey('mesin_papan.mulai_${mesin.id}')),
        findsOneWidget,
      );
      expect(
        (await (db.select(
          db.pesanan,
        )..where((x) => x.id.equals(o.id))).getSingle()).status,
        'antri',
      );

      // Mesin rusak → kartu menampilkan status, tombol Mulai hilang.
      await ketuk(tester, 'mesin_papan.menu_${mesin.id}');
      await ketuk(tester, 'mesin_papan.status_rusak');
      expect(
        find.byKey(ValueKey('mesin_papan.mulai_${mesin.id}')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('mesin_papan.berisiko')),
        findsOneWidget,
      );

      await tester.pumpWidget(const SizedBox());
      final tutup = db.close();
      await tester.pump(const Duration(seconds: 1));
      await tutup;
    });
  });
}
