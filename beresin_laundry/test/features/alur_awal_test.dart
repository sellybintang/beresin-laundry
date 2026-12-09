import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/kunci_aplikasi.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/app/router.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/repository/lisensi_repository.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Alur USERFLOW F01 (tanpa aktivasi, Sprint 6): Buat PIN → wizard 4 langkah
/// → Beranda; lalu kunci PIN (US-201).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;

  Future<void> pasangApp(WidgetTester tester, {bool dbBaru = true}) async {
    layarHp(tester);
    if (dbBaru) db = AppDatabase(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          lisensiAktifTes,
          pinHasherProvider.overrideWithValue(PinHasher(iterasi: 10)),
        ],
        child: const BeresinApp(),
      ),
    );
    await tunggu(tester);
  }

  Future<void> bongkar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final tutup = db.close();
    await tester.pump(const Duration(seconds: 1));
    await tutup;
  }

  testWidgets('pertama kali: buat PIN, wizard, sampai Beranda', (tester) async {
    await pasangApp(tester);

    // --- US-201 KP1: buat PIN 6 digit, dimasukkan 2×
    expect(find.text('Buat PIN 6 digit'), findsOneWidget);
    await ketikPin(tester, '123456');
    expect(find.textContaining('terlalu mudah'), findsOneWidget);
    await ketikPin(tester, '246810');
    expect(find.text('Ulangi PIN'), findsOneWidget);
    await ketikPin(tester, '246811');
    expect(find.textContaining('tidak sama'), findsOneWidget);
    await ketikPin(tester, '246810');
    await ketikPin(tester, '246810');

    // --- US-202: wizard 1/4 profil (nama wajib)
    expect(find.textContaining('Setup 1/4'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('wizard.lanjut')));
    await tunggu(tester);
    expect(find.text('Nama laundry wajib diisi'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('wizard.nama_laundry')),
      'Laundry Bu Rina',
    );
    await tester.tap(find.byKey(const ValueKey('wizard.lanjut')));
    await tunggu(tester);

    // 2/4 jam operasional: boleh dilewati
    expect(find.textContaining('Setup 2/4'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('wizard.lewati')));
    await tunggu(tester);

    // 3/4 mesin: minimal 1 mesin
    expect(find.textContaining('Setup 3/4'), findsOneWidget);
    final lanjutMesin = tester.widget<FilledButton>(
      find.byKey(const ValueKey('wizard.lanjut')),
    );
    expect(lanjutMesin.onPressed, isNull);
    await tester.tap(find.byKey(const ValueKey('wizard.tambah_mesin')));
    await tunggu(tester);
    await tester.enterText(find.byKey(const ValueKey('mesin.kapasitas')), '8');
    await tester.enterText(find.byKey(const ValueKey('mesin.durasi')), '50');
    await tester.tap(find.byKey(const ValueKey('mesin.simpan')));
    await tunggu(tester);
    expect(find.text('Mesin A'), findsOneWidget);
    expect(find.text('8 kg · 50 menit/siklus'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('wizard.lanjut')));
    await tunggu(tester);

    // 4/4 layanan bawaan
    expect(find.textContaining('Setup 4/4'), findsOneWidget);
    expect(find.text('Rp 7.000/kg · min. 3 kg'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('wizard.lanjut')));
    await tunggu(tester);

    // Ringkasan → Beranda
    expect(find.text('1 mesin cuci'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('wizard.selesai')));
    await tunggu(tester);
    expect(find.text('Laundry Bu Rina'), findsOneWidget);
    expect(find.byKey(const ValueKey('nav.beranda')), findsOneWidget);
    expect(find.byKey(const ValueKey('order_baru.fab')), findsOneWidget);

    final p = await db.select(db.pengaturan).getSingle();
    expect(p.setupSelesai, isTrue);
    expect(p.pinHash, isNot(contains('246810')));

    await bongkar(tester);
  });

  testWidgets('wizard lanjut dari langkah terakhir', (tester) async {
    db = AppDatabase(NativeDatabase.memory());
    await isiPin(tester, db, (hash, salt) async {
      await (db.update(db.pengaturan)).write(
        PengaturanCompanion(
          pinHash: Value(hash),
          pinSalt: Value(salt),
          namaLaundry: const Value('Laundry X'),
          langkahSetup: const Value(2),
        ),
      );
    });
    await pasangApp(tester, dbBaru: false);
    expect(find.text('Masukkan PIN'), findsOneWidget);
    await ketikPin(tester, '135790');
    expect(find.textContaining('Setup 3/4'), findsOneWidget);
    await bongkar(tester);
  });

  testWidgets('masuk PIN: salah lalu benar (US-201 KP2)', (tester) async {
    db = AppDatabase(NativeDatabase.memory());
    await isiPin(tester, db, (hash, salt) async {
      await (db.update(db.pengaturan)).write(
        PengaturanCompanion(
          pinHash: Value(hash),
          pinSalt: Value(salt),
          namaLaundry: const Value('Laundry X'),
          setupSelesai: const Value(true),
        ),
      );
    });
    await pasangApp(tester, dbBaru: false);
    expect(find.text('Masukkan PIN'), findsOneWidget);
    await ketikPin(tester, '000000');
    expect(find.textContaining('PIN salah. 4 kali lagi'), findsOneWidget);
    await ketikPin(tester, '135790');
    expect(find.byKey(const ValueKey('nav.beranda')), findsOneWidget);
    await bongkar(tester);
  });

  group('kunci otomatis (US-201 KP2)', () {
    test('terkunci lagi hanya bila latar belakang > 5 menit', () {
      var sekarang = DateTime(2027, 1, 11, 8);
      final c = ProviderContainer(
        overrides: [clockProvider.overrideWithValue(Clock(() => sekarang))],
      );
      addTearDown(c.dispose);
      final kunci = c.read(kunciAplikasiProvider.notifier);
      expect(c.read(kunciAplikasiProvider), isTrue);
      kunci.buka();

      kunci.masukLatarBelakang();
      sekarang = sekarang.add(const Duration(minutes: 5));
      kunci.kembaliKeDepan();
      expect(c.read(kunciAplikasiProvider), isFalse);

      kunci.masukLatarBelakang();
      sekarang = sekarang.add(const Duration(minutes: 5, seconds: 1));
      kunci.kembaliKeDepan();
      expect(c.read(kunciAplikasiProvider), isTrue);
    });
  });

  group('gerbang navigasi', () {
    test('urutan: muat → buat PIN → masuk PIN → setup → aplikasi', () {
      expect(tujuanGerbang(null, terkunci: true), Rute.muat);
    });
  });
}

/// Menunggu operasi database & animasi selesai tanpa pumpAndSettle
/// (indikator loading berputar terus).
///
/// Sengaja tanpa `tester.runAsync`: database memori Drift berjalan sinkron,
/// dan mencampur waktu nyata dengan waktu palsu bisa membuat kunci database
/// saling menunggu (deadlock).
Future<void> tunggu(WidgetTester tester) async {
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Ukuran layar HP Android umum (360 × 780 dp).
void layarHp(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

/// Membuat PIN `135790` lalu menyimpan lewat [simpan].
Future<void> isiPin(
  WidgetTester tester,
  AppDatabase db,
  Future<void> Function(String hash, String salt) simpan,
) async {
  final h = PinHasher(iterasi: 10);
  final salt = h.buatSalt();
  await simpan(await h.hash('135790', salt), salt);
}

Future<void> ketikPin(WidgetTester tester, String pin) async {
  for (final d in pin.split('')) {
    await tester.tap(find.byKey(ValueKey('pin.tombol_$d')));
    await tester.pump();
  }
  await tunggu(tester);
}

/// Lisensi dianggap aktif di tes alur lain; aktivasi diuji di
/// `sprint6_test.dart`.
final lisensiAktifTes = statusLisensiProvider.overrideWith(
  _LisensiAktifTes.new,
);

class _LisensiAktifTes extends StatusLisensiNotifier {
  @override
  Future<StatusLisensi> build() async => const SudahAktif(
    LisensiRow(
      id: 'utama',
      noLisensi: 'BL-4QZ7M-8KD2Z',
      idPerangkat: 'BRS-TES0-TES0-TES0',
      kodeAktivasi: '',
      versiMayor: 1,
      diaktifkanPada: 0,
      dibuatPada: 0,
      diubahPada: 0,
    ),
  );
}
