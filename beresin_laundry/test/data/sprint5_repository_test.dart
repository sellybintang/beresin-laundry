import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/db/data_bawaan.dart';
import 'package:beresin_laundry/data/repository/antrian_repository.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/nota_repository.dart';
import 'package:beresin_laundry/data/repository/pembayaran_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/data/repository/pesanan_repository.dart';
import 'package:beresin_laundry/domain/bayar/aturan_bayar.dart';
import 'package:beresin_laundry/domain/nota/isi_nota.dart';
import 'package:beresin_laundry/domain/order/tidak_diambil.dart';
import 'package:beresin_laundry/platform/printer_bluetooth.dart';
import 'package:clock/clock.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Sprint 5 lewat database: pembayaran (US-801, 802, 805), pengambilan
/// (US-803, 804), cucian belum diambil (US-704), nota & printer
/// (US-1101..1105).
void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  DateTime h(int hariKe, int jam, [int menit = 0]) =>
      DateTime(2027, 1, 11 + hariKe, jam, menit);

  late AppDatabase db;
  late AntrianRepository antrian;
  late MasterRepository master;
  late PengaturanRepository pengaturan;
  late PesananRepository pesanan;
  late PembayaranRepository bayar;
  late PrinterTiruan printer;
  late NotaRepository nota;
  var sekarang = h(0, 8);

  Future<T> pada<T>(DateTime t, Future<T> Function() f) {
    sekarang = t;
    return withClock(Clock(() => sekarang), f);
  }

  Matcher galat(String isi) => throwsA(
    isA<GalatValidasi>().having((e) => e.pesan, 'pesan', contains(isi)),
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    antrian = AntrianRepository(db);
    master = MasterRepository(db, antrian);
    pengaturan = PengaturanRepository(db, antrian);
    pesanan = PesananRepository(db, pengaturan, antrian);
    bayar = PembayaranRepository(db);
    printer = PrinterTiruan();
    nota = NotaRepository(db, printer);
    await pada(h(0, 7), () async {
      await master.tambahMesin(nama: 'A', kapasitasG: 8000, durasiMenit: 50);
      await pengaturan.simpanProfil(
        namaLaundry: 'Laundry Bu Rina',
        noHp: '081234567890',
      );
    });
  });
  tearDown(() => db.close());

  /// Cuci Setrika 5 kg Reguler = Rp 35.000.
  Future<PesananRow> buat(
    DateTime t, {
    PilihanBayar b = const PilihanBayar.saatAmbil(),
    String layanan = 'layanan-cs',
    int gram = 5000,
  }) => pada(t, () async {
    final k = await (db.select(
      db.kelasKecepatan,
    )..where((x) => x.id.equals(DataBawaan.reguler))).getSingle();
    final semua = await master.ambilSemuaLayanan();
    return pesanan.buat(
      DraftOrder(
        namaPelanggan: 'Bu Rina',
        noHp: '08123456789',
        kelas: KelasOrder.dariRow(k),
        item: [
          DraftItem.dariLayanan(
            semua.firstWhere((l) => l.layanan.id == layanan),
            k,
            gram,
          ),
        ],
      ),
      bayar: b,
    );
  });

  Future<PesananRow> muat(String id) =>
      (db.select(db.pesanan)..where((x) => x.id.equals(id))).getSingle();

  Future<List<String>> jenisRiwayat(String id) async => [
    for (final r
        in await (db.select(db.riwayatPesanan)
              ..where((x) => x.pesananId.equals(id))
              ..orderBy([(x) => OrderingTerm(expression: x.terjadiPada)]))
            .get())
      r.jenis,
  ];

  const tunai = MetodeBayar.tunai;

  group('US-801 pembayaran saat order', () {
    test('Lunas tunai dengan kembalian tersimpan bersama order', () async {
      final o = await buat(
        h(0, 8),
        b: const PilihanBayar.lunas(
          InputBayar(metode: tunai, nominalRp: 35000, diterimaRp: 50000),
        ),
      );
      final p = await db.select(db.pembayaran).getSingle();
      expect(p.pesananId, o.id);
      expect(p.jenis, JenisBayar.lunas);
      expect(p.nominalRp, 35000);
      expect(p.diterimaRp, 50000);
      expect(p.kembalianRp, 15000);
      expect(await bayar.dibayarRp(o.id), 35000);
      expect(await jenisRiwayat(o.id), ['dibuat', 'bayar']);
    });

    test(
      'KP3: Lunas kurang dari tagihan ditolak, order tidak tersimpan',
      () async {
        await expectLater(
          buat(
            h(0, 8),
            b: const PilihanBayar.lunas(
              InputBayar(metode: tunai, nominalRp: 30000),
            ),
          ),
          galat('Lunas harus sebesar tagihan'),
        );
        expect(await db.select(db.pesanan).get(), isEmpty);
      },
    );

    test('DP transfer → piutang', () async {
      final o = await buat(
        h(0, 8),
        b: const PilihanBayar.dp(
          InputBayar(metode: MetodeBayar.transfer, nominalRp: 10000),
        ),
      );
      final p = await pada(h(2, 9), () => bayar.pantauPiutang().first);
      expect(p, hasLength(1));
      expect(p.single.pesanan.id, o.id);
      expect(p.single.sisaRp, 25000);
      expect(p.single.umurHari, 2);
    });
  });

  group('US-802 & US-805 pembayaran tambahan & koreksi', () {
    test('tambahan, pelunasan, batal pembayaran', () async {
      final o = await buat(h(0, 8));
      await pada(
        h(0, 9),
        () => bayar.catatTambahan(
          o.id,
          const InputBayar(metode: tunai, nominalRp: 10000),
        ),
      );
      await expectLater(
        bayar.catatTambahan(
          o.id,
          const InputBayar(metode: tunai, nominalRp: 30000),
        ),
        galat('Melebihi sisa'),
      );
      final lunas = await pada(
        h(0, 10),
        () => bayar.catatTambahan(
          o.id,
          const InputBayar(metode: MetodeBayar.qris, nominalRp: 25000),
        ),
      );
      expect(lunas.jenis, JenisBayar.pelunasan);
      expect(await bayar.dibayarRp(o.id), 35000);

      // US-805: dibatalkan, bukan dihapus.
      await expectLater(bayar.batalkan(lunas.id, ''), galat('Alasan'));
      await pada(h(0, 11), () => bayar.batalkan(lunas.id, 'Salah catat QRIS'));
      final semua = await db.select(db.pembayaran).get();
      expect(semua, hasLength(2));
      expect(await bayar.dibayarRp(o.id), 10000);
      final r = await (db.select(
        db.riwayatPesanan,
      )..where((x) => x.jenis.equals('bayar_batal'))).getSingle();
      expect(r.alasan, 'Salah catat QRIS');
      expect(r.sesudah, contains('Rp 25.000'));
    });
  });

  group('US-506 + P-23 batal order yang sudah dibayar', () {
    test('pengembalian sebagian dicatat', () async {
      final o = await buat(h(0, 8), b: PilihanBayar.lunasTunaiPas(35000));
      await expectLater(
        pesanan.batalkan(o.id, 'Pelanggan batal', pengembalianRp: 40000),
        galat('Melebihi'),
      );
      await pada(
        h(0, 9),
        () => pesanan.batalkan(o.id, 'Pelanggan batal', pengembalianRp: 30000),
      );
      expect((await muat(o.id)).status, StatusPesanan.dibatalkan);
      expect(await bayar.dibayarRp(o.id), 5000);
      final k = await (db.select(
        db.pembayaran,
      )..where((x) => x.jenis.equals(JenisBayar.pengembalian))).getSingle();
      expect(k.nominalRp, 30000);
    });

    test('Rp 0 = tidak dikembalikan', () async {
      final o = await buat(h(0, 8), b: PilihanBayar.lunasTunaiPas(35000));
      await pesanan.batalkan(o.id, 'Dipotong biaya cuci');
      expect(await bayar.dibayarRp(o.id), 35000);
    });
  });

  group('US-803 & US-804 pengambilan', () {
    Future<PesananRow> siap(PesananRow o) async {
      // Setrika Saja tanpa mesin: langsung Diproses.
      await pada(h(0, 9), () => pesanan.tandaiSiapDiambil(o.id));
      return muat(o.id);
    }

    test('KP1: sisa tagihan wajib dilunasi; status Selesai', () async {
      final o = await siap(await buat(h(0, 8), layanan: 'layanan-ss'));
      await expectLater(pesanan.ambil(o.id), galat('sisa tagihan'));
      await expectLater(
        pesanan.ambil(
          o.id,
          pelunasan: const InputBayar(metode: tunai, nominalRp: 1000),
        ),
        galat('Lunas harus sebesar tagihan'),
      );
      await pada(
        h(1, 10),
        () => pesanan.ambil(
          o.id,
          namaPengambil: 'Pak Budi',
          pelunasan: InputBayar(
            metode: tunai,
            nominalRp: o.totalRp,
            diterimaRp: 50000,
          ),
        ),
      );
      final a = await muat(o.id);
      expect(a.status, StatusPesanan.selesai);
      expect(a.namaPengambil, 'Pak Budi');
      expect(a.diambilPada, h(1, 10).millisecondsSinceEpoch);
      expect(await bayar.dibayarRp(o.id), o.totalRp);
      expect(await jenisRiwayat(o.id), [
        'dibuat',
        'status',
        'bayar',
        'status',
        'diambil',
      ]);

      // US-1104: nota pengambilan.
      final s = TataNota.teks(
        await nota.isi(JenisNota.pengambilan, o.id),
        32,
      ).join('\n');
      expect(s, contains('Pak Budi'));
      expect(s, contains('Dibayar Tunai'));
      expect(s, contains('LUNAS'));
      // RB-10: pembayaran order Selesai tidak bisa dibatalkan.
      final p = await db.select(db.pembayaran).getSingle();
      await expectLater(bayar.batalkan(p.id, 'coba'), galat('Selesai'));
    });

    test(
      'US-804: belum siap perlu konfirmasi, siklus rencana dihapus',
      () async {
        final o = await buat(h(0, 8), b: PilihanBayar.lunasTunaiPas(35000));
        expect(
          await (db.select(
            db.siklus,
          )..where((s) => s.pesananId.equals(o.id))).get(),
          isNotEmpty,
        );
        await expectLater(pesanan.ambil(o.id), galat('belum Siap Diambil'));
        await pesanan.ambil(o.id, belumSiapDisetujui: true);
        expect((await muat(o.id)).status, StatusPesanan.selesai);
        expect(
          await (db.select(
            db.siklus,
          )..where((s) => s.pesananId.equals(o.id))).get(),
          isEmpty,
        );
        final r = await (db.select(
          db.riwayatPesanan,
        )..where((x) => x.jenis.equals('status'))).getSingle();
        expect(r.alasan, 'Diambil sebelum Siap Diambil');
      },
    );
  });

  group('US-704 cucian belum diambil', () {
    test('penanda H+7 / H+30, tindak lanjut tercatat', () async {
      final o = await buat(h(0, 8), layanan: 'layanan-ss');
      await pesanan.tandaiSiapDiambil(o.id);
      final est = DateTime.fromMillisecondsSinceEpoch(o.estimasiNotaPada);
      expect(
        await pada(
          est.add(const Duration(days: 6)),
          () => pesanan.pantauBelumDiambil().first,
        ),
        isEmpty,
      );
      final b = await pada(
        est.add(const Duration(days: 7)),
        () => pesanan.pantauBelumDiambil().first,
      );
      expect(b.single.penanda, PenandaAmbil.belumDiambil);
      expect(b.single.sisaRp, o.totalRp);

      await pada(
        est.add(const Duration(days: 8)),
        () => pesanan.catatTindakLanjut(
          o.id,
          catatan: 'Sudah ditelepon',
          janjiAmbil: est.add(const Duration(days: 10)),
        ),
      );
      final c = await pada(
        est.add(const Duration(days: 30)),
        () => pesanan.pantauBelumDiambil().first,
      );
      expect(c.single.penanda, PenandaAmbil.perluTindakLanjut);
      expect(c.single.tindakLanjutTerakhir!.catatan, 'Sudah ditelepon');
      expect(c.single.tindakLanjutTerakhir!.janjiAmbilTanggal, isNotNull);
    });
  });

  group('US-701 KP1 daftar order + status bayar', () {
    test('status bayar ikut berubah saat ada pembayaran', () async {
      final o = await buat(h(0, 8));
      final d = pesanan.pantauDaftarRingkas('').asBroadcastStream();
      expect((await d.first).single.statusBayar, StatusBayar.belum);
      final berikut = d.first;
      await bayar.catatTambahan(
        o.id,
        const InputBayar(metode: tunai, nominalRp: 5000),
      );
      expect((await berikut).single.statusBayar, StatusBayar.sebagian);
    });
  });

  group('US-1101..1105 nota & printer', () {
    test('nota terima memuat no. antrian & S&K bawaan', () async {
      final o = await buat(
        h(0, 8),
        b: const PilihanBayar.dp(InputBayar(metode: tunai, nominalRp: 10000)),
      );
      final s = TataNota.teks(
        await nota.isi(JenisNota.terima, o.id),
        32,
      ).join('\n');
      expect(s, contains(o.noNota));
      expect(s, contains('No. Antrian 1'));
      expect(s, contains('DP Tunai'));
      expect(s, contains('0812****789'));
      expect(s.replaceAll('\n', ' '), contains('lebih dari 30 hari'));
    });

    test('tanpa printer → pesan; dengan printer → tercetak; cetak ulang '
        'tercatat', () async {
      final o = await buat(h(0, 8), b: PilihanBayar.lunasTunaiPas(35000));
      await expectLater(
        nota.cetak(JenisNota.terima, o.id),
        throwsA(isA<GalatPrinter>()),
      );
      await nota.simpanPrinter(
        nama: 'RPP02N',
        alamat: '00:11:22:33:44:55',
        lebarMm: 58,
      );
      await nota.cetak(JenisNota.terima, o.id);
      await nota.cetak(JenisNota.labelCucian, o.id, jumlahKantong: 3);
      expect(printer.tercetak, hasLength(2));
      expect(
        RegExp('Kantong').allMatches(String.fromCharCodes(printer.tercetak[1])),
        hasLength(3),
      );
      expect(await jenisRiwayat(o.id), isNot(contains('cetak')));
      await nota.cetak(JenisNota.terima, o.id, cetakUlang: true);
      expect(
        String.fromCharCodes(printer.tercetak.last),
        contains('CETAK ULANG'),
      );
      expect(await jenisRiwayat(o.id), contains('cetak'));

      printer.gagal = true;
      await expectLater(
        nota.cetak(JenisNota.terima, o.id),
        throwsA(isA<GalatPrinter>()),
      );
    });

    test('P-25: S&K diubah / dikosongkan owner', () async {
      await pengaturan.simpanProfil(
        namaLaundry: 'Laundry Bu Rina',
        catatanKakiNota: SyaratNota.bawaan(30),
      );
      expect((await pengaturan.ambilPengaturan()).catatanKakiNota, isNull);
      await pengaturan.simpanProfil(namaLaundry: 'X', catatanKakiNota: '');
      expect((await nota.usaha()).syarat, '');
      await pengaturan.simpanProfil(
        namaLaundry: 'X',
        catatanKakiNota: 'S&K saya',
      );
      expect((await nota.usaha()).syarat, 'S&K saya');
    });
  });
}
