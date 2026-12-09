import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:beresin_laundry/platform/notifikasi_hp.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'alur_awal_test.dart'
    show isiPin, ketikPin, layarHp, lisensiAktifTes, tunggu;

/// Sprint 4: papan mesin lengkap (US-609 KP1/KP3, US-611 KP2), daftar order
/// per status (US-701), dan Siap Diambil (US-702).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Senin 11 Jan 2027 10.00 (buka 08.00–20.00).
  final jam = Clock.fixed(DateTime(2027, 1, 11, 10));

  late AppDatabase db;
  late NotifikasiNonaktif notif;
  late MesinRow mesinA;
  late PesananRepository pesanan;
  late MasterRepository master;

  Future<void> ketuk(WidgetTester tester, String kunci) async {
    final f = find.byKey(ValueKey(kunci));
    if (f.evaluate().isNotEmpty) {
      await Scrollable.ensureVisible(tester.element(f), alignment: 0.3);
      await tester.pump();
    }
    await tester.tap(f);
    await tunggu(tester);
  }

  Future<PesananRow> order(String nama, String layanan, int jumlah) async {
    final kelas = await (db.select(
      db.kelasKecepatan,
    )..where((k) => k.id.equals(DataBawaan.reguler))).getSingle();
    final l = (await master.ambilSemuaLayanan()).firstWhere(
      (x) => x.layanan.id == layanan,
    );
    return pesanan.buat(
      DraftOrder(
        namaPelanggan: nama,
        kelas: KelasOrder.dariRow(kelas),
        item: [DraftItem.dariLayanan(l, kelas, jumlah)],
      ),
    );
  }

  Future<void> siapkan(WidgetTester tester) async {
    layarHp(tester);
    db = AppDatabase(NativeDatabase.memory());
    notif = NotifikasiNonaktif();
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
    master = MasterRepository(db, antrian);
    pesanan = PesananRepository(db, PengaturanRepository(db, antrian), antrian);
    await master.tambahMesin(
      nama: 'Mesin A',
      kapasitasG: 8000,
      durasiMenit: 50,
    );
    mesinA = await db.select(db.mesin).getSingle();
  }

  Future<void> buka(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          lisensiAktifTes,
          pinHasherProvider.overrideWithValue(PinHasher(iterasi: 10)),
          clockProvider.overrideWithValue(jam),
          layananNotifikasiProvider.overrideWithValue(notif),
        ],
        child: const BeresinApp(),
      ),
    );
    await tunggu(tester);
    await ketikPin(tester, '135790');
  }

  Future<void> tutup(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final t = db.close();
    await tester.pump(const Duration(seconds: 1));
    await t;
  }

  Future<String> status(String id) async => (await (db.select(
    db.pesanan,
  )..where((o) => o.id.equals(id))).getSingle()).status;

  testWidgets('pilih siklus lain, timer sisa, notifikasi terjadwal, '
      'ketuk notifikasi → papan mesin', (tester) async {
    await withClock(jam, () async {
      await siapkan(tester);
      final o1 = await order('Bu Rina', 'layanan-cs', 8000);
      final o2 = await order('Pak Budi', 'layanan-cs', 8000);
      await buka(tester);

      // US-611 KP2: notifikasi diketuk → tab Mesin.
      notif.ketuk('mesin');
      await tunggu(tester);
      expect(find.byKey(const ValueKey('mesin_papan.kapasitas')), findsOne);
      expect(
        tester
            .widget<Text>(
              find.byKey(ValueKey('mesin_papan.keadaan_${mesinA.id}')),
            )
            .data,
        'Kosong',
      );
      // US-614: mesin kosong padahal ada antrian → pengingat 10.10.
      expect(
        notif.dijadwalkan.values.map((n) => n.waktu),
        contains(DateTime(2027, 1, 11, 10, 10)),
      );

      // US-609 KP3: pilih siklus Pak Budi (bukan yang terdepan).
      await ketuk(tester, 'mesin_papan.pilih_${mesinA.id}');
      final s2 = await (db.select(
        db.siklus,
      )..where((s) => s.pesananId.equals(o2.id))).getSingle();
      await ketuk(tester, 'mesin_papan.pilih_siklus_${s2.id}');
      expect(await status(o2.id), 'dicuci');
      expect(await status(o1.id), 'antri');

      // US-609 KP1: sisa waktu mm:ss.
      expect(
        tester
            .widget<Text>(
              find.byKey(ValueKey('mesin_papan.keadaan_${mesinA.id}')),
            )
            .data,
        'Berjalan · sisa 50:00',
      );
      // US-611: notifikasi selesai 10.50 & pengingat 11.00 terjadwal.
      await tester.pump(const Duration(seconds: 1));
      await tunggu(tester);
      final judul = notif.dijadwalkan.values.map((n) => n.judul).toList();
      expect(judul, contains('Mesin A selesai — Pak Budi'));
      expect(judul, contains('Mesin A sudah selesai'));

      await tutup(tester);
    });
  });

  testWidgets('tab Diproses → Siap Diambil, lalu Batalkan (5 detik)', (
    tester,
  ) async {
    await withClock(jam, () async {
      await siapkan(tester);
      // Setrika Saja tidak memakai mesin → langsung Diproses.
      final o = await order('Bu Sari', 'layanan-ss', 3000);
      expect(o.status, 'diproses');
      await buka(tester);

      await ketuk(tester, 'nav.order');
      await ketuk(tester, 'order.tab_diproses');
      expect(find.byKey(ValueKey('order.item_${o.id}')), findsOneWidget);
      await ketuk(tester, 'order.siap_${o.id}');
      expect(await status(o.id), 'siap_diambil');
      expect(find.text('${o.noNota} Siap Diambil'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('order.siap_batalkan')));
      await tunggu(tester);
      expect(await status(o.id), 'diproses');

      // Tab Siap Diambil kosong lagi.
      await ketuk(tester, 'order.tab_siap');
      expect(find.text('Tidak ada order Siap Diambil'), findsOneWidget);

      await tutup(tester);
    });
  });
}
