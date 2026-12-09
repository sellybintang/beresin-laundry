import 'package:beresin_laundry/domain/antrian/penjadwal_antrian.dart';
import 'package:beresin_laundry/domain/kalender/aturan_jam_tutup.dart';
import 'package:beresin_laundry/domain/kalender/jam_buka.dart';
import 'package:beresin_laundry/domain/kalender/kalender_operasional.dart';

/// Setup SPEC-Antrian 9.1. H = Senin, 11 Januari 2027.
DateTime h(int hariKe, int jam, [int menit = 0]) =>
    DateTime(2027, 1, 11 + hariKe, jam, menit);

final kalenderS0 = KalenderOperasional.setiapHari(JamBuka.bawaan);

const mesinA = MesinCuci(
  id: 'A',
  nama: 'A',
  urutan: 1,
  kapasitasG: 8000,
  durasiMenit: 50,
);
const mesinB = MesinCuci(
  id: 'B',
  nama: 'B',
  urutan: 2,
  kapasitasG: 8000,
  durasiMenit: 50,
);
const mesinC = MesinCuci(
  id: 'C',
  nama: 'C',
  urutan: 3,
  kapasitasG: 10000,
  durasiMenit: 60,
);

const s0 = [mesinA, mesinB, mesinC];
const s1 = [mesinA];

/// Kelas bawaan S0: (prioritas, janji jam, boleh menyalip).
enum Kelas {
  kilat(1, 6, true, 120),
  express(2, 24, true, 180),
  reguler(3, 48, false, 480);

  const Kelas(
    this.prioritas,
    this.janjiJam,
    this.menyalip,
    this.pascaCuciSetrika,
  );
  final int prioritas;
  final int janjiJam;
  final bool menyalip;

  /// Durasi pasca-cuci Cuci Setrika (menit).
  final int pascaCuciSetrika;
}

/// Simulasi kejadian di laundry: order masuk, owner menekan Mulai/Selesai,
/// mesin rusak. Setiap kejadian memicu hitung ulang (SPEC 5.1), sama seperti
/// yang dilakukan repository di aplikasi.
class Simulasi {
  Simulasi({
    required List<MesinCuci> mesin,
    KalenderOperasional? kalender,
    PengaturanJamTutup aturan = const PengaturanJamTutup(),
    int horizonHari = 60,
  }) : mesin = [...mesin],
       penjadwal = PenjadwalAntrian(
         kalender: kalender ?? kalenderS0,
         aturanJamTutup: aturan,
         horizonHari: horizonHari,
         prioritasTerendah: 3,
       );

  final List<MesinCuci> mesin;
  final PenjadwalAntrian penjadwal;
  final order = <OrderAntrian>[];
  final siklus = <SiklusAntrian>[];
  HasilJadwal? hasil;
  var _noSiklus = 0;

  DateTime get sekarang => hasil!.sekarang;

  HasilJadwal jadwal(DateTime t) => hasil = penjadwal.jadwalkan(
    mesin: mesin,
    order: order,
    siklus: siklus,
    sekarang: t,
  );

  /// Order baru Cuci Setrika (kiloan, pakai mesin) disimpan pada [t].
  /// Estimasi nota = estimasi terkini saat disimpan (SPEC 6).
  EstimasiOrder orderKiloan(
    String no,
    DateTime t,
    Kelas k,
    int beratG, {
    bool menyalip = true,
    List<ItemMesin> satuan = const [],
    int? pascaCuciMenit,
  }) => simpan(
    OrderAntrian(
      id: no,
      noNota: no,
      dibuat: t,
      prioritas: k.prioritas,
      bolehMenyalip: k.menyalip && menyalip,
      janjiJam: k.janjiJam,
      pascaCuciMenit: pascaCuciMenit ?? k.pascaCuciSetrika,
      item: [
        if (beratG > 0) ItemMesin.dapatDibagi(kunci: 'kiloan', beratG: beratG),
        ...satuan,
      ],
    ),
  );

  EstimasiOrder simpan(OrderAntrian o) {
    jadwal(o.dibuat);
    order.add(o);
    final e = jadwal(o.dibuat).estimasi[o.id]!;
    order[order.length - 1] = _denganNota(o, e.estimasiTerkini);
    jadwal(o.dibuat);
    return e;
  }

  /// Pratinjau order tanpa menyimpan (US-607).
  EstimasiOrder pratinjau(OrderAntrian o) => penjadwal
      .jadwalkan(
        mesin: mesin,
        order: [...order, o],
        siklus: siklus,
        sekarang: o.dibuat,
      )
      .estimasi[o.id]!;

  void batalOrder(String id, DateTime t) {
    order.removeWhere((o) => o.id == id);
    jadwal(t);
  }

  EstimasiOrder estimasi(String id) => hasil!.estimasi[id]!;

  List<SiklusAntrian> rencana(String orderId) => hasil!.rencanaOrder(orderId);

  /// Owner menekan **Mulai** pada siklus Rencana [s] di waktu [t].
  SiklusAntrian mulai(SiklusAntrian s, DateTime t) {
    final b = SiklusAntrian(
      id: 's${++_noSiklus}',
      orderId: s.orderId,
      mesinId: s.mesinId,
      status: StatusSiklus.berjalan,
      isi: s.isi,
      mulai: t,
    );
    siklus.add(b);
    jadwal(t);
    return b;
  }

  /// Owner menekan **Selesai**.
  void selesai(SiklusAntrian s, DateTime t) {
    final i = siklus.indexWhere((x) => x.id == s.id);
    siklus[i] = s.salin(status: StatusSiklus.selesai, selesai: t);
    jadwal(t);
  }

  /// Mesin ditandai Rusak (SPEC 7.1): siklus berjalan di mesin itu
  /// dibatalkan dan kembali paling depan.
  void mesinRusak(String id, DateTime t) {
    final i = mesin.indexWhere((m) => m.id == id);
    mesin[i] = mesin[i].denganAktif(false);
    for (var j = 0; j < siklus.length; j++) {
      final s = siklus[j];
      if (s.mesinId == id && s.status == StatusSiklus.berjalan) {
        siklus[j] = s.salin(
          status: StatusSiklus.dibatalkan,
          posisiDarurat: true,
          dibatalkanPada: t,
        );
      }
    }
    jadwal(t);
  }

  /// Owner menekan Mulai & Selesai **tepat waktu** sampai [t].
  void majuKe(DateTime t) {
    jadwal(hasil?.sekarang ?? t);
    for (var putaran = 0; putaran < 100000; putaran++) {
      DateTime? akhirBerjalan;
      SiklusAntrian? berjalan;
      for (final s in siklus) {
        if (s.status != StatusSiklus.berjalan) continue;
        final m = mesin.firstWhere((x) => x.id == s.mesinId);
        final akhir = s.mulai!.add(Duration(minutes: m.durasiMenit));
        if (akhirBerjalan == null || akhir.isBefore(akhirBerjalan)) {
          akhirBerjalan = akhir;
          berjalan = s;
        }
      }
      SiklusAntrian? rencana;
      for (final s in hasil!.rencana) {
        final sibuk = siklus.any(
          (x) => x.mesinId == s.mesinId && x.status == StatusSiklus.berjalan,
        );
        if (sibuk) continue;
        if (rencana == null || s.mulai!.isBefore(rencana.mulai!)) rencana = s;
      }
      final tSelesai = akhirBerjalan;
      final tMulai = rencana?.mulai;
      if (tSelesai != null &&
          !tSelesai.isAfter(t) &&
          (tMulai == null || !tSelesai.isAfter(tMulai))) {
        selesai(berjalan!, tSelesai);
      } else if (tMulai != null && !tMulai.isAfter(t)) {
        mulai(rencana!, tMulai);
      } else {
        break;
      }
    }
    jadwal(t);
  }

  static OrderAntrian _denganNota(OrderAntrian o, DateTime nota) =>
      OrderAntrian(
        id: o.id,
        noNota: o.noNota,
        dibuat: o.dibuat,
        prioritas: o.prioritas,
        bolehMenyalip: o.bolehMenyalip,
        janjiJam: o.janjiJam,
        pascaCuciMenit: o.pascaCuciMenit,
        item: o.item,
        estimasiNota: nota,
        urutManual: o.urutManual,
        kunciMesinId: o.kunciMesinId,
        bolehDijadwalkan: o.bolehDijadwalkan,
      );
}
