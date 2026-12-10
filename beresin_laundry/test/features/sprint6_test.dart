import 'dart:io';

import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/repository/backup_repository.dart';
import 'package:beresin_laundry/data/repository/lisensi_repository.dart';
import 'package:beresin_laundry/domain/lisensi/kunci_lisensi.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:beresin_laundry/features/laporan/laporan_pages.dart';
import 'package:beresin_laundry/platform/berkas.dart';
import 'package:beresin_laundry/platform/notifikasi_hp.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lisensi/lisensi.dart';
import 'package:material_ui/material_ui.dart';

import 'alur_awal_test.dart'
    show isiPin, ketikPin, layarHp, lisensiAktifTes, tunggu;

/// Sprint 6 lewat layar: aktivasi (US-101/102, LT-01/05/10), Lupa PIN
/// (LT-11), pengeluaran + dashboard + laporan (US-901, 1001..1004), backup &
/// pulihkan (US-1201..1203).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  final senin = DateTime(2027, 1, 4, 9);
  const noLisensi = 'BL-4QZ7M-8KD2Z';
  late AppDatabase db;
  late String idHp;
  late String kodeHp;
  late Directory tmp;
  late BerkasTiruan dokumen;
  var sekarang = senin;

  setUpAll(() async {
    idHp = await IdPerangkat.dariAndroidId('hp-owner-1');
    kodeHp = await (await KunciUji.penandatangan()).buatKode(
      noLisensi: noLisensi,
      idPerangkat: idHp,
    );
  });

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('beresin_s6w');
    dokumen = BerkasTiruan(Directory('${tmp.path}/Documents/BeresIn'));
    sekarang = senin;
  });

  Future<void> ketuk(WidgetTester tester, String kunci) async {
    final f = find.byKey(ValueKey(kunci));
    if (f.evaluate().isEmpty) {
      await tester.scrollUntilVisible(
        f,
        200,
        scrollable: find.byType(Scrollable).last,
      );
    }
    // Dua kali: ListView malas belum tahu panjang isinya pada gulir pertama.
    for (var i = 0; i < 2; i++) {
      await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
      await tester.pump();
    }
    await tester.tap(f);
    await tunggu(tester);
  }

  /// Kriptografi (Ed25519, PBKDF2, AES) butuh waktu nyata, bukan waktu
  /// tiruan tes. Hanya menunggu; tidak ada operasi database di dalamnya.
  Future<void> tungguNyata(WidgetTester tester, [int detik = 1]) async {
    await tester.runAsync(() => Future<void>.delayed(Duration(seconds: detik)));
    await tunggu(tester);
  }

  /// Tunggu verifikasi selesai: tombol aktif lagi atau terkunci.
  Future<void> tungguProses(WidgetTester tester, String tombol) async {
    for (var i = 0; i < 50; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump();
      final f = find.byKey(ValueKey(tombol));
      if (f.evaluate().isEmpty) break;
      final w = tester.widget<FilledButton>(f);
      if (w.onPressed != null ||
          find.textContaining('Terlalu banyak').evaluate().isNotEmpty) {
        break;
      }
    }
    await tunggu(tester);
  }

  Future<void> siapkan(WidgetTester tester, {bool setup = true}) async {
    layarHp(tester);
    db = AppDatabase(NativeDatabase.memory());
    if (!setup) return;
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
  }

  Future<void> pasang(WidgetTester tester, {bool lisensiAsli = false}) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          if (!lisensiAsli) lisensiAktifTes,
          idPerangkatProvider.overrideWith((ref) async => idHp),
          pinHasherProvider.overrideWithValue(PinHasher(iterasi: 10)),
          clockProvider.overrideWithValue(Clock(() => sekarang)),
          layananNotifikasiProvider.overrideWithValue(NotifikasiNonaktif()),
          layananBerkasProvider.overrideWithValue(dokumen),
          folderDataProvider.overrideWithValue(() async => tmp),
        ],
        child: const BeresinApp(),
      ),
    );
    await tunggu(tester);
  }

  Future<void> tutup(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final t = db.close();
    await tester.pump(const Duration(seconds: 1));
    await t;
  }

  testWidgets('aktivasi: ID Perangkat, 5× gagal terkunci 1 menit, tempel '
      'dari email → aktif → Buat PIN (US-101, US-102, LT-01/05/10)', (
    tester,
  ) async {
    await siapkan(tester, setup: false);
    await pasang(tester, lisensiAsli: true);

    // US-101 KP1–KP2: layar aktivasi dengan ID Perangkat.
    expect(find.text('Aktivasi BeresIn Laundry'), findsOneWidget);
    expect(find.text(idHp), findsOneWidget);
    // P-28: tujuan email bawaan beresinadmin@gmail.com.
    expect(find.text('Ke: beresinadmin@gmail.com'), findsOneWidget);

    // LT-03 di layar: kode rusak → pesan, 5× → terkunci (LT-10).
    await tester.enterText(
      find.byKey(const ValueKey('aktivasi.no_lisensi')),
      noLisensi,
    );
    final rusak = kodeHp.replaceRange(50, 51, kodeHp[50] == 'A' ? 'B' : 'A');
    await tester.enterText(find.byKey(const ValueKey('aktivasi.kode')), rusak);
    for (var i = 0; i < 5; i++) {
      await ketuk(tester, 'aktivasi.kirim');
      await tungguProses(tester, 'aktivasi.kirim');
    }
    expect(find.byKey(const ValueKey('aktivasi.terkunci')), findsOneWidget);
    final tombol = tester.widget<FilledButton>(
      find.byKey(const ValueKey('aktivasi.kirim')),
    );
    expect(tombol.onPressed, isNull);

    // Setelah 1 menit boleh mencoba lagi; tempel blok email (LT-05).
    sekarang = senin.add(const Duration(minutes: 1, seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byKey(const ValueKey('aktivasi.terkunci')), findsNothing);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async => call.method == 'Clipboard.getData'
          ? {
              'text':
                  'Halo Kak,\n${BlokAktivasi.susun(noLisensi: noLisensi, idPerangkat: idHp, kode: kodeHp)}\nSalam',
            }
          : null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await ketuk(tester, 'aktivasi.tempel');
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('aktivasi.kode')))
          .controller!
          .text,
      KodeAktivasi.tampil(kodeHp),
    );
    await ketuk(tester, 'aktivasi.kirim');
    await tungguNyata(tester);

    // LT-01: aktif → lanjut Buat PIN; HP baru bisa pulihkan (US-1203 KP2).
    expect(find.text('Buat PIN 6 digit'), findsOneWidget);
    expect(find.byKey(const ValueKey('pin.pulihkan')), findsOneWidget);
    final l = await db.select(db.lisensi).getSingle();
    expect(l.noLisensi, noLisensi);
    expect(l.idPerangkat, idHp);
    await tutup(tester);
  });

  testWidgets('LT-11 Lupa PIN dengan kode benar → PIN baru, data utuh', (
    tester,
  ) async {
    await siapkan(tester);
    await LisensiRepository(
      db,
      sumberVerifikator: () => KunciLisensi.verifikator(produksi: false),
      sumberIdPerangkat: () async => idHp,
    ).aktifkan(noLisensi, kodeHp);
    await pasang(tester, lisensiAsli: true);
    expect(find.text('Masukkan PIN'), findsOneWidget);

    await ketuk(tester, 'pin.lupa');
    await tester.enterText(
      find.byKey(const ValueKey('lupa_pin.no_lisensi')),
      noLisensi,
    );
    await tester.enterText(
      find.byKey(const ValueKey('lupa_pin.kode')),
      KodeAktivasi.tampil(kodeHp).toLowerCase(),
    );
    await ketuk(tester, 'lupa_pin.kirim');
    await tungguNyata(tester);

    expect(find.text('Buat PIN 6 digit'), findsOneWidget);
    // Data lama: wizard tidak diulang, tanpa tombol pulihkan.
    expect(find.byKey(const ValueKey('pin.pulihkan')), findsNothing);
    await ketikPin(tester, '246810');
    await ketikPin(tester, '246810');
    expect(find.byKey(const ValueKey('nav.beranda')), findsOneWidget);
    expect(find.text('Laundry Bu Rina'), findsWidgets);
    await tutup(tester);
  });

  testWidgets('pengeluaran → dashboard Beranda & Laporan laba '
      '(US-901, US-1001, US-1003)', (tester) async {
    await siapkan(tester);
    await pasang(tester);
    await ketikPin(tester, '135790');

    await ketuk(tester, 'nav.lainnya');
    await ketuk(tester, 'lainnya.pengeluaran');
    await ketuk(tester, 'pengeluaran.tambah');
    await ketuk(tester, 'pengeluaran.simpan');
    expect(find.byKey(const ValueKey('pengeluaran.galat')), findsOneWidget);
    await ketuk(tester, 'pengeluaran.kategori');
    await tester.tap(find.text('Deterjen').last);
    await tunggu(tester);
    await tester.enterText(
      find.byKey(const ValueKey('pengeluaran.nominal')),
      '25000',
    );
    await ketuk(tester, 'pengeluaran.simpan');
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('pengeluaran.total'))).data,
      'Rp 25.000',
    );

    await tester.tap(find.byType(BackButton));
    await tunggu(tester);
    await ketuk(tester, 'nav.beranda');
    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('beranda.nilai_pengeluaran')))
          .data,
      'Rp 25.000',
    );
    await ketuk(tester, 'beranda.kartu_omzet');
    expect(find.text('Laporan'), findsWidgets);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('laporan.laba')),
      200,
      scrollable: find
          .descendant(
            of: find.byType(LaporanPage),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('laporan.laba'))).data,
      '-Rp 25.000',
    );
    await tutup(tester);
  });

  testWidgets('backup sekarang (PIN) → Documents; pulihkan dari file '
      '(US-1201, US-1203)', (tester) async {
    await withClock(Clock(() => sekarang), () async {
      await siapkan(tester);
      await pasang(tester);
      await ketikPin(tester, '135790');
      // Backup otomatis harian berjalan setelah PIN benar (US-1201 KP1).
      await tungguNyata(tester, 3);
      sekarang = senin.add(const Duration(minutes: 1));

      await ketuk(tester, 'nav.lainnya');
      await ketuk(tester, 'lainnya.backup');
      await ketuk(tester, 'backup.buat');
      await tester.enterText(
        find.byKey(const ValueKey('pin_backup.isian')),
        '000000',
      );
      await ketuk(tester, 'pin_backup.ok');
      expect(find.text('PIN salah'), findsOneWidget);

      await ketuk(tester, 'backup.buat');
      await tester.enterText(
        find.byKey(const ValueKey('pin_backup.isian')),
        '135790',
      );
      await ketuk(tester, 'pin_backup.ok');
      await tungguNyata(tester, 3);
      expect(find.text('Backup dibuat di Documents/BeresIn'), findsOneWidget);
      final log = await db.select(db.logBackup).get();
      expect(log, hasLength(2));
      for (final l in log) {
        expect(find.byKey(ValueKey('backup.item_${l.id}')), findsOneWidget);
      }
      final simpanan = await dokumen.daftarDokumen();
      expect(simpanan.map((d) => d.nama).toSet(), {
        'BeresIn-20270104-090000.beresin',
        'BeresIn-20270104-090100.beresin',
      });

      // Pulihkan: pilih file → PIN → info → konfirmasi.
      dokumen.dipilih = File(
        simpanan.firstWhere((d) => d.nama.endsWith('090100.beresin')).id,
      );
      // Tunggu pesan "Backup dibuat" hilang agar tidak menutupi tombol.
      await tester.pump(const Duration(seconds: 5));
      await tunggu(tester);
      await ketuk(tester, 'backup.pulihkan');
      await ketuk(tester, 'pulihkan.pilih');
      await tester.enterText(
        find.byKey(const ValueKey('pin_pulihkan.isian')),
        '135790',
      );
      await ketuk(tester, 'pin_pulihkan.ok');
      await tungguNyata(tester, 2);
      expect(find.textContaining('Laundry Bu Rina'), findsWidgets);
      await ketuk(tester, 'pulihkan.konfirmasi');
      await ketuk(tester, 'pulihkan.ya');
      await tungguNyata(tester, 2);
      expect(find.byKey(const ValueKey('pulihkan.selesai')), findsOneWidget);
      expect(BackupRepository.fileSiapPulih(tmp).existsSync(), isTrue);
      await tutup(tester);
    });
  });
}
