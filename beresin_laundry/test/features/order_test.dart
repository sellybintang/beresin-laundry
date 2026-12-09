import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'alur_awal_test.dart'
    show isiPin, ketikPin, layarHp, lisensiAktifTes, tunggu;

/// USERFLOW F02 (order baru), F08 (ubah & batal), F15 (master layanan).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;

  Future<void> masuk(WidgetTester tester) async {
    layarHp(tester);
    db = AppDatabase(NativeDatabase.memory());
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
    await ketikPin(tester, '135790');
  }

  Future<void> bongkar(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final tutup = db.close();
    await tester.pump(const Duration(seconds: 1));
    await tutup;
  }

  Future<void> ketuk(WidgetTester tester, String kunci) async {
    final f = find.byKey(ValueKey(kunci));
    if (kunci.startsWith('order_baru.layanan_')) {
      // Daftar layanan ada di bottom sheet yang bisa diseret.
      await tester.dragUntilVisible(
        f,
        find.byType(DraggableScrollableSheet),
        const Offset(0, -150),
      );
      await tunggu(tester);
    } else {
      if (f.evaluate().isEmpty) {
        // Baris daftar panjang yang belum dibangun.
        await tester.scrollUntilVisible(
          f,
          200,
          scrollable: find.byType(Scrollable).first,
        );
      }
      // Taruh di tengah layar agar tidak tertutup FAB/navigasi bawah.
      await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
      await tester.pump();
    }
    await tester.tap(f);
    await tunggu(tester);
  }

  testWidgets('order baru: pelanggan baru, Express, 2 layanan, diskon', (
    tester,
  ) async {
    await masuk(tester);
    await ketuk(tester, 'order_baru.fab');
    expect(find.textContaining('Order baru 1/5'), findsOneWidget);

    // US-402: pelanggan baru dari layar order.
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.cari_pelanggan')),
      'Rina',
    );
    await tunggu(tester);
    await ketuk(tester, 'order_baru.pelanggan_baru');
    expect(
      tester
          .widget<EditableText>(
            find.descendant(
              of: find.byKey(const ValueKey('pelanggan.nama')),
              matching: find.byType(EditableText),
            ),
          )
          .controller
          .text,
      'Rina',
    );
    await tester.enterText(
      find.byKey(const ValueKey('pelanggan.no_hp')),
      '0812 3456 7890',
    );
    await ketuk(tester, 'pelanggan.simpan');
    expect(find.textContaining('Order baru 2/5'), findsOneWidget);

    // UF-01: Reguler terpilih bawaan; pilih Express.
    final reguler = tester.widget<ChoiceChip>(
      find.byKey(const ValueKey('order_baru.kelas_${DataBawaan.reguler}')),
    );
    expect(reguler.selected, isTrue);
    await ketuk(tester, 'order_baru.kelas_${DataBawaan.express}');

    // Cuci Setrika 5 kg
    await ketuk(tester, 'order_baru.tambah_layanan');
    await ketuk(tester, 'order_baru.layanan_layanan-cs');
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.jumlah')),
      '5,35',
    );
    await ketuk(tester, 'order_baru.jumlah_ok');
    expect(
      find.text('Berat maksimal 1 angka di belakang koma'),
      findsOneWidget,
    );
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.jumlah')),
      '5',
    );
    await ketuk(tester, 'order_baru.jumlah_ok');

    // Sepatu 1 pasang
    await ketuk(tester, 'order_baru.tambah_layanan');
    await ketuk(tester, 'order_baru.layanan_layanan-sepatu');
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.jumlah')),
      '1',
    );
    await ketuk(tester, 'order_baru.jumlah_ok');
    expect(find.text('Total Rp 97.500'), findsOneWidget);
    await ketuk(tester, 'order_baru.lanjut');

    // US-502 kondisi
    expect(find.textContaining('Order baru 3/5'), findsOneWidget);
    await ketuk(tester, 'order_baru.kondisi_Noda');
    await ketuk(tester, 'order_baru.lanjut_kondisi');

    // SCR-08 pratinjau + diskon 10% sesudah biaya kelas (P-17)
    expect(find.textContaining('Order baru 4/5'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('order_baru.total'))).data,
      'Rp 97.500',
    );
    await ketuk(tester, 'order_baru.diskon');
    await tester.tap(find.text('%'));
    await tunggu(tester);
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.diskon_nilai')),
      '10',
    );
    await ketuk(tester, 'order_baru.diskon_ok');
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('order_baru.total'))).data,
      'Rp 87.750',
    );
    // SCR-09 (US-801): langkah pembayaran, Lunas Tunai Pas (UF-02).
    await ketuk(tester, 'order_baru.lanjut_bayar');
    expect(find.textContaining('Order baru 5/5'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('bayar.total'))).data,
      'Rp 87.750',
    );
    expect(
      tester
          .widget<FilledButton>(find.byKey(const ValueKey('order_baru.simpan')))
          .onPressed,
      isNull,
    );
    await ketuk(tester, 'bayar.lunas_pas');
    await tester.enterText(
      find.byKey(const ValueKey('bayar.diterima')),
      '100000',
    );
    await tunggu(tester);
    expect(find.text('Kembalian Rp 12.250'), findsOneWidget);
    await ketuk(tester, 'order_baru.simpan');
    expect(find.textContaining('tersimpan'), findsOneWidget);
    expect(find.textContaining('kembalian Rp 12.250'), findsOneWidget);

    final o = await db.select(db.pesanan).getSingle();
    expect(o.totalRp, 87750);
    expect(o.kelasNamaSnapshot, 'Express');
    expect(o.kondisi, '["Noda"]');
    final p = await db.select(db.pelanggan).getSingle();
    expect(p.noHp, '081234567890');
    expect(o.pelangganId, p.id);
    final b = await db.select(db.pembayaran).getSingle();
    expect(b.jenis, 'lunas');
    expect(b.nominalRp, 87750);
    expect(b.kembalianRp, 12250);

    await bongkar(tester);
  });

  testWidgets('ubah order dengan alasan, lalu batalkan', (tester) async {
    await masuk(tester);
    // Order walk-in (P-10): nama saja.
    await ketuk(tester, 'order_baru.fab');
    await ketuk(tester, 'order_baru.nama_saja');
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.nama_walkin')),
      'Pak Dedi',
    );
    await ketuk(tester, 'order_baru.nama_walkin_ok');
    await ketuk(tester, 'order_baru.tambah_layanan');
    await ketuk(tester, 'order_baru.layanan_layanan-ckl');
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.jumlah')),
      '2',
    );
    await ketuk(tester, 'order_baru.jumlah_ok');
    // min. 3 kg → Rp 18.000
    expect(find.text('Total Rp 18.000'), findsOneWidget);
    await ketuk(tester, 'order_baru.lanjut');
    await ketuk(tester, 'order_baru.lewati');
    await ketuk(tester, 'order_baru.lanjut_bayar');
    await ketuk(tester, 'bayar.waktu_saatAmbil');
    await ketuk(tester, 'order_baru.simpan');
    await tester.pump(const Duration(seconds: 6));
    await tunggu(tester);

    final o = await db.select(db.pesanan).getSingle();
    expect(o.pelangganId, isNull);
    expect(o.namaPelangganSnapshot, 'Pak Dedi');

    // Tab Order → detail
    await ketuk(tester, 'nav.order');
    await ketuk(tester, 'order.item_${o.id}');
    expect(find.text(o.noNota), findsOneWidget);

    // US-505 ubah berat 2 → 4 kg
    await ketuk(tester, 'detail_order.menu');
    await ketuk(tester, 'detail_order.ubah');
    expect(find.textContaining('Ubah order 1/3'), findsOneWidget);
    await ketuk(tester, 'order_baru.baris_0');
    await tester.enterText(
      find.byKey(const ValueKey('order_baru.jumlah')),
      '4',
    );
    await ketuk(tester, 'order_baru.jumlah_ok');
    await ketuk(tester, 'order_baru.lanjut');
    await ketuk(tester, 'order_baru.lanjut_kondisi');
    await ketuk(tester, 'order_baru.simpan');
    await ketuk(tester, 'order_ubah.konfirmasi');
    expect(find.text('Alasan wajib diisi'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('order_ubah.alasan')),
      'Salah timbang',
    );
    await ketuk(tester, 'order_ubah.konfirmasi');
    expect(
      tester
          .widget<Text>(find.byKey(const ValueKey('detail_order.total')))
          .data,
      'Rp 24.000',
    );
    await tester.scrollUntilVisible(
      find.textContaining('Salah timbang'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('Salah timbang'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await tunggu(tester);

    // US-506 batal
    await ketuk(tester, 'detail_order.menu');
    await ketuk(tester, 'detail_order.batalkan');
    await tester.enterText(
      find.byKey(const ValueKey('batal_order.alasan')),
      'Pelanggan batal',
    );
    await ketuk(tester, 'batal_order.konfirmasi');
    expect(find.text('Dibatalkan'), findsOneWidget);
    await ketuk(tester, 'detail_order.menu');
    expect(find.byKey(const ValueKey('detail_order.ubah')), findsNothing);
    expect(find.byKey(const ValueKey('detail_order.nota')), findsOneWidget);

    await bongkar(tester);
  });

  testWidgets('master layanan: ubah biaya Express per layanan (P-16)', (
    tester,
  ) async {
    await masuk(tester);
    await ketuk(tester, 'nav.lainnya');
    await ketuk(tester, 'lainnya.master');
    await ketuk(tester, 'master.layanan');
    await ketuk(tester, 'layanan.item_layanan-sepatu');
    // Express bawaan +50% → ganti nominal Rp 10.000/pasang.
    const kunci = 'layanan.biaya_${DataBawaan.express}';
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('$kunci.jenis')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await Scrollable.ensureVisible(
      tester.element(find.byKey(const ValueKey('$kunci.jenis'))),
      alignment: 0.5,
    );
    await tester.pump();
    await tester.tap(
      find.descendant(
        of: find.byKey(const ValueKey('$kunci.jenis')),
        matching: find.text('Rp per pasang'),
      ),
    );
    await tunggu(tester);
    await tester.enterText(
      find.byKey(const ValueKey('$kunci.nilai')),
      '10.000',
    );
    await tunggu(tester);
    expect(
      find.text('Rp 30.000 + Rp 10.000 = Rp 40.000/pasang'),
      findsOneWidget,
    );
    await ketuk(tester, 'layanan.simpan');

    final b = await db.select(db.layananBiayaKelas).getSingle();
    expect(b.layananId, 'layanan-sepatu');
    expect(b.kelasId, DataBawaan.express);
    expect(b.jenis, 'nominal');
    expect(b.nilai, 10000);

    await bongkar(tester);
  });
}
