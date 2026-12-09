import 'dart:convert';

import 'package:clock/clock.dart';
import 'package:drift/drift.dart';

import '../../core/format.dart';
import '../../domain/antrian/penjadwal_antrian.dart';
import '../../domain/kalender/aturan_jam_tutup.dart';
import '../../domain/kalender/jam_buka.dart';
import '../../domain/kalender/kalender_operasional.dart';
import '../../domain/notifikasi/rencana_notifikasi.dart';
import '../db/app_database.dart';
import 'pengaturan_repository.dart' show GalatValidasi;

/// Status mesin (kolom `mesin.status`, US-304).
class StatusMesin {
  const StatusMesin._();
  static const aktif = 'aktif';
  static const rusak = 'rusak';
  static const perawatan = 'perawatan';
  static const nonaktif = 'nonaktif';

  static String label(String s) => switch (s) {
    aktif => 'Aktif',
    rusak => 'Rusak',
    perawatan => 'Perawatan',
    nonaktif => 'Nonaktif',
    _ => s,
  };
}

/// Status order yang masih diproses antrian (SPEC 6: belum Siap Diambil,
/// Selesai, atau Dibatalkan).
const _statusAktif = ['diterima', 'antri', 'dicuci', 'diproses'];

/// Satu siklus beserta ordernya (papan mesin & daftar antrian).
class SiklusTampil {
  const SiklusTampil(this.siklus, this.pesanan);
  final SiklusRow siklus;
  final PesananRow pesanan;

  DateTime? get mulai => _dt(
    siklus.status == 'rencana'
        ? siklus.mulaiRencanaPada
        : siklus.mulaiAktualPada,
  );
  DateTime? get selesaiRencana => _dt(siklus.selesaiRencanaPada);
}

/// Kartu satu mesin di tab Mesin.
class KartuMesin {
  const KartuMesin({
    required this.mesin,
    required this.berjalan,
    required this.rencana,
  });
  final MesinRow mesin;
  final SiklusTampil? berjalan;

  /// Antrian mesin ini, urut waktu mulai rencana.
  final List<SiklusTampil> rencana;

  bool get aktif => mesin.status == StatusMesin.aktif;

  /// Waktu selesai siklus berjalan (mulai aktual + durasi).
  DateTime? get selesaiBerjalan {
    final m = berjalan?.mulai;
    return m?.add(Duration(minutes: mesin.durasiSiklusMenit));
  }
}

class PapanMesin {
  const PapanMesin({
    required this.kartu,
    required this.belumTerjadwal,
    required this.berisiko,
  });
  final List<KartuMesin> kartu;

  /// Order pakai mesin yang belum mendapat jadwal (tidak ada mesin aktif
  /// yang muat / melewati horizon).
  final List<PesananRow> belumTerjadwal;
  final int berisiko;
}

class KapasitasHari {
  const KapasitasHari(this.tanggal, this.kuota, this.terpakai);
  final DateTime tanggal;
  final int kuota;
  final int terpakai;

  bool get libur => kuota == 0;
  int get sisa => kuota - terpakai < 0 ? 0 : kuota - terpakai;
}

/// Hasil pratinjau antrian untuk order baru / order yang diubah (US-607).
class PratinjauAntrian {
  const PratinjauAntrian({
    required this.estimasi,
    required this.adaMesinAktif,
    required this.horizonHari,
  });
  final EstimasiOrder estimasi;
  final bool adaMesinAktif;
  final int horizonHari;
}

/// Mesin antrian di lapisan data (ARSITEKTUR A5 "JadwalUlangAntrian"):
/// baca status → jalankan [PenjadwalAntrian] → tulis siklus Rencana,
/// estimasi terkini, dan penanda Berisiko Terlambat dalam satu transaksi.
///
/// Siklus Rencana adalah hasil hitungan yang **selalu dibentuk ulang**
/// (SPEC 10), sehingga boleh dihapus; siklus Berjalan/Selesai/Dibatalkan
/// tidak pernah dihapus (RB-13).
class AntrianRepository {
  AntrianRepository(this._db);

  final AppDatabase _db;

  // ------------------------------------------------------------- konteks

  Future<_Konteks> _muat({String? kecualiOrderId}) async {
    final p = await _db.select(_db.pengaturan).getSingle();
    final kalender = await bacaKalender(_db);
    final kelas = await (_db.select(
      _db.kelasKecepatan,
    )..where((k) => k.nonaktif.equals(false))).get();
    final semuaKelas = kelas.isEmpty
        ? await _db.select(_db.kelasKecepatan).get()
        : kelas;
    final terendah = semuaKelas.fold<int>(
      1,
      (a, k) => k.prioritas > a ? k.prioritas : a,
    );
    final mesinRows = await (_db.select(
      _db.mesin,
    )..orderBy([(m) => OrderingTerm(expression: m.urutan)])).get();
    final pesanan = await (_db.select(
      _db.pesanan,
    )..where((o) => o.status.isIn(_statusAktif))).get();
    final ids = [
      for (final o in pesanan)
        if (o.id != kecualiOrderId) o.id,
    ];
    final item = ids.isEmpty
        ? const <ItemPesananRow>[]
        : await (_db.select(_db.itemPesanan)
                ..where((i) => i.pesananId.isIn(ids))
                ..orderBy([
                  (i) => OrderingTerm(expression: i.pesananId),
                  (i) => OrderingTerm(expression: i.urutan),
                ]))
              .get();
    final siklus = ids.isEmpty
        ? const <SiklusRow>[]
        : await (_db.select(
            _db.siklus,
          )..where((s) => s.pesananId.isIn(ids))).get();
    final itemPer = <String, List<ItemPesananRow>>{};
    for (final i in item) {
      (itemPer[i.pesananId] ??= []).add(i);
    }
    return _Konteks(
      penjadwal: PenjadwalAntrian(
        kalender: kalender,
        aturanJamTutup: PengaturanJamTutup(
          aturan: AturanJamTutup.dariKode(p.aturanJamTutup),
          toleransiMenit: p.toleransiMenit,
        ),
        horizonHari: p.horizonAntrianHari,
        prioritasTerendah: terendah,
      ),
      horizonHari: p.horizonAntrianHari,
      mesinRows: mesinRows,
      mesin: [for (final m in mesinRows) mesinDariRow(m)],
      pesanan: [
        for (final o in pesanan)
          if (o.id != kecualiOrderId) o,
      ],
      order: [
        for (final o in pesanan)
          if (o.id != kecualiOrderId)
            orderDariRow(o, itemPer[o.id] ?? const []),
      ],
      siklusRows: siklus,
      siklus: [for (final s in siklus) siklusDariRow(s)],
    );
  }

  /// Kalender dari tabel `jam_operasional` & `hari_libur`.
  static Future<KalenderOperasional> bacaKalender(AppDatabase db) async {
    final jam = await db.select(db.jamOperasional).get();
    final libur = await db.select(db.hariLibur).get();
    return KalenderOperasional(
      jamPerHari: {
        for (final r in jam)
          r.hari: JamBuka(
            bukaMenit: r.bukaMenit,
            tutupMenit: r.tutupMenit,
            tutup: r.tutup,
          ),
      },
      liburKhusus: libur.map((l) => parseKunciTanggal(l.tanggal)),
    );
  }

  static MesinCuci mesinDariRow(MesinRow m) => MesinCuci(
    id: m.id,
    nama: m.nama,
    urutan: m.urutan,
    kapasitasG: m.kapasitasG,
    durasiMenit: m.durasiSiklusMenit,
    aktif: m.status == StatusMesin.aktif,
  );

  /// Item yang memakai mesin → potongan (SPEC 3).
  static List<ItemMesin> itemMesin(Iterable<ItemPesananRow> item) => [
    for (final i in item)
      if (i.pakaiMesinSnapshot)
        if (i.tipeSnapshot == 'kiloan')
          ItemMesin.dapatDibagi(
            kunci: i.layananId,
            beratG: i.beratInputG ?? i.beratG ?? 0,
          )
        else if ((i.bobotSetaraGSnapshot ?? 0) > 0)
          if (i.izinkanDesimalSnapshot)
            ItemMesin.dapatDibagi(
              kunci: i.layananId,
              beratG:
                  ((i.jumlahMilli ?? 0) * i.bobotSetaraGSnapshot! + 999) ~/
                  1000,
            )
          else
            ItemMesin.utuh(
              kunci: i.layananId,
              bobotG: i.bobotSetaraGSnapshot!,
              jumlahUnit: (i.jumlahMilli ?? 0) ~/ 1000,
            ),
  ];

  static OrderAntrian orderDariRow(PesananRow o, List<ItemPesananRow> item) =>
      OrderAntrian(
        id: o.id,
        noNota: o.noNota,
        dibuat: _dt(o.dibuatPada)!,
        prioritas: o.prioritasSnapshot,
        bolehMenyalip: o.bolehMenyalipSnapshot,
        janjiJam: o.janjiMinimumJamSnapshot,
        pascaCuciMenit: o.pascaCuciMenitSnapshot,
        item: itemMesin(item),
        estimasiNota: _dt(o.estimasiNotaPada),
        urutManual: o.urutManual,
        kunciMesinId: o.kunciMesinId,
        bolehDijadwalkan: o.diambilPada == null,
      );

  static SiklusAntrian siklusDariRow(SiklusRow s) {
    final status = StatusSiklus.dariKode(s.status);
    final rencana = status == StatusSiklus.rencana;
    return SiklusAntrian(
      id: s.id,
      orderId: s.pesananId,
      mesinId: s.mesinId,
      status: status,
      isi: bacaIsi(s.isi),
      mulai: _dt(rencana ? s.mulaiRencanaPada : s.mulaiAktualPada),
      selesai: _dt(rencana ? s.selesaiRencanaPada : s.selesaiAktualPada),
      posisiDarurat: s.posisiDarurat,
      dibatalkanPada: status == StatusSiklus.dibatalkan
          ? _dt(s.diubahPada)
          : null,
    );
  }

  static List<IsiSiklus> bacaIsi(String json) {
    final v = jsonDecode(json);
    if (v is! List) return const [];
    return [
      for (final x in v)
        if (x is Map<String, Object?>) IsiSiklus.dariJson(x),
    ];
  }

  // ---------------------------------------------------------- jadwal ulang

  /// SPEC 5.1: hitung ulang penuh. Dipanggil setiap kejadian pemicu dan
  /// setiap 5 menit selama aplikasi terbuka.
  Future<HasilJadwal> jadwalUlang() => _db.transaction(() async {
    final k = await _muat();
    final sekarang = clock.now();
    final hasil = k.penjadwal.jadwalkan(
      mesin: k.mesin,
      order: k.order,
      siklus: k.siklus,
      sekarang: sekarang,
    );
    final ms = sekarang.millisecondsSinceEpoch;

    // Id siklus Rencana lama dipakai ulang per (order, mesin) agar tombol di
    // layar yang belum diperbarui tetap mengenai siklus yang sama.
    final lama =
        await (_db.select(_db.siklus)
              ..where((s) => s.status.equals(StatusSiklus.rencana.kode))
              ..orderBy([(s) => OrderingTerm(expression: s.mulaiRencanaPada)]))
            .get();
    final idLama = <String, List<String>>{};
    for (final s in lama) {
      (idLama['${s.pesananId}|${s.mesinId}'] ??= []).add(s.id);
    }
    final dipakai = <String>{};
    for (final s in hasil.rencana) {
      final antre = idLama['${s.orderId}|${s.mesinId}'];
      final id = antre != null && antre.isNotEmpty
          ? antre.removeAt(0)
          : uuidBaru();
      dipakai.add(id);
      await _db
          .into(_db.siklus)
          .insertOnConflictUpdate(
            SiklusCompanion.insert(
              id: Value(id),
              pesananId: s.orderId,
              mesinId: s.mesinId,
              status: StatusSiklus.rencana.kode,
              beratG: s.beratG,
              isi: jsonEncode([for (final p in s.isi) p.keJson()]),
              urutanAntrian: hasil.estimasi[s.orderId]?.noAntrian ?? 0,
              mulaiRencanaPada: Value(s.mulai!.millisecondsSinceEpoch),
              selesaiRencanaPada: Value(s.selesai!.millisecondsSinceEpoch),
              dibuatPada: Value(ms),
              diubahPada: Value(ms),
            ),
          );
    }
    final dibuang = [
      for (final s in lama)
        if (!dipakai.contains(s.id)) s.id,
    ];
    if (dibuang.isNotEmpty) {
      await (_db.delete(_db.siklus)..where((s) => s.id.isIn(dibuang))).go();
    }

    // SPEC 7.2: kunci ke mesin yang tidak aktif dilepas otomatis.
    final aktif = {
      for (final m in k.mesinRows)
        if (m.status == StatusMesin.aktif) m.id,
    };
    for (final o in k.pesanan) {
      final kunci = o.kunciMesinId;
      if (kunci == null || aktif.contains(kunci)) continue;
      await (_db.update(_db.pesanan)..where((x) => x.id.equals(o.id))).write(
        PesananCompanion(
          kunciMesinId: const Value(null),
          diubahPada: Value(ms),
        ),
      );
      await _riwayat(
        o.id,
        'kunci_mesin',
        'Kunci mesin dilepas (mesin tidak aktif)',
      );
    }

    for (final o in k.pesanan) {
      final e = hasil.estimasi[o.id];
      if (e == null) continue;
      final status = _statusBaru(o, e, k.siklus);
      if (status != o.status) {
        // US-703: perubahan status tercatat di riwayat order.
        await _db
            .into(_db.riwayatPesanan)
            .insert(
              RiwayatPesananCompanion.insert(
                pesananId: o.id,
                terjadiPada: ms,
                jenis: 'status',
                sebelum: Value(o.status),
                sesudah: Value(status),
              ),
            );
      }
      final terkini = e.estimasiTerkini.millisecondsSinceEpoch;
      if (status == o.status &&
          terkini == o.estimasiTerkiniPada &&
          e.berisikoTerlambat == o.berisikoTerlambat) {
        continue;
      }
      await (_db.update(_db.pesanan)..where((x) => x.id.equals(o.id))).write(
        PesananCompanion(
          status: Value(status),
          estimasiTerkiniPada: Value(terkini),
          berisikoTerlambat: Value(e.berisikoTerlambat),
          diubahPada: Value(ms),
        ),
      );
    }
    return hasil;
  });

  /// Status order dari keadaan siklusnya (US-601 KP4, US-609 KP4).
  static String _statusBaru(
    PesananRow o,
    EstimasiOrder e,
    List<SiklusAntrian> siklus,
  ) {
    if (o.beratMesinG <= 0) return o.status;
    final berjalan = siklus.any(
      (s) => s.orderId == o.id && s.status == StatusSiklus.berjalan,
    );
    if (berjalan) return 'dicuci';
    if (e.sisaBeratG > 0) return 'antri';
    return 'diproses';
  }

  // ----------------------------------------------------------- pratinjau

  /// US-607: jalankan algoritma yang sama pada salinan data **tanpa
  /// menyimpan**. [order] memakai id order yang diubah (mode ubah) atau id
  /// sementara (order baru).
  Future<PratinjauAntrian> pratinjau(
    OrderAntrian order, {
    bool gantiOrderLama = false,
  }) async {
    final k = await _muat(kecualiOrderId: gantiOrderLama ? order.id : null);
    final siklusLama = gantiOrderLama
        ? [
            for (final s in await (_db.select(
              _db.siklus,
            )..where((s) => s.pesananId.equals(order.id))).get())
              siklusDariRow(s),
          ]
        : const <SiklusAntrian>[];
    final hasil = k.penjadwal.jadwalkan(
      mesin: k.mesin,
      order: [...k.order, order],
      siklus: [...k.siklus, ...siklusLama],
      sekarang: clock.now(),
    );
    return PratinjauAntrian(
      estimasi: hasil.estimasi[order.id]!,
      adaMesinAktif: k.mesin.any((m) => m.aktif),
      horizonHari: k.horizonHari,
    );
  }

  // -------------------------------------------------- tombol papan mesin

  /// Mulai siklus Rencana di mesinnya (versi dasar US-609, P-18).
  Future<void> mulaiSiklus(String siklusId) async {
    await _db.transaction(() async {
      final s = await (_db.select(
        _db.siklus,
      )..where((x) => x.id.equals(siklusId))).getSingleOrNull();
      if (s == null || s.status != StatusSiklus.rencana.kode) {
        throw const GalatValidasi(
          'Antrian baru saja diperbarui. Silakan coba lagi.',
        );
      }
      final m = await (_db.select(
        _db.mesin,
      )..where((x) => x.id.equals(s.mesinId))).getSingle();
      if (m.status != StatusMesin.aktif) {
        throw GalatValidasi('${m.nama} sedang ${StatusMesin.label(m.status)}');
      }
      final sibuk =
          await (_db.select(_db.siklus)..where(
                (x) => x.mesinId.equals(m.id) & x.status.equals('berjalan'),
              ))
              .get();
      if (sibuk.isNotEmpty) {
        throw GalatValidasi('${m.nama} masih berjalan. Tekan Selesai dulu.');
      }
      final ms = sekarangMs();
      await (_db.update(_db.siklus)..where((x) => x.id.equals(s.id))).write(
        SiklusCompanion(
          status: Value(StatusSiklus.berjalan.kode),
          mulaiAktualPada: Value(ms),
          diubahPada: Value(ms),
        ),
      );
      await _riwayat(
        s.pesananId,
        'siklus_mulai',
        '${m.nama} · ${formatBerat(s.beratG)}',
      );
    });
    await jadwalUlang();
  }

  /// Selesaikan siklus yang berjalan.
  Future<void> selesaiSiklus(String siklusId) async {
    await _db.transaction(() async {
      final s = await (_db.select(
        _db.siklus,
      )..where((x) => x.id.equals(siklusId))).getSingleOrNull();
      if (s == null || s.status != StatusSiklus.berjalan.kode) {
        throw const GalatValidasi('Siklus ini sudah tidak berjalan');
      }
      final m = await (_db.select(
        _db.mesin,
      )..where((x) => x.id.equals(s.mesinId))).getSingle();
      final ms = sekarangMs();
      await (_db.update(_db.siklus)..where((x) => x.id.equals(s.id))).write(
        SiklusCompanion(
          status: Value(StatusSiklus.selesai.kode),
          selesaiAktualPada: Value(ms),
          diubahPada: Value(ms),
        ),
      );
      await _riwayat(
        s.pesananId,
        'siklus_selesai',
        '${m.nama} · ${formatBerat(s.beratG)}',
      );
    });
    await jadwalUlang();
  }

  // ------------------------------------------- atur antrian manual (7.2)

  /// US-612 / SPEC 7.2: naikkan/turunkan order di antrian, hanya di antara
  /// order dengan prioritas efektif yang sama (Q-01).
  Future<void> geserOrder(String pesananId, {required bool naik}) async {
    await _db.transaction(() async {
      final k = await _muat();
      final tersimpan = [
        for (final s in k.siklus)
          if (s.status != StatusSiklus.rencana) s,
      ];
      final darurat = PenjadwalAntrian.orderDarurat(tersimpan);
      final antre = {
        for (final s in k.siklus)
          if (s.status == StatusSiklus.rencana) s.orderId,
      };
      final urut = k.penjadwal.urutkan(k.order, tersimpan);
      final target = urut.where((o) => o.id == pesananId).firstOrNull;
      if (target == null || !antre.contains(pesananId)) {
        throw const GalatValidasi('Order ini tidak sedang menunggu antrian');
      }
      final p = k.penjadwal.prioritasEfektif(target);
      final d = darurat.contains(target.id);
      final grup = [
        for (final o in urut)
          if (antre.contains(o.id) &&
              k.penjadwal.prioritasEfektif(o) == p &&
              darurat.contains(o.id) == d)
            o,
      ];
      final i = grup.indexWhere((o) => o.id == pesananId);
      final j = naik ? i - 1 : i + 1;
      if (j < 0) {
        throw const GalatValidasi(
          'Sudah paling depan di kelasnya. Untuk mempercepat, ganti kelas '
          'order.',
        );
      }
      if (j >= grup.length) {
        throw const GalatValidasi('Sudah paling belakang di kelasnya');
      }
      final kunci = [
        for (final o in grup) o.urutManual ?? o.dibuat.millisecondsSinceEpoch,
      ];
      for (var n = 1; n < kunci.length; n++) {
        if (kunci[n] <= kunci[n - 1]) kunci[n] = kunci[n - 1] + 1;
      }
      final baru = [...grup];
      baru[i] = grup[j];
      baru[j] = grup[i];
      final ms = sekarangMs();
      for (var n = 0; n < baru.length; n++) {
        if (baru[n].urutManual == kunci[n]) continue;
        await (_db.update(
          _db.pesanan,
        )..where((x) => x.id.equals(baru[n].id))).write(
          PesananCompanion(urutManual: Value(kunci[n]), diubahPada: Value(ms)),
        );
      }
      await _riwayat(
        pesananId,
        'antrian_manual',
        naik ? 'Dinaikkan di antrian' : 'Diturunkan di antrian',
      );
    });
    await jadwalUlang();
  }

  /// US-612 / SPEC 7.2: siklus berikutnya order ini hanya di [mesinId];
  /// `null` melepas kunci. Item satuan harus muat di mesin tujuan; cucian
  /// kiloan dipecah ulang sesuai kapasitasnya.
  Future<void> kunciKeMesin(String pesananId, String? mesinId) async {
    await _db.transaction(() async {
      String isi;
      if (mesinId == null) {
        isi = 'Kunci mesin dilepas';
      } else {
        final m = await (_db.select(
          _db.mesin,
        )..where((x) => x.id.equals(mesinId))).getSingle();
        if (m.status != StatusMesin.aktif) {
          throw GalatValidasi(
            '${m.nama} sedang ${StatusMesin.label(m.status)}',
          );
        }
        final item = await (_db.select(
          _db.itemPesanan,
        )..where((i) => i.pesananId.equals(pesananId))).get();
        for (final i in itemMesin(item)) {
          if (i.utuh && i.beratUnitG > m.kapasitasG) {
            throw GalatValidasi(
              'Ada item satuan ${formatBerat(i.beratUnitG)} yang tidak muat '
              'di ${m.nama} (${formatBerat(m.kapasitasG)})',
            );
          }
        }
        isi = 'Dikunci ke ${m.nama}';
      }
      await (_db.update(
        _db.pesanan,
      )..where((x) => x.id.equals(pesananId))).write(
        PesananCompanion(
          kunciMesinId: Value(mesinId),
          diubahPada: Value(sekarangMs()),
        ),
      );
      await _riwayat(pesananId, 'kunci_mesin', isi);
    });
    await jadwalUlang();
  }

  /// US-304 KP2 / US-610: mesin Rusak/Perawatan saat ada siklus berjalan →
  /// siklus dibatalkan dan kembali paling depan antrian.
  ///
  /// Mengembalikan no. nota order yang kunci mesinnya dilepas (SPEC 7.2:
  /// owner diberi tahu).
  Future<List<String>> ubahStatusMesin(String mesinId, String status) async {
    final terkunci = status == StatusMesin.aktif
        ? const <PesananRow>[]
        : await (_db.select(_db.pesanan)..where(
                (o) =>
                    o.kunciMesinId.equals(mesinId) &
                    o.status.isIn(_statusAktif),
              ))
              .get();
    if (![
      StatusMesin.aktif,
      StatusMesin.rusak,
      StatusMesin.perawatan,
    ].contains(status)) {
      throw ArgumentError.value(status, 'status');
    }
    await _db.transaction(() async {
      final m = await (_db.select(
        _db.mesin,
      )..where((x) => x.id.equals(mesinId))).getSingle();
      if (m.status == status) return;
      final ms = sekarangMs();
      if (status != StatusMesin.aktif) {
        final berjalan =
            await (_db.select(_db.siklus)..where(
                  (x) =>
                      x.mesinId.equals(mesinId) & x.status.equals('berjalan'),
                ))
                .get();
        for (final s in berjalan) {
          await (_db.update(_db.siklus)..where((x) => x.id.equals(s.id))).write(
            SiklusCompanion(
              status: Value(StatusSiklus.dibatalkan.kode),
              posisiDarurat: const Value(true),
              diubahPada: Value(ms),
            ),
          );
          await _riwayat(
            s.pesananId,
            'siklus_batal',
            '${m.nama} ${StatusMesin.label(status)} · '
                '${formatBerat(s.beratG)} kembali ke antrian terdepan',
          );
        }
      }
      await (_db.update(_db.mesin)..where((x) => x.id.equals(mesinId))).write(
        MesinCompanion(status: Value(status), diubahPada: Value(ms)),
      );
    });
    await jadwalUlang();
    return [for (final o in terkunci) o.noNota];
  }

  // ------------------------------------------------------- notifikasi

  /// Keadaan mesin untuk [RencanaNotifikasi] (US-611, US-614).
  Future<List<MesinNotif>> keadaanNotifikasi() async {
    final mesin = await (_db.select(
      _db.mesin,
    )..where((m) => m.status.equals(StatusMesin.nonaktif).not())).get();
    final siklus = await (_db.select(
      _db.siklus,
    )..where((s) => s.mesinId.isIn([for (final m in mesin) m.id]))).get();
    final pesanan = await (_db.select(
      _db.pesanan,
    )..where((o) => o.status.isIn(_statusAktif))).get();
    final byId = {for (final o in pesanan) o.id: o};
    return [
      for (final m in mesin)
        () {
          SiklusNotif? berjalan;
          DateTime? antrian;
          int? kosong = m.status == StatusMesin.aktif ? m.diubahPada : null;
          int? orderTertua;
          for (final s in siklus) {
            if (s.mesinId != m.id) continue;
            final o = byId[s.pesananId];
            switch (s.status) {
              case 'berjalan':
                if (o != null && s.mulaiAktualPada != null) {
                  berjalan = SiklusNotif(
                    id: s.id,
                    mulai: _dt(s.mulaiAktualPada)!,
                    namaPelanggan: o.namaPelangganSnapshot,
                    noNota: o.noNota,
                  );
                }
              case 'rencana':
                if (o == null) break;
                final t = _dt(s.mulaiRencanaPada);
                if (t != null && (antrian == null || t.isBefore(antrian))) {
                  antrian = t;
                }
                if (orderTertua == null || o.dibuatPada < orderTertua) {
                  orderTertua = o.dibuatPada;
                }
              case 'selesai':
                final t = s.selesaiAktualPada;
                if (t != null && (kosong == null || t > kosong)) kosong = t;
            }
          }
          if (orderTertua != null && (kosong == null || orderTertua > kosong)) {
            kosong = orderTertua;
          }
          return MesinNotif(
            id: m.id,
            nama: m.nama,
            aktif: m.status == StatusMesin.aktif,
            durasiMenit: m.durasiSiklusMenit,
            berjalan: berjalan,
            antrianMulai: antrian,
            kosongSejak: _dt(kosong),
          );
        }(),
    ];
  }

  Future<void> _riwayat(String pesananId, String jenis, String isi) => _db
      .into(_db.riwayatPesanan)
      .insert(
        RiwayatPesananCompanion.insert(
          pesananId: pesananId,
          terjadiPada: sekarangMs(),
          jenis: jenis,
          sesudah: Value(isi),
        ),
      );

  // ----------------------------------------------------------------- baca

  Stream<T> _pantau<T>(
    Future<T> Function() muat,
    Set<TableInfo<Table, Object?>> t,
  ) async* {
    yield await muat();
    await for (final _ in _db.tableUpdates(TableUpdateQuery.onAllTables(t))) {
      yield await muat();
    }
  }

  /// Tab Mesin: kartu per mesin (berjalan + antrian Rencana).
  Stream<PapanMesin> pantauPapan() =>
      _pantau(_muatPapan, {_db.siklus, _db.mesin, _db.pesanan});

  Future<PapanMesin> _muatPapan() async {
    final mesin =
        await (_db.select(_db.mesin)
              ..where((m) => m.status.equals(StatusMesin.nonaktif).not())
              ..orderBy([(m) => OrderingTerm(expression: m.urutan)]))
            .get();
    final siklus =
        await (_db.select(_db.siklus)
              ..where((s) => s.status.isIn(['rencana', 'berjalan']))
              ..orderBy([
                (s) => OrderingTerm(expression: s.mulaiRencanaPada),
                (s) => OrderingTerm(expression: s.mulaiAktualPada),
              ]))
            .get();
    final pesanan = await (_db.select(
      _db.pesanan,
    )..where((o) => o.status.isIn(_statusAktif))).get();
    final byId = {for (final o in pesanan) o.id: o};
    final kartu = <KartuMesin>[];
    for (final m in mesin) {
      SiklusTampil? berjalan;
      final rencana = <SiklusTampil>[];
      for (final s in siklus) {
        if (s.mesinId != m.id) continue;
        final o = byId[s.pesananId];
        if (o == null) continue;
        if (s.status == 'berjalan') {
          berjalan = SiklusTampil(s, o);
        } else {
          rencana.add(SiklusTampil(s, o));
        }
      }
      kartu.add(KartuMesin(mesin: m, berjalan: berjalan, rencana: rencana));
    }
    final punyaSiklus = {for (final s in siklus) s.pesananId};
    return PapanMesin(
      kartu: kartu,
      belumTerjadwal: [
        for (final o in pesanan)
          if (o.status == 'antri' && !punyaSiklus.contains(o.id)) o,
      ]..sort((a, b) => a.dibuatPada.compareTo(b.dibuatPada)),
      berisiko: pesanan.where((o) => o.berisikoTerlambat).length,
    );
  }

  /// Siklus sebuah order (detail order).
  Stream<List<SiklusRow>> pantauSiklusOrder(String pesananId) =>
      (_db.select(_db.siklus)
            ..where(
              (s) =>
                  s.pesananId.equals(pesananId) &
                  s.status.equals('dibatalkan').not(),
            )
            ..orderBy([
              (s) => OrderingTerm(expression: s.mulaiAktualPada),
              (s) => OrderingTerm(expression: s.mulaiRencanaPada),
            ]))
          .watch();

  /// US-613: kapasitas [jumlahHari] hari mulai [dari] (KP1 hari ini, KP2
  /// 7 hari ke depan).
  Stream<List<KapasitasHari>> pantauKapasitas(DateTime dari, int jumlahHari) =>
      _pantau(() => kapasitas(dari, jumlahHari), {
        _db.siklus,
        _db.mesin,
        _db.pengaturan,
        _db.jamOperasional,
        _db.hariLibur,
      });

  Future<List<KapasitasHari>> kapasitas(DateTime dari, int jumlahHari) async {
    final awal = DateTime(dari.year, dari.month, dari.day);
    final akhir = DateTime(awal.year, awal.month, awal.day + jumlahHari);
    final a = awal.millisecondsSinceEpoch;
    final b = akhir.millisecondsSinceEpoch - 1;
    final p = await _db.select(_db.pengaturan).getSingle();
    final penjadwal = PenjadwalAntrian(
      kalender: await bacaKalender(_db),
      aturanJamTutup: PengaturanJamTutup(
        aturan: AturanJamTutup.dariKode(p.aturanJamTutup),
        toleransiMenit: p.toleransiMenit,
      ),
      prioritasTerendah: 1,
    );
    final mesin = [
      for (final m in await _db.select(_db.mesin).get()) mesinDariRow(m),
    ];
    final siklus = [
      for (final s
          in await (_db.select(_db.siklus)..where(
                (s) =>
                    s.mulaiRencanaPada.isBetweenValues(a, b) |
                    s.mulaiAktualPada.isBetweenValues(a, b),
              ))
              .get())
        siklusDariRow(s),
    ];
    return [
      for (var i = 0; i < jumlahHari; i++)
        () {
          final hari = DateTime(awal.year, awal.month, awal.day + i);
          final k = penjadwal.kapasitasHarian(
            hari: hari,
            mesin: mesin,
            siklus: siklus,
          );
          return KapasitasHari(hari, k.kuota, k.terpakai);
        }(),
    ];
  }
}

class _Konteks {
  const _Konteks({
    required this.penjadwal,
    required this.horizonHari,
    required this.mesinRows,
    required this.mesin,
    required this.pesanan,
    required this.order,
    required this.siklusRows,
    required this.siklus,
  });
  final PenjadwalAntrian penjadwal;
  final int horizonHari;
  final List<MesinRow> mesinRows;
  final List<MesinCuci> mesin;
  final List<PesananRow> pesanan;
  final List<OrderAntrian> order;
  final List<SiklusRow> siklusRows;
  final List<SiklusAntrian> siklus;
}

DateTime? _dt(int? ms) =>
    ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
