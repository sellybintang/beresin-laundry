import 'dart:convert';
import 'dart:typed_data';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';

import '../../core/format.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/nota/escpos.dart';
import '../../domain/nota/isi_nota.dart';
import '../../platform/printer_bluetooth.dart';
import '../db/app_database.dart';
import 'pengaturan_repository.dart';
import 'pesanan_repository.dart';

enum JenisNota {
  terima('Nota terima'),
  labelCucian('Label cucian'),
  pengambilan('Nota pengambilan');

  const JenisNota(this.label);
  final String label;
}

/// Pemuat logo usaha menjadi gambar 1 bit (butuh Flutter, disuntik dari
/// `lib/platform/logo.dart`; `null` di tes).
typedef PemuatLogo = Future<GambarRaster?> Function(
  String path,
  int lebarTitik,
);

/// Nota, label & printer (PRD E11: US-1101..1105, P-26 bagikan gambar).
class NotaRepository {
  NotaRepository(this._db, this._printer, {PemuatLogo? muatLogo})
    : _muatLogo = muatLogo; // ignore: prefer_initializing_formals

  final AppDatabase _db;
  final LayananPrinter _printer;
  final PemuatLogo? _muatLogo;

  // ------------------------------------------------------------- printer

  Stream<PrinterRow?> pantauPrinter() =>
      (_db.select(_db.printer)..limit(1)).watchSingleOrNull();

  Future<PrinterRow?> printerTersimpan() =>
      (_db.select(_db.printer)..limit(1)).getSingleOrNull();

  /// US-1101 KP2: printer terakhir tersimpan.
  Future<void> simpanPrinter({
    required String nama,
    required String alamat,
    required int lebarMm,
  }) async {
    if (lebarMm != 58 && lebarMm != 80) {
      throw const GalatValidasi('Lebar kertas 58 atau 80 mm');
    }
    await _db
        .into(_db.printer)
        .insertOnConflictUpdate(
          PrinterCompanion.insert(
            nama: nama,
            alamatMac: alamat,
            lebarMm: Value(lebarMm),
            diubahPada: Value(clock.now().millisecondsSinceEpoch),
          ),
        );
  }

  Future<void> lupakanPrinter() => _db.delete(_db.printer).go();

  /// US-803 KP3: cetak nota pengambilan otomatis (bisa dimatikan).
  Future<void> simpanCetakOtomatis(bool aktif) =>
      (_db.update(_db.pengaturan)..where((p) => p.id.equals('utama'))).write(
        PengaturanCompanion(
          cetakOtomatisPengambilan: Value(aktif),
          diubahPada: Value(clock.now().millisecondsSinceEpoch),
        ),
      );

  // ---------------------------------------------------------------- isi

  Future<PengaturanRow> _pengaturan() =>
      (_db.select(_db.pengaturan)..limit(1)).getSingle();

  Future<UsahaNota> usaha() async {
    final p = await _pengaturan();
    return UsahaNota(
      nama: p.namaLaundry.trim().isEmpty ? 'BeresIn Laundry' : p.namaLaundry,
      alamat: p.alamat,
      noHp: p.noHp,
      syarat: SyaratNota.berlaku(p.catatanKakiNota, p.batasTindakLanjutHari),
      adaLogo: p.logoPath != null,
    );
  }

  Future<OrderNota> order(String id) async {
    final o = await (_db.select(
      _db.pesanan,
    )..where((x) => x.id.equals(id))).getSingleOrNull();
    if (o == null) throw const GalatValidasi('Order tidak ditemukan');
    final item =
        await (_db.select(_db.itemPesanan)
              ..where((x) => x.pesananId.equals(id))
              ..orderBy([(x) => OrderingTerm(expression: x.urutan)]))
            .get();
    final bayar = await _bayarBerlaku(id);
    final dibuat =
        await (_db.select(_db.riwayatPesanan)
              ..where((r) => r.pesananId.equals(id) & r.jenis.equals('dibuat'))
              ..limit(1))
            .getSingleOrNull();
    int? noAntrian;
    if (dibuat?.sesudah != null) {
      final v = jsonDecode(dibuat!.sesudah!);
      if (v is Map && v['no_antrian'] is int) {
        noAntrian = v['no_antrian'] as int;
      }
    }
    return OrderNota(
      noNota: o.noNota,
      dibuat: _w(o.dibuatPada),
      namaPelanggan: o.namaPelangganSnapshot,
      noHp: o.noHpSnapshot,
      kelas: o.kelasNamaSnapshot,
      item: [
        for (final i in item)
          ItemNota(
            nama: i.namaSnapshot,
            jumlah: i.tipeSnapshot == 'kiloan'
                ? formatBerat(i.beratInputG ?? i.beratG ?? 0)
                : '${formatJumlahMilli(i.jumlahMilli ?? 0)} ${i.satuanSnapshot ?? ''}'
                      .trim(),
            hargaRp: i.hargaRpSnapshot,
            subtotalRp: i.subtotalRp + i.biayaKelasRp,
          ),
      ],
      subtotalRp: o.subtotalRp + o.biayaKelasRp,
      diskonRp: o.diskonRp,
      totalRp: o.totalRp,
      pembayaran: [for (final b in bayar) _bayarNota(b)],
      noAntrian: noAntrian,
      estimasi: _w(o.estimasiNotaPada),
      kondisi: PesananRepository.bacaKondisi(o.kondisi),
      catatanKondisi: o.catatanKondisi,
      jumlahPotong: o.jumlahPotong,
    );
  }

  Future<List<PembayaranRow>> _bayarBerlaku(String id) =>
      (_db.select(_db.pembayaran)
            ..where((b) => b.pesananId.equals(id) & b.dibatalkanPada.isNull())
            ..orderBy([(b) => OrderingTerm(expression: b.dibayarPada)]))
          .get();

  static BayarNota _bayarNota(PembayaranRow b) => BayarNota(
    jenis: b.jenis,
    metode: MetodeBayar.dariKode(b.metode),
    nominalRp: b.nominalRp,
    waktu: _w(b.dibayarPada),
    diterimaRp: b.diterimaRp,
    kembalianRp: b.kembalianRp,
  );

  /// Isi nota jenis [jenis]. Label memerlukan [kantong] & [jumlahKantong].
  Future<List<BarisNota>> isi(
    JenisNota jenis,
    String id, {
    int kantong = 1,
    int jumlahKantong = 1,
    bool cetakUlang = false,
  }) async {
    final o = await order(id);
    switch (jenis) {
      case JenisNota.terima:
        // Nota terima memuat pembayaran saat order dibuat (bukan pelunasan
        // sesudahnya), kecuali dicetak ulang: tampil keadaan terkini.
        final u = await usaha();
        return NotaTerima.susun(
          u,
          cetakUlang ? o : _hanyaBayarAwal(o),
          cetakUlang: cetakUlang,
        );
      case JenisNota.labelCucian:
        return LabelCucian.susun(
          o,
          kantong: kantong,
          jumlahKantong: jumlahKantong,
          cetakUlang: cetakUlang,
        );
      case JenisNota.pengambilan:
        final p = await (_db.select(
          _db.pesanan,
        )..where((x) => x.id.equals(id))).getSingle();
        if (p.diambilPada == null) {
          throw const GalatValidasi('Order belum diambil');
        }
        final saatAmbil = [
          for (final b in await _bayarBerlaku(id))
            if (b.jenis == JenisBayar.pelunasan &&
                (b.dibayarPada - p.diambilPada!).abs() <= 60000)
              _bayarNota(b),
        ];
        return NotaPengambilan.susun(
          await usaha(),
          o,
          diambilPada: _w(p.diambilPada!),
          pengambil: p.namaPengambil,
          diterimaSaatAmbil: saatAmbil,
          cetakUlang: cetakUlang,
        );
    }
  }

  static OrderNota _hanyaBayarAwal(OrderNota o) => OrderNota(
    noNota: o.noNota,
    dibuat: o.dibuat,
    namaPelanggan: o.namaPelanggan,
    noHp: o.noHp,
    kelas: o.kelas,
    item: o.item,
    subtotalRp: o.subtotalRp,
    diskonRp: o.diskonRp,
    totalRp: o.totalRp,
    pembayaran: [
      for (final b in o.pembayaran)
        if (b.jenis == JenisBayar.lunas || b.jenis == JenisBayar.dp) b,
    ],
    noAntrian: o.noAntrian,
    estimasi: o.estimasi,
    kondisi: o.kondisi,
    catatanKondisi: o.catatanKondisi,
    jumlahPotong: o.jumlahPotong,
  );

  // -------------------------------------------------------------- cetak

  /// Byte ESC/POS beberapa dokumen sekaligus (mis. label N kantong).
  Future<Uint8List> byteCetak(
    List<List<BarisNota>> dokumen,
    int lebarMm,
  ) async {
    final p = await _pengaturan();
    GambarRaster? logo;
    if (p.logoPath != null && _muatLogo != null) {
      try {
        logo = await _muatLogo(p.logoPath!, LebarKertas.titik(lebarMm));
      } catch (_) {
        logo = null; // logo rusak: nota tetap tercetak tanpa logo
      }
    }
    final b = BytesBuilder();
    for (final d in dokumen) {
      b.add(
        EscPos.dokumen(
          TataNota.baris(d, LebarKertas.kolom(lebarMm)),
          logo: logo,
        ),
      );
    }
    return b.toBytes();
  }

  Future<PrinterRow> _printerWajib() async {
    final p = await printerTersimpan();
    if (p == null) {
      throw const GalatPrinter(
        'Belum ada printer. Sambungkan di Lainnya › Printer.',
      );
    }
    return p;
  }

  /// Melempar [GalatPrinter] bila gagal; order tetap tersimpan (US-1101 KP3).
  Future<void> cetak(
    JenisNota jenis,
    String id, {
    int jumlahKantong = 1,
    bool cetakUlang = false,
  }) async {
    final pr = await _printerWajib();
    final dok = <List<BarisNota>>[
      if (jenis == JenisNota.labelCucian)
        for (var k = 1; k <= jumlahKantong; k++)
          await isi(
            jenis,
            id,
            kantong: k,
            jumlahKantong: jumlahKantong,
            cetakUlang: cetakUlang,
          )
      else
        await isi(jenis, id, cetakUlang: cetakUlang),
    ];
    await _printer.cetak(pr.alamatMac, await byteCetak(dok, pr.lebarMm));
    if (cetakUlang) {
      await catat(
        id,
        '${jenis.label} dicetak ulang'
        '${jenis == JenisNota.labelCucian ? ' ($jumlahKantong kantong)' : ''}',
      );
    }
  }

  /// US-1101 KP1: tes cetak ke printer pilihan.
  Future<void> tesCetak(String alamat, int lebarMm) async {
    final u = await usaha();
    final k = LebarKertas.kolom(lebarMm);
    final isi = <BarisNota>[
      if (u.adaLogo) const LogoNota(),
      TeksNota(u.nama, rata: RataNota.tengah, tebal: true),
      const TeksNota('TES CETAK', rata: RataNota.tengah, besar: true),
      const GarisNota(),
      TeksNota('Kertas $lebarMm mm, $k huruf per baris'),
      TeksNota('1234567890' * (k ~/ 10)),
      const DuaKolomNota('Total', 'Rp 125.000', tebal: true),
      const GarisNota(),
      const TeksNota('Bila tulisan rapi, printer siap.', rata: RataNota.tengah),
    ];
    await _printer.cetak(alamat, await byteCetak([isi], lebarMm));
  }

  /// Catatan riwayat cetak ulang / bagikan (US-1105 KP1).
  Future<void> catat(String id, String keterangan) => _db
      .into(_db.riwayatPesanan)
      .insert(
        RiwayatPesananCompanion.insert(
          pesananId: id,
          terjadiPada: clock.now().millisecondsSinceEpoch,
          jenis: 'cetak',
          sesudah: Value(keterangan),
        ),
      );

  static DateTime _w(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);
}
