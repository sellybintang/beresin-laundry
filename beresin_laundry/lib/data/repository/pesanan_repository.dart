import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';

import '../../core/format.dart';
import '../../domain/antrian/penjadwal_antrian.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/harga/harga_order.dart';
import '../../domain/nota/format_nota.dart';
import '../../domain/order/aturan_order.dart';
import '../../domain/order/tidak_diambil.dart';
import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../db/app_database.dart';
import 'antrian_repository.dart';
import 'master_repository.dart';
import 'pembayaran_repository.dart';
import 'pengaturan_repository.dart';

/// Status pesanan (ARSITEKTUR B4).
class StatusPesanan {
  const StatusPesanan._();
  static const diterima = 'diterima';
  static const antri = 'antri';
  static const dicuci = 'dicuci';
  static const diproses = 'diproses';
  static const siapDiambil = 'siap_diambil';
  static const selesai = 'selesai';
  static const dibatalkan = 'dibatalkan';

  static String label(String s) => switch (s) {
    diterima => 'Diterima',
    antri => 'Antri',
    dicuci => 'Dicuci',
    diproses => 'Diproses',
    siapDiambil => 'Siap Diambil',
    selesai => 'Selesai',
    dibatalkan => 'Dibatalkan',
    _ => s,
  };

  /// US-505 KP1: bisa diubah selama belum Selesai (dan tidak dibatalkan).
  static bool bisaDiubah(String s) => s != selesai && s != dibatalkan;
}

/// Satu baris layanan di order (draft sebelum disimpan / saat diubah).
/// Semua nilai yang memengaruhi harga disalin dari master (RB-12).
class DraftItem {
  const DraftItem({
    required this.layananId,
    required this.nama,
    required this.tipe,
    required this.satuan,
    required this.hargaRp,
    required this.beratMinimalG,
    required this.pembulatanG,
    required this.pakaiMesin,
    required this.bobotSetaraG,
    required this.izinkanDesimal,
    required this.biaya,
    required this.pascaCuciMenit,
    required this.jumlah,
  });

  factory DraftItem.dariLayanan(
    LayananDetail d,
    KelasKecepatanRow kelas,
    int jumlah,
  ) {
    final l = d.layanan;
    return DraftItem(
      layananId: l.id,
      nama: l.nama,
      tipe: TipeLayanan.dariKode(l.tipe),
      satuan: d.kiloan ? null : d.satuan,
      hargaRp: l.hargaRp,
      beratMinimalG: l.beratMinimalG,
      pembulatanG: l.pembulatanG,
      pakaiMesin: l.pakaiMesin,
      bobotSetaraG: l.bobotSetaraG,
      izinkanDesimal: l.izinkanDesimal,
      biaya: d.biayaUntuk(kelas),
      pascaCuciMenit: d.pascaCuciMenit[kelas.id] ?? 0,
      jumlah: jumlah,
    );
  }

  factory DraftItem.dariItemPesanan(ItemPesananRow r, int pascaCuciMenit) {
    final tipe = TipeLayanan.dariKode(r.tipeSnapshot);
    return DraftItem(
      layananId: r.layananId,
      nama: r.namaSnapshot,
      tipe: tipe,
      satuan: r.satuanSnapshot,
      hargaRp: r.hargaRpSnapshot,
      beratMinimalG: r.beratMinimalGSnapshot,
      pembulatanG: r.pembulatanGSnapshot,
      pakaiMesin: r.pakaiMesinSnapshot,
      bobotSetaraG: r.bobotSetaraGSnapshot,
      izinkanDesimal: r.izinkanDesimalSnapshot,
      biaya: BiayaKelas(
        JenisBiaya.dariKode(r.biayaJenisSnapshot),
        r.biayaNilaiSnapshot,
      ),
      pascaCuciMenit: pascaCuciMenit,
      jumlah: tipe == TipeLayanan.kiloan
          ? (r.beratInputG ?? r.beratG ?? 0)
          : (r.jumlahMilli ?? 0),
    );
  }

  final String layananId;
  final String nama;
  final TipeLayanan tipe;
  final String? satuan;
  final int hargaRp;
  final int beratMinimalG;
  final int pembulatanG;
  final bool pakaiMesin;
  final int? bobotSetaraG;
  final bool izinkanDesimal;
  final BiayaKelas biaya;
  final int pascaCuciMenit;

  /// Berat diketik (gram) untuk kiloan; jumlah (mili-unit) untuk satuan.
  final int jumlah;

  bool get kiloan => tipe == TipeLayanan.kiloan;

  /// `kg`, `pcs`, `m²`.
  String get per => kiloan ? 'kg' : (satuan ?? 'satuan');

  DraftItem denganJumlah(int jumlahBaru) => DraftItem(
    layananId: layananId,
    nama: nama,
    tipe: tipe,
    satuan: satuan,
    hargaRp: hargaRp,
    beratMinimalG: beratMinimalG,
    pembulatanG: pembulatanG,
    pakaiMesin: pakaiMesin,
    bobotSetaraG: bobotSetaraG,
    izinkanDesimal: izinkanDesimal,
    biaya: biaya,
    pascaCuciMenit: pascaCuciMenit,
    jumlah: jumlahBaru,
  );

  MasukanItem get masukan => kiloan
      ? MasukanItem.kiloan(
          hargaRp: hargaRp,
          beratInputG: jumlah,
          beratMinimalG: beratMinimalG,
          pembulatanG: pembulatanG,
          biaya: biaya,
        )
      : MasukanItem.satuan(hargaRp: hargaRp, jumlahMilli: jumlah, biaya: biaya);

  String? validasi() => kiloan
      ? AturanOrder.validasiBerat(jumlah)
      : AturanOrder.validasiJumlah(jumlah, desimal: izinkanDesimal);

  /// `5,3 kg`, `2 pasang`, `3,5 m²`.
  String get labelJumlah =>
      kiloan ? formatBerat(jumlah) : '${formatJumlahMilli(jumlah)} $per';
}

/// Kelas yang dipakai order (disalin saat dibuat, RB-14).
class KelasOrder {
  const KelasOrder({
    required this.id,
    required this.nama,
    required this.prioritas,
    required this.bolehMenyalip,
    required this.janjiJam,
  });

  factory KelasOrder.dariRow(KelasKecepatanRow k) => KelasOrder(
    id: k.id,
    nama: k.nama,
    prioritas: k.prioritas,
    bolehMenyalip: k.bolehMenyalip,
    janjiJam: k.janjiMinimumJam,
  );

  final String id;
  final String nama;
  final int prioritas;
  final bool bolehMenyalip;
  final int janjiJam;
}

/// Isian order baru / ubah order (US-501, US-502, US-505).
class DraftOrder {
  const DraftOrder({
    this.pelangganId,
    required this.namaPelanggan,
    this.noHp,
    required this.kelas,
    required this.item,
    this.diskon = Diskon.tidakAda,
    this.jumlahPotong,
    this.kondisi = const [],
    this.catatanKondisi,
    this.estimasiManual,
  });

  final String? pelangganId;
  final String namaPelanggan;
  final String? noHp;
  final KelasOrder kelas;
  final List<DraftItem> item;
  final Diskon diskon;
  final int? jumlahPotong;
  final List<String> kondisi;
  final String? catatanKondisi;

  /// P-06: estimasi selesai yang diatur owner (hanya boleh lebih lambat dari
  /// estimasi sistem). `null` = memakai estimasi sistem.
  final DateTime? estimasiManual;

  DraftOrder denganEstimasiManual(DateTime? t) => DraftOrder(
    pelangganId: pelangganId,
    namaPelanggan: namaPelanggan,
    noHp: noHp,
    kelas: kelas,
    item: item,
    diskon: diskon,
    jumlahPotong: jumlahPotong,
    kondisi: kondisi,
    catatanKondisi: catatanKondisi,
    estimasiManual: t,
  );

  /// Potongan mesin untuk mesin antrian (SPEC 3).
  List<ItemMesin> get itemMesin => [
    for (final i in item)
      if (i.pakaiMesin)
        if (i.kiloan)
          ItemMesin.dapatDibagi(kunci: i.layananId, beratG: i.jumlah)
        else if ((i.bobotSetaraG ?? 0) > 0)
          if (i.izinkanDesimal)
            ItemMesin.dapatDibagi(
              kunci: i.layananId,
              beratG: (i.jumlah * i.bobotSetaraG! + 999) ~/ 1000,
            )
          else
            ItemMesin.utuh(
              kunci: i.layananId,
              bobotG: i.bobotSetaraG!,
              jumlahUnit: i.jumlah ~/ 1000,
            ),
  ];

  HasilOrder get harga =>
      HargaOrder.hitung([for (final i in item) i.masukan], diskon: diskon);

  int get beratMesinG => AturanOrder.beratMesinG([
    for (final i in item)
      if (i.pakaiMesin)
        (beratG: i.jumlah, kiloan: i.kiloan, bobotG: i.bobotSetaraG),
  ]);

  /// Pasca-cuci terlama di order (ARSITEKTUR B4 `pasca_cuci_menit_snapshot`).
  int get pascaCuciMenit =>
      item.fold(0, (a, i) => i.pascaCuciMenit > a ? i.pascaCuciMenit : a);

  bool get pakaiMesin => beratMesinG > 0;

  String? validasi() {
    if (namaPelanggan.trim().isEmpty) return 'Nama pelanggan wajib diisi';
    if (item.isEmpty) return 'Tambahkan minimal 1 layanan';
    for (final i in item) {
      final g = i.validasi();
      if (g != null) return '${i.nama}: $g';
    }
    if (jumlahPotong != null &&
        (jumlahPotong! < 0 || jumlahPotong! > AturanOrder.jumlahPotongMaks)) {
      return 'Jumlah potong tidak valid';
    }
    final subtotal = HargaOrder.hitung([for (final i in item) i.masukan]);
    return HargaOrder.validasiDiskon(diskon, subtotal.sebelumDiskonRp);
  }
}

/// Isi layar pratinjau (SCR-08, US-607).
class Pratinjau {
  const Pratinjau({
    required this.harga,
    required this.antrian,
    required this.beratMesinG,
    required this.adaMesinAktif,
    required this.horizonHari,
  });

  final HasilOrder harga;

  /// Hasil mesin antrian untuk order ini (no. antrian, siklus, estimasi).
  final EstimasiOrder antrian;
  final int beratMesinG;
  final bool adaMesinAktif;
  final int horizonHari;

  bool get pakaiMesin => beratMesinG > 0;

  /// Estimasi sistem (SPEC 6: maks(estimasi antrian, estimasi janji)).
  DateTime get estimasi => antrian.estimasiTerkini;
}

class PesananDetail {
  const PesananDetail({
    required this.pesanan,
    required this.item,
    required this.riwayat,
    required this.dibayarRp,
  });
  final PesananRow pesanan;
  final List<ItemPesananRow> item;
  final List<RiwayatPesananRow> riwayat;
  final int dibayarRp;

  int get sisaRp {
    final s = pesanan.totalRp - dibayarRp;
    return s < 0 ? 0 : s;
  }

  List<String> get kondisi => PesananRepository.bacaKondisi(pesanan.kondisi);
}

/// Baris daftar order dengan status bayar (US-701 KP1).
class OrderRingkas {
  const OrderRingkas({required this.pesanan, required this.dibayarRp});
  final PesananRow pesanan;
  final int dibayarRp;

  StatusBayar get statusBayar => AturanBayar.status(pesanan.totalRp, dibayarRp);
}

/// Baris layar Cucian Belum Diambil (SCR-16, US-704).
class BelumDiambil {
  const BelumDiambil({
    required this.pesanan,
    required this.penanda,
    required this.lewatHari,
    required this.sisaRp,
    this.tindakLanjutTerakhir,
  });
  final PesananRow pesanan;
  final PenandaAmbil penanda;
  final int lewatHari;
  final int sisaRp;
  final TindakLanjutRow? tindakLanjutTerakhir;
}

/// Penerimaan order (PRD E5: US-501, 502, 504, 505, 506).
///
/// Setiap perubahan order memicu hitung ulang antrian (SPEC 5.1, US-606).
/// Pembayaran & cetak nota di Sprint 5.
class PesananRepository {
  PesananRepository(this._db, this._pengaturan, [AntrianRepository? antrian])
    : _antrian = antrian ?? AntrianRepository(_db),
      _bayar = PembayaranRepository(_db);

  final AppDatabase _db;
  final PengaturanRepository _pengaturan;
  final AntrianRepository _antrian;
  final PembayaranRepository _bayar;

  // ------------------------------------------------------------ pratinjau

  /// US-607: harga + hasil mesin antrian tanpa menyimpan. [pesananId] diisi
  /// pada mode ubah (order lama diganti isian baru).
  Future<Pratinjau> pratinjau(DraftOrder d, {String? pesananId}) async {
    final g = d.validasi();
    if (g != null) throw GalatValidasi(g);
    // SPEC 3 langkah 3 / TC-14.
    final kapasitas = await kapasitasTerbesarG();
    for (final i in d.item) {
      if (!i.pakaiMesin || i.kiloan || i.izinkanDesimal) continue;
      final gk = AturanOrder.validasiBobotItem(
        namaItem: i.nama,
        bobotSetaraG: i.bobotSetaraG,
        kapasitasTerbesarG: kapasitas,
      );
      if (gk != null) throw GalatValidasi(gk);
    }
    final lama = pesananId == null ? null : await _ambilPesanan(pesananId);
    final p = await _antrian.pratinjau(
      OrderAntrian(
        id: lama?.id ?? '_draft',
        noNota: lama?.noNota ?? '~',
        dibuat: lama == null
            ? clock.now()
            : DateTime.fromMillisecondsSinceEpoch(lama.dibuatPada),
        prioritas: d.kelas.prioritas,
        bolehMenyalip: d.kelas.bolehMenyalip,
        janjiJam: d.kelas.janjiJam,
        pascaCuciMenit: d.pascaCuciMenit,
        item: d.itemMesin,
        estimasiNota: lama == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(lama.estimasiNotaPada),
        urutManual: lama?.urutManual,
        kunciMesinId: lama?.kunciMesinId,
      ),
      gantiOrderLama: lama != null,
    );
    return Pratinjau(
      harga: d.harga,
      antrian: p.estimasi,
      beratMesinG: d.beratMesinG,
      adaMesinAktif: p.adaMesinAktif,
      horizonHari: p.horizonHari,
    );
  }

  Future<List<MesinRow>> _mesinAktif() =>
      (_db.select(_db.mesin)..where((m) => m.status.equals('aktif'))).get();

  /// Kapasitas mesin aktif terbesar (USERFLOW F02 D1). `null` bila tidak ada.
  Future<int?> kapasitasTerbesarG() async {
    final m = await _mesinAktif();
    if (m.isEmpty) return null;
    return m.map((x) => x.kapasitasG).reduce((a, b) => a > b ? a : b);
  }

  // ------------------------------------------------------- US-501 simpan

  /// Menyimpan order baru dalam satu transaksi: nomor nota (US-504), order,
  /// item, riwayat. Mengembalikan baris pesanan.
  Future<PesananRow> buat(
    DraftOrder d, {
    PilihanBayar bayar = const PilihanBayar.saatAmbil(),
  }) async {
    final p = await pratinjau(d);
    final gb = bayar.validasi(p.harga.totalRp);
    if (gb != null) throw GalatValidasi(gb);
    final manual = d.estimasiManual;
    final galatManual = AturanOrder.validasiEstimasiManual(manual, p.estimasi);
    if (galatManual != null) throw GalatValidasi(galatManual);
    final estimasiNota = manual ?? p.estimasi;
    final baris = await _db.transaction(() async {
      final sekarang = clock.now();
      final pengaturan = await _pengaturan.ambilPengaturan();
      final noNota = await _nomorNotaBerikutnya(
        pengaturan.prefixNota,
        sekarang,
      );
      final id = uuidBaru();
      final ms = sekarang.millisecondsSinceEpoch;
      await _db
          .into(_db.pesanan)
          .insert(
            PesananCompanion.insert(
              id: Value(id),
              noNota: noNota,
              pelangganId: Value(d.pelangganId),
              namaPelangganSnapshot: d.namaPelanggan.trim(),
              noHpSnapshot: Value(_hp(d.noHp)),
              kelasId: d.kelas.id,
              kelasNamaSnapshot: d.kelas.nama,
              prioritasSnapshot: d.kelas.prioritas,
              bolehMenyalipSnapshot: d.kelas.bolehMenyalip,
              janjiMinimumJamSnapshot: d.kelas.janjiJam,
              pascaCuciMenitSnapshot: d.pascaCuciMenit,
              // SPEC TC-15: tanpa mesin langsung Diproses.
              status: d.pakaiMesin
                  ? StatusPesanan.antri
                  : StatusPesanan.diproses,
              beratMesinG: Value(d.beratMesinG),
              jumlahPotong: Value(d.jumlahPotong),
              kondisi: Value(_kondisiJson(d.kondisi)),
              catatanKondisi: Value(_kosong(d.catatanKondisi)),
              subtotalRp: p.harga.subtotalRp,
              biayaKelasRp: Value(p.harga.biayaKelasRp),
              diskonRp: Value(p.harga.diskonRp),
              diskonJenis: Value(_diskonJenis(d.diskon)),
              diskonNilai: Value(d.diskon.ada ? d.diskon.nilai : null),
              totalRp: p.harga.totalRp,
              estimasiNotaPada: estimasiNota.millisecondsSinceEpoch,
              estimasiManual: Value(manual != null),
              estimasiTerkiniPada: Value(p.estimasi.millisecondsSinceEpoch),
              // SPEC 7.4: tanpa mesin aktif → Berisiko Terlambat.
              berisikoTerlambat: Value(p.antrian.berisikoTerlambat),
              dibuatPada: Value(ms),
              diubahPada: Value(ms),
            ),
          );
      await _simpanItem(id, d, p.harga);
      await _catatRiwayat(
        id,
        'dibuat',
        sesudah: _ringkas(d, p.harga, noAntrian: p.antrian.noAntrian),
      );
      if (bayar.jenis != null) {
        await _bayar.sisipkan(id, bayar.jenis!, bayar.bayar!);
      }
      if (d.pelangganId != null) {
        await (_db.update(_db.pelanggan)
              ..where((x) => x.id.equals(d.pelangganId!)))
            .write(PelangganCompanion(diubahPada: Value(ms)));
      }
      return id;
    });
    await _antrian.jadwalUlang();
    return _ambilPesanan(baris);
  }

  /// US-504 / ARSITEKTUR A5.3: nomor urut per hari, tidak pernah dipakai
  /// ulang (penghitung tidak dikurangi walau order dibatalkan).
  Future<String> _nomorNotaBerikutnya(String prefix, DateTime t) async {
    final tanggal = kunciTanggal(t);
    final baris = await (_db.select(
      _db.penghitungNota,
    )..where((n) => n.tanggal.equals(tanggal))).getSingleOrNull();
    final urut = (baris?.terakhir ?? 0) + 1;
    await _db
        .into(_db.penghitungNota)
        .insertOnConflictUpdate(
          PenghitungNotaCompanion.insert(
            tanggal: tanggal,
            terakhir: urut,
            diubahPada: Value(sekarangMs()),
          ),
        );
    return FormatNota.bentuk(prefix, t, urut);
  }

  Future<void> _simpanItem(String pesananId, DraftOrder d, HasilOrder h) async {
    for (var i = 0; i < d.item.length; i++) {
      final x = d.item[i];
      final r = h.item[i];
      await _db
          .into(_db.itemPesanan)
          .insert(
            ItemPesananCompanion.insert(
              pesananId: pesananId,
              layananId: x.layananId,
              namaSnapshot: x.nama,
              tipeSnapshot: x.kiloan ? 'kiloan' : 'satuan',
              satuanSnapshot: Value(x.satuan),
              beratG: Value(x.kiloan ? r.jumlahTagih : null),
              beratInputG: Value(x.kiloan ? x.jumlah : null),
              jumlahMilli: Value(x.kiloan ? null : x.jumlah),
              hargaRpSnapshot: x.hargaRp,
              pakaiMesinSnapshot: x.pakaiMesin,
              bobotSetaraGSnapshot: Value(x.bobotSetaraG),
              izinkanDesimalSnapshot: Value(x.izinkanDesimal),
              subtotalRp: r.subtotalRp,
              biayaKelasRp: Value(r.biayaKelasRp),
              biayaJenisSnapshot: Value(x.biaya.jenis.kode),
              biayaNilaiSnapshot: Value(x.biaya.nilai),
              beratMinimalGSnapshot: Value(x.beratMinimalG),
              pembulatanGSnapshot: Value(x.pembulatanG),
              urutan: Value(i),
            ),
          );
    }
  }

  // ---------------------------------------------------------- US-505 ubah

  /// Draft dari order tersimpan untuk layar ubah. Harga & biaya tetap
  /// memakai salinan saat order dibuat (RB-12); pasca-cuci dibaca dari
  /// master terkini untuk kelas order.
  Future<DraftOrder> draftDariPesanan(String id) async {
    final o = await _ambilPesanan(id);
    final item = await _itemPesanan(id);
    final pasca = <String, int>{};
    for (final p in await (_db.select(
      _db.layananPascaCuci,
    )..where((p) => p.kelasId.equals(o.kelasId))).get()) {
      pasca[p.layananId] = p.durasiMenit;
    }
    return DraftOrder(
      pelangganId: o.pelangganId,
      namaPelanggan: o.namaPelangganSnapshot,
      noHp: o.noHpSnapshot,
      kelas: kelasDariPesanan(o),
      item: [
        for (final r in item)
          DraftItem.dariItemPesanan(r, pasca[r.layananId] ?? 0),
      ],
      diskon: diskonDariPesanan(o),
      jumlahPotong: o.jumlahPotong,
      kondisi: bacaKondisi(o.kondisi),
      catatanKondisi: o.catatanKondisi,
    );
  }

  static KelasOrder kelasDariPesanan(PesananRow o) => KelasOrder(
    id: o.kelasId,
    nama: o.kelasNamaSnapshot,
    prioritas: o.prioritasSnapshot,
    bolehMenyalip: o.bolehMenyalipSnapshot,
    janjiJam: o.janjiMinimumJamSnapshot,
  );

  static Diskon diskonDariPesanan(PesananRow o) {
    if (o.diskonJenis == 'persen') return Diskon.persen(o.diskonNilai ?? 0);
    if (o.diskonRp > 0) return Diskon.nominal(o.diskonNilai ?? o.diskonRp);
    return Diskon.tidakAda;
  }

  /// US-505: ubah layanan, berat/jumlah, diskon, kondisi dengan alasan.
  /// Total dihitung ulang; estimasi di nota tidak berubah (RB-09).
  Future<void> ubah(String id, DraftOrder d, String alasan) async {
    final ga = AturanOrder.validasiAlasan(alasan);
    if (ga != null) throw GalatValidasi(ga);
    final g = d.validasi();
    if (g != null) throw GalatValidasi(g);
    await _db.transaction(() async {
      final o = await _ambilPesanan(id);
      if (!StatusPesanan.bisaDiubah(o.status)) {
        throw GalatValidasi(
          'Order ${StatusPesanan.label(o.status)} tidak bisa diubah',
        );
      }
      final sebelum = await draftDariPesanan(id);
      final h = d.harga;
      // Status ikut berubah bila order kini (tidak) memakai mesin; siklus
      // yang sudah berjalan ditangani mesin antrian (Sprint 3).
      var status = o.status;
      if (status == StatusPesanan.antri && !d.pakaiMesin) {
        status = StatusPesanan.diproses;
      } else if (status == StatusPesanan.diproses &&
          d.pakaiMesin &&
          !sebelum.pakaiMesin) {
        status = StatusPesanan.antri;
      }
      await (_db.update(_db.pesanan)..where((x) => x.id.equals(id))).write(
        PesananCompanion(
          status: Value(status),
          beratMesinG: Value(d.beratMesinG),
          pascaCuciMenitSnapshot: Value(d.pascaCuciMenit),
          jumlahPotong: Value(d.jumlahPotong),
          kondisi: Value(_kondisiJson(d.kondisi)),
          catatanKondisi: Value(_kosong(d.catatanKondisi)),
          subtotalRp: Value(h.subtotalRp),
          biayaKelasRp: Value(h.biayaKelasRp),
          diskonRp: Value(h.diskonRp),
          diskonJenis: Value(_diskonJenis(d.diskon)),
          diskonNilai: Value(d.diskon.ada ? d.diskon.nilai : null),
          totalRp: Value(h.totalRp),
          diubahPada: Value(sekarangMs()),
        ),
      );
      // Isi lama tersimpan lengkap di riwayat (audit), lalu baris item
      // diganti dengan isi baru.
      await (_db.delete(
        _db.itemPesanan,
      )..where((x) => x.pesananId.equals(id))).go();
      await _simpanItem(id, d, h);
      await _catatRiwayat(
        id,
        'diubah',
        sebelum: _ringkas(sebelum, sebelum.harga),
        sesudah: _ringkas(d, h),
        alasan: alasan.trim(),
      );
    });
    await _antrian.jadwalUlang();
  }

  // -------------------------------------------------------- US-506 batal

  /// US-506: alasan wajib. Siklus yang sedang berjalan harus diselesaikan
  /// dulu; siklus rencana ikut dibatalkan. Bila sudah ada pembayaran,
  /// [pengembalianRp] (P-23: Rp 0 sampai yang sudah dibayar) dicatat sebagai
  /// pengembalian dana dengan [metodeKembali].
  Future<void> batalkan(
    String id,
    String alasan, {
    int pengembalianRp = 0,
    MetodeBayar metodeKembali = MetodeBayar.tunai,
  }) async {
    final ga = AturanOrder.validasiAlasan(alasan);
    if (ga != null) throw GalatValidasi(ga);
    await _db.transaction(() async {
      final o = await _ambilPesanan(id);
      if (o.status == StatusPesanan.dibatalkan) {
        throw const GalatValidasi('Order sudah dibatalkan');
      }
      if (o.status == StatusPesanan.selesai) {
        throw const GalatValidasi('Order Selesai tidak bisa dibatalkan');
      }
      final berjalan =
          await (_db.select(_db.siklus)..where(
                (s) => s.pesananId.equals(id) & s.status.equals('berjalan'),
              ))
              .get();
      if (berjalan.isNotEmpty) {
        throw const GalatValidasi(
          'Ada siklus yang sedang berjalan. Selesaikan atau batalkan dulu '
          'di Papan Mesin.',
        );
      }
      final dibayar = await _dibayarRp(id);
      final gk = AturanBayar.validasiPengembalian(pengembalianRp, dibayar);
      if (gk != null) throw GalatValidasi(gk);
      if (pengembalianRp > 0) {
        await _bayar.sisipkan(
          id,
          JenisBayar.pengembalian,
          InputBayar(metode: metodeKembali, nominalRp: pengembalianRp),
          jenisRiwayat: 'pengembalian',
        );
      }
      final ms = sekarangMs();
      // SPEC 7.3: siklus Rencana dihapus (hasil hitungan, SPEC 10).
      await (_db.delete(_db.siklus)
            ..where((s) => s.pesananId.equals(id) & s.status.equals('rencana')))
          .go();
      await (_db.update(_db.pesanan)..where((x) => x.id.equals(id))).write(
        PesananCompanion(
          status: const Value(StatusPesanan.dibatalkan),
          dibatalkanPada: Value(ms),
          alasanBatal: Value(alasan.trim()),
          diubahPada: Value(ms),
        ),
      );
      await _catatRiwayat(
        id,
        'dibatalkan',
        sebelum: jsonEncode({'status': o.status}),
        sesudah: jsonEncode({
          'status': StatusPesanan.dibatalkan,
          if (dibayar > 0) 'dibayar': dibayar,
          if (dibayar > 0) 'dikembalikan': pengembalianRp,
        }),
        alasan: alasan.trim(),
      );
    });
    await _antrian.jadwalUlang();
  }

  // ------------------------------------------------- US-803/804 ambil

  /// US-803: pengambilan. Sisa tagihan wajib dilunasi lewat [pelunasan]
  /// (BR-PCK-02, RB-10). Order yang belum Siap Diambil hanya bisa diambil
  /// dengan [belumSiapDisetujui] (US-804); siklus yang belum berjalan
  /// dihapus dari antrian.
  Future<void> ambil(
    String id, {
    String? namaPengambil,
    InputBayar? pelunasan,
    bool belumSiapDisetujui = false,
  }) async {
    await _db.transaction(() async {
      final o = await _ambilPesanan(id);
      if (o.status == StatusPesanan.selesai) {
        throw const GalatValidasi('Order sudah diambil');
      }
      if (o.status == StatusPesanan.dibatalkan) {
        throw const GalatValidasi('Order sudah dibatalkan');
      }
      final belumSiap = o.status != StatusPesanan.siapDiambil;
      if (belumSiap) {
        if (!belumSiapDisetujui) {
          throw const GalatValidasi('Cucian belum Siap Diambil');
        }
        final berjalan =
            await (_db.select(_db.siklus)..where(
                  (s) => s.pesananId.equals(id) & s.status.equals('berjalan'),
                ))
                .get();
        if (berjalan.isNotEmpty) {
          throw const GalatValidasi(
            'Cucian sedang dicuci. Tekan Selesai di Papan Mesin dulu.',
          );
        }
        await (_db.delete(_db.siklus)..where(
              (s) => s.pesananId.equals(id) & s.status.equals('rencana'),
            ))
            .go();
      }
      final sisa = o.totalRp - await _dibayarRp(id);
      if (sisa > 0) {
        if (pelunasan == null) {
          throw GalatValidasi(
            'Masih ada sisa tagihan ${formatRupiah(sisa)}. Lunasi dulu.',
          );
        }
        final g = AturanBayar.validasiLunas(pelunasan, sisa);
        if (g != null) throw GalatValidasi(g);
        await _bayar.sisipkan(id, JenisBayar.pelunasan, pelunasan);
      }
      final ms = sekarangMs();
      final pengambil = _kosong(namaPengambil);
      await (_db.update(_db.pesanan)..where((x) => x.id.equals(id))).write(
        PesananCompanion(
          status: const Value(StatusPesanan.selesai),
          diambilPada: Value(ms),
          namaPengambil: Value(pengambil),
          diubahPada: Value(ms),
        ),
      );
      await _catatRiwayat(
        id,
        'status',
        sebelum: o.status,
        sesudah: StatusPesanan.selesai,
        alasan: belumSiap ? 'Diambil sebelum Siap Diambil' : null,
      );
      await _catatRiwayat(
        id,
        'diambil',
        sesudah: pengambil == null
            ? 'Diambil pelanggan'
            : 'Diambil oleh $pengambil',
      );
    });
    await _antrian.jadwalUlang();
  }

  // ------------------------------------------- US-704 belum diambil

  /// US-704 KP1–KP2: order Siap Diambil yang melewati batas, paling lama
  /// di atas, dengan sisa tagihan & tindak lanjut terakhir.
  Stream<List<BelumDiambil>> pantauBelumDiambil() async* {
    Future<List<BelumDiambil>> muat() async {
      final p = await _pengaturan.ambilPengaturan();
      final sekarang = clock.now();
      final siap =
          await (_db.select(_db.pesanan)
                ..where((o) => o.status.equals(StatusPesanan.siapDiambil))
                ..orderBy([
                  (o) => OrderingTerm(expression: o.estimasiNotaPada),
                ]))
              .get();
      final bayar = await _bayar.dibayarPer(siap.map((o) => o.id));
      final hasil = <BelumDiambil>[];
      for (final o in siap) {
        final est = DateTime.fromMillisecondsSinceEpoch(o.estimasiNotaPada);
        final penanda = AturanTidakDiambil.penanda(
          siapDiambil: true,
          estimasiNota: est,
          sekarang: sekarang,
          batasBelum: p.batasBelumDiambilHari,
          batasTindakLanjut: p.batasTindakLanjutHari,
        );
        if (penanda == null) continue;
        final tl =
            await (_db.select(_db.tindakLanjut)
                  ..where((t) => t.pesananId.equals(o.id))
                  ..orderBy([
                    (t) => OrderingTerm(
                      expression: t.tanggalPada,
                      mode: OrderingMode.desc,
                    ),
                  ])
                  ..limit(1))
                .getSingleOrNull();
        hasil.add(
          BelumDiambil(
            pesanan: o,
            penanda: penanda,
            lewatHari: AturanTidakDiambil.lewatHari(est, sekarang),
            sisaRp: (o.totalRp - (bayar[o.id] ?? 0)).clamp(0, o.totalRp),
            tindakLanjutTerakhir: tl,
          ),
        );
      }
      return hasil;
    }

    yield await muat();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables({
        _db.pesanan,
        _db.pembayaran,
        _db.tindakLanjut,
        _db.pengaturan,
      }),
    )) {
      yield await muat();
    }
  }

  /// US-704 KP3: catat tindak lanjut (tanggal = sekarang).
  Future<void> catatTindakLanjut(
    String pesananId, {
    required String catatan,
    DateTime? janjiAmbil,
  }) async {
    final c = catatan.trim();
    if (c.isEmpty) throw const GalatValidasi('Catatan wajib diisi');
    await _db.transaction(() async {
      await _ambilPesanan(pesananId);
      final ms = sekarangMs();
      await _db
          .into(_db.tindakLanjut)
          .insert(
            TindakLanjutCompanion.insert(
              pesananId: pesananId,
              tanggalPada: ms,
              catatan: Value(c),
              janjiAmbilTanggal: Value(
                janjiAmbil == null ? null : kunciTanggal(janjiAmbil),
              ),
            ),
          );
      await _catatRiwayat(
        pesananId,
        'tindak_lanjut',
        sesudah: janjiAmbil == null
            ? c
            : '$c (janji ambil ${formatTanggal(janjiAmbil)})',
      );
    });
  }

  Stream<List<TindakLanjutRow>> pantauTindakLanjut(String pesananId) =>
      (_db.select(_db.tindakLanjut)
            ..where((t) => t.pesananId.equals(pesananId))
            ..orderBy([
              (t) => OrderingTerm(
                expression: t.tanggalPada,
                mode: OrderingMode.desc,
              ),
            ]))
          .watch();

  /// US-1105 KP1: cetak ulang / bagikan nota tercatat di riwayat.
  Future<void> catatCetak(String pesananId, String keterangan) =>
      _catatRiwayat(pesananId, 'cetak', sesudah: keterangan);

  // ------------------------------------------------------------------ baca

  /// US-701: daftar order; [kueri] mencari no. nota, nama, atau no. HP;
  /// [status] membatasi ke status tertentu (tab daftar order).
  Stream<List<PesananRow>> pantauDaftar(
    String kueri, {
    Set<String>? status,
    int batas = 100,
  }) => _kueriDaftar(kueri, status: status, batas: batas).watch();

  /// US-701 KP1: daftar order + status bayar (diperbarui saat ada
  /// pembayaran baru).
  Stream<List<OrderRingkas>> pantauDaftarRingkas(
    String kueri, {
    Set<String>? status,
    int batas = 100,
  }) async* {
    Future<List<OrderRingkas>> muat() async {
      final o = await _kueriDaftar(kueri, status: status, batas: batas).get();
      final bayar = await _bayar.dibayarPer(o.map((x) => x.id));
      return [
        for (final p in o)
          OrderRingkas(pesanan: p, dibayarRp: bayar[p.id] ?? 0),
      ];
    }

    yield await muat();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables({_db.pesanan, _db.pembayaran}),
    )) {
      yield await muat();
    }
  }

  SimpleSelectStatement<$PesananTable, PesananRow> _kueriDaftar(
    String kueri, {
    Set<String>? status,
    int batas = 100,
  }) {
    final q = kueri.trim();
    final s = _db.select(_db.pesanan);
    if (q.isNotEmpty) {
      final angka = q.replaceAll(RegExp(r'[^0-9]'), '');
      s.where(
        (o) =>
            o.noNota.like('%${q.toUpperCase()}%') |
            o.namaPelangganSnapshot.lower().like('%${q.toLowerCase()}%') |
            (angka.length >= 4
                ? o.noHpSnapshot.like('%$angka%')
                : const Constant(false)),
      );
    }
    if (status != null) s.where((o) => o.status.isIn(status));
    final aktif =
        status != null &&
        !status.contains(StatusPesanan.selesai) &&
        !status.contains(StatusPesanan.dibatalkan);
    s
      ..orderBy([
        aktif
            // Tenggat paling dekat di atas (BR-PRC-01).
            ? (o) => OrderingTerm(expression: o.estimasiNotaPada)
            : (o) => OrderingTerm(
                expression: o.dibuatPada,
                mode: OrderingMode.desc,
              ),
      ])
      ..limit(batas);
    return s;
  }

  /// US-702: Diproses → Siap Diambil (dapat diurungkan 5 detik dengan
  /// [batalkanSiapDiambil]).
  Future<void> tandaiSiapDiambil(String id) => _db.transaction(() async {
    final o = await _ambilPesanan(id);
    if (o.status != StatusPesanan.diproses) {
      throw GalatValidasi(
        'Order berstatus ${StatusPesanan.label(o.status)}, bukan Diproses',
      );
    }
    final ms = sekarangMs();
    await (_db.update(_db.pesanan)..where((x) => x.id.equals(id))).write(
      PesananCompanion(
        status: const Value(StatusPesanan.siapDiambil),
        siapDiambilPada: Value(ms),
        diubahPada: Value(ms),
      ),
    );
    await _catatRiwayat(
      id,
      'status',
      sebelum: StatusPesanan.diproses,
      sesudah: StatusPesanan.siapDiambil,
    );
  });

  /// US-702 KP1: urungkan Siap Diambil (tombol Batalkan 5 detik). Riwayat
  /// tidak pernah dihapus, jadi pengurungan dicatat sebagai baris baru.
  Future<void> batalkanSiapDiambil(String id) => _db.transaction(() async {
    final o = await _ambilPesanan(id);
    if (o.status != StatusPesanan.siapDiambil) return;
    await (_db.update(_db.pesanan)..where((x) => x.id.equals(id))).write(
      PesananCompanion(
        status: const Value(StatusPesanan.diproses),
        siapDiambilPada: const Value(null),
        diubahPada: Value(sekarangMs()),
      ),
    );
    await _catatRiwayat(
      id,
      'status',
      sebelum: StatusPesanan.siapDiambil,
      sesudah: StatusPesanan.diproses,
      alasan: 'Tanda Siap Diambil dibatalkan',
    );
  });

  Stream<PesananDetail?> pantauDetail(String id) async* {
    Future<PesananDetail?> muat() async {
      final o = await (_db.select(
        _db.pesanan,
      )..where((x) => x.id.equals(id))).getSingleOrNull();
      if (o == null) return null;
      return PesananDetail(
        pesanan: o,
        item: await _itemPesanan(id),
        riwayat:
            await (_db.select(_db.riwayatPesanan)
                  ..where((r) => r.pesananId.equals(id))
                  ..orderBy([
                    (r) => OrderingTerm(
                      expression: r.terjadiPada,
                      mode: OrderingMode.desc,
                    ),
                  ]))
                .get(),
        dibayarRp: await _dibayarRp(id),
      );
    }

    yield await muat();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables({
        _db.pesanan,
        _db.itemPesanan,
        _db.riwayatPesanan,
        _db.pembayaran,
      }),
    )) {
      yield await muat();
    }
  }

  /// Jumlah order hari ini (Beranda).
  Stream<int> pantauJumlahHariIni(DateTime hari) {
    final awal = DateTime(hari.year, hari.month, hari.day);
    final akhir = awal.add(const Duration(days: 1));
    final jumlah = _db.pesanan.id.count();
    final q = _db.selectOnly(_db.pesanan)
      ..addColumns([jumlah])
      ..where(
        _db.pesanan.dibuatPada.isBetweenValues(
              awal.millisecondsSinceEpoch,
              akhir.millisecondsSinceEpoch - 1,
            ) &
            _db.pesanan.dibatalkanPada.isNull(),
      );
    return q.map((r) => r.read(jumlah) ?? 0).watchSingle();
  }

  Future<PesananRow> _ambilPesanan(String id) async {
    final o = await (_db.select(
      _db.pesanan,
    )..where((x) => x.id.equals(id))).getSingleOrNull();
    if (o == null) throw const GalatValidasi('Order tidak ditemukan');
    return o;
  }

  Future<List<ItemPesananRow>> _itemPesanan(String id) =>
      (_db.select(_db.itemPesanan)
            ..where((x) => x.pesananId.equals(id))
            ..orderBy([(x) => OrderingTerm(expression: x.urutan)]))
          .get();

  /// Pembayaran bersih (tanpa yang dibatalkan, dikurangi pengembalian).
  Future<int> _dibayarRp(String id) => _bayar.dibayarRp(id);

  Future<void> _catatRiwayat(
    String id,
    String jenis, {
    String? sebelum,
    String? sesudah,
    String? alasan,
  }) => _db
      .into(_db.riwayatPesanan)
      .insert(
        RiwayatPesananCompanion.insert(
          pesananId: id,
          terjadiPada: sekarangMs(),
          jenis: jenis,
          sebelum: Value(sebelum),
          sesudah: Value(sesudah),
          alasan: Value(alasan),
        ),
      );

  static String _ringkas(DraftOrder d, HasilOrder h, {int? noAntrian}) =>
      jsonEncode({
        'no_antrian': ?noAntrian,
        'kelas': d.kelas.nama,
        'item': [for (final i in d.item) '${i.nama} ${i.labelJumlah}'],
        'subtotal': h.subtotalRp,
        'biaya_kelas': h.biayaKelasRp,
        'diskon': h.diskonRp,
        'total': h.totalRp,
      });

  static String? _kondisiJson(List<String> k) =>
      k.isEmpty ? null : jsonEncode(k);

  static List<String> bacaKondisi(String? json) {
    if (json == null || json.isEmpty) return const [];
    final v = jsonDecode(json);
    return v is List ? [for (final x in v) x.toString()] : const [];
  }

  static String? _diskonJenis(Diskon d) =>
      !d.ada ? null : (d.persen ? 'persen' : 'nominal');

  static String? _hp(String? noHp) {
    final s = _kosong(noHp);
    return s == null ? null : AturanPengaturan.normalisasiNoHp(s);
  }

  static String? _kosong(String? s) {
    final t = s?.trim() ?? '';
    return t.isEmpty ? null : t;
  }
}
