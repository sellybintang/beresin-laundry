import 'package:beresin_laundry/app/app.dart';
import 'package:beresin_laundry/app/providers.dart';
import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/nota_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/bayar/aturan_bayar.dart';
import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:beresin_laundry/platform/notifikasi_hp.dart';
import 'package:beresin_laundry/platform/printer_bluetooth.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'alur_awal_test.dart'
    show isiPin, ketikPin, layarHp, lisensiAktifTes, tunggu;

/// Sprint 5 di layar: printer (US-1101), Simpan & Cetak + label (F02,
/// US-1102/1103), pengambilan & pelunasan (US-803, US-1104), cucian belum
/// diambil & tindak lanjut (US-704), cetak ulang (US-1105).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  // Senin 11 Jan 2027 10.00 (buka 08.00–20.00).
  final senin = DateTime(2027, 1, 11, 10);

  late AppDatabase db;
  late PrinterTiruan printer;
  late PesananRepository pesanan;
  late MasterRepository master;
  late NotaRepository nota;

  Future<void> ketuk(WidgetTester tester, String kunci) async {
    final f = find.byKey(ValueKey(kunci));
    if (f.evaluate().isNotEmpty) {
      await Scrollable.ensureVisible(tester.element(f), alignment: 0.3);
      await tester.pump();
    }
    await tester.tap(f);
    await tunggu(tester);
  }

  Future<PesananRow> order(
    String layanan,
    int jumlah, {
    PilihanBayar bayar = const PilihanBayar.saatAmbil(),
  }) async {
    final kelas = await (db.select(
      db.kelasKecepatan,
    )..where((k) => k.id.equals(DataBawaan.reguler))).getSingle();
    final l = (await master.ambilSemuaLayanan()).firstWhere(
      (x) => x.layanan.id == layanan,
    );
    return pesanan.buat(
      DraftOrder(
        namaPelanggan: 'Bu Rina',
        noHp: '081234567890',
        kelas: KelasOrder.dariRow(kelas),
        item: [DraftItem.dariLayanan(l, kelas, jumlah)],
      ),
      bayar: bayar,
    );
  }

  Future<void> siapkan(WidgetTester tester, {bool simpanPrinter = true}) async {
    layarHp(tester);
    db = AppDatabase(NativeDatabase.memory());
    printer = PrinterTiruan();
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
    nota = NotaRepository(db, printer);
    await master.tambahMesin(
      nama: 'Mesin A',
      kapasitasG: 8000,
      durasiMenit: 50,
    );
    if (simpanPrinter) {
      await nota.simpanPrinter(
        nama: 'RPP02N',
        alamat: '00:11:22:33:44:55',
        lebarMm: 58,
      );
    }
  }

  Future<void> buka(WidgetTester tester, DateTime sekarang) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          lisensiAktifTes,
          pinHasherProvider.overrideWithValue(PinHasher(iterasi: 10)),
          clockProvider.overrideWithValue(Clock.fixed(sekarang)),
          layananNotifikasiProvider.overrideWithValue(NotifikasiNonaktif()),
          layananPrinterProvider.overrideWithValue(printer),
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

  Future<PesananRow> muat(String id) =>
      (db.select(db.pesanan)..where((o) => o.id.equals(id))).getSingle();

  int jumlahTeks(int i, String s) =>
      RegExp(s).allMatches(String.fromCharCodes(printer.tercetak[i])).length;

  testWidgets('printer: pilih, tes cetak, simpan (US-1101)', (tester) async {
    await withClock(Clock.fixed(senin), () async {
      await siapkan(tester, simpanPrinter: false);
      await buka(tester, senin);
      await ketuk(tester, 'nav.lainnya');
      await ketuk(tester, 'lainnya.printer');
      await ketuk(tester, 'printer.item_00:11:22:33:44:55');
      await ketuk(tester, 'printer.tes');
      expect(printer.tercetak, hasLength(1));
      expect(jumlahTeks(0, 'TES CETAK'), 1);
      await ketuk(tester, 'printer.simpan');
      final p = await db.select(db.printer).getSingle();
      expect(p.nama, 'RPP02N');
      expect(p.lebarMm, 58);
      expect(find.textContaining('Tersimpan: RPP02N'), findsOneWidget);
      await tutup(tester);
    });
  });

  testWidgets('order baru: DP + Simpan & Cetak nota & 2 label (F02)', (
    tester,
  ) async {
    await withClock(Clock.fixed(senin), () async {
      await siapkan(tester);
      await buka(tester, senin);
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
        '5',
      );
      await ketuk(tester, 'order_baru.jumlah_ok');
      await ketuk(tester, 'order_baru.lanjut');
      await ketuk(tester, 'order_baru.lewati');
      await ketuk(tester, 'order_baru.lanjut_bayar');
      // Rp 30.000; DP Rp 10.000 tunai.
      await ketuk(tester, 'bayar.waktu_dp');
      await tester.enterText(
        find.byKey(const ValueKey('bayar.nominal')),
        '30000',
      );
      await tunggu(tester);
      expect(find.byKey(const ValueKey('bayar.galat')), findsOneWidget);
      await tester.enterText(
        find.byKey(const ValueKey('bayar.nominal')),
        '10000',
      );
      await tunggu(tester);
      expect(find.text('Simpan & Cetak'), findsOneWidget);
      await ketuk(tester, 'order_baru.simpan');
      // Nota terima langsung tercetak, lalu tanya jumlah kantong.
      expect(printer.tercetak, hasLength(1));
      expect(jumlahTeks(0, 'NOTA TERIMA'), 1);
      expect(jumlahTeks(0, 'BELUM LUNAS'), 1);
      await tester.enterText(find.byKey(const ValueKey('label.jumlah')), '2');
      await ketuk(tester, 'label.cetak');
      expect(printer.tercetak, hasLength(2));
      expect(jumlahTeks(1, 'Kantong'), 2);
      expect(find.textContaining('tersimpan'), findsOneWidget);

      final b = await db.select(db.pembayaran).getSingle();
      expect(b.jenis, JenisBayar.dp);
      expect(b.nominalRp, 10000);

      // Daftar order: status bayar DP (US-701 KP1).
      await tester.pump(const Duration(seconds: 6));
      await ketuk(tester, 'nav.order');
      expect(find.textContaining('· DP'), findsOneWidget);
      await tutup(tester);
    });
  });

  testWidgets('ambil: pelunasan QRIS, diwakilkan, nota pengambilan otomatis '
      '(US-803, US-1104)', (tester) async {
    await withClock(Clock.fixed(senin), () async {
      await siapkan(tester);
      // Setrika Saja 5 kg = Rp 25.000, tanpa mesin → Diproses.
      final o = await order(
        'layanan-ss',
        5000,
        bayar: const PilihanBayar.dp(
          InputBayar(metode: MetodeBayar.tunai, nominalRp: 5000),
        ),
      );
      await pesanan.tandaiSiapDiambil(o.id);
      await buka(tester, senin);
      await ketuk(tester, 'nav.order');
      await ketuk(tester, 'order.item_${o.id}');
      expect(find.text('Ambil & lunasi Rp 20.000'), findsOneWidget);
      await ketuk(tester, 'detail_order.ambil');
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('ambil.sisa'))).data,
        'Rp 20.000',
      );
      await ketuk(tester, 'ambil.metode_qris');
      await ketuk(tester, 'ambil.pengambil_lain');
      await tester.enterText(
        find.byKey(const ValueKey('ambil.nama')),
        'Pak Budi',
      );
      await tunggu(tester);
      await ketuk(tester, 'ambil.simpan');
      final a = await muat(o.id);
      expect(a.status, StatusPesanan.selesai);
      expect(a.namaPengambil, 'Pak Budi');
      expect(printer.tercetak, hasLength(1));
      expect(jumlahTeks(0, 'NOTA PENGAMBILAN'), 1);
      expect(jumlahTeks(0, 'Pak Budi'), 1);
      expect(jumlahTeks(0, 'Dibayar QRIS'), 1);
      expect(
        find.byKey(const ValueKey('detail_order.diambil')),
        findsOneWidget,
      );
      await tutup(tester);
    });
  });

  testWidgets('belum diambil H+7: kartu Beranda, catat tindak lanjut '
      '(US-704)', (tester) async {
    late PesananRow o;
    await withClock(Clock.fixed(senin), () async {
      await siapkan(tester);
      o = await order('layanan-ss', 5000);
      await pesanan.tandaiSiapDiambil(o.id);
    });
    final nanti = DateTime.fromMillisecondsSinceEpoch(o.estimasiNotaPada)
        .add(const Duration(days: 8));
    await withClock(Clock.fixed(nanti), () async {
      await buka(tester, nanti);
      expect(find.text('1 cucian belum diambil'), findsOneWidget);
      await ketuk(tester, 'beranda.belum_diambil');
      expect(find.textContaining('Belum Diambil (≥ H+7)'), findsOneWidget);
      expect(find.textContaining('Lewat 8 hari'), findsOneWidget);
      expect(find.textContaining('Sisa tagihan Rp 25.000'), findsOneWidget);
      await ketuk(tester, 'belum_diambil.catat_${o.id}');
      await tester.enterText(
        find.byKey(const ValueKey('tindak_lanjut.catatan')),
        'Sudah ditelepon',
      );
      await ketuk(tester, 'tindak_lanjut.simpan');
      final tl = await db.select(db.tindakLanjut).getSingle();
      expect(tl.catatan, 'Sudah ditelepon');
      expect(find.textContaining('Sudah ditelepon'), findsOneWidget);
      await tutup(tester);
    });
  });

  testWidgets('nota: pratinjau, cetak ulang tercatat; batal order dengan '
      'pengembalian (US-1105, P-23)', (tester) async {
    await withClock(Clock.fixed(senin), () async {
      await siapkan(tester);
      final o = await order(
        'layanan-cs',
        5000,
        bayar: PilihanBayar.lunasTunaiPas(35000),
      );
      await buka(tester, senin);
      await ketuk(tester, 'nav.order');
      await ketuk(tester, 'order.item_${o.id}');
      await ketuk(tester, 'detail_order.menu');
      await ketuk(tester, 'detail_order.nota');
      expect(find.text('NOTA TERIMA'), findsOneWidget);
      expect(find.textContaining('*** CETAK ULANG ***'), findsOneWidget);
      await ketuk(tester, 'nota.cetak');
      expect(printer.tercetak, hasLength(1));
      expect(jumlahTeks(0, 'CETAK ULANG'), 1);
      final r = await (db.select(
        db.riwayatPesanan,
      )..where((x) => x.jenis.equals('cetak'))).getSingle();
      expect(r.sesudah, 'Nota terima dicetak ulang');

      GoRouter.of(tester.element(find.byKey(const ValueKey('nota.cetak'))))
          .pop();
      await tunggu(tester);
      await ketuk(tester, 'detail_order.menu');
      await ketuk(tester, 'detail_order.batalkan');
      await tester.enterText(
        find.byKey(const ValueKey('batal_order.alasan')),
        'Pelanggan batal',
      );
      // Terisi Rp 35.000; dikembalikan Rp 30.000 (dipotong biaya).
      await tester.enterText(
        find.byKey(const ValueKey('batal_order.kembali')),
        '30000',
      );
      await ketuk(tester, 'batal_order.konfirmasi');
      expect((await muat(o.id)).status, StatusPesanan.dibatalkan);
      final k = await (db.select(
        db.pembayaran,
      )..where((x) => x.jenis.equals(JenisBayar.pengembalian))).getSingle();
      expect(k.nominalRp, 30000);
      await tutup(tester);
    });
  });
}
