import 'package:beresin_laundry/domain/antrian/penjadwal_antrian.dart';
import 'package:beresin_laundry/domain/kalender/aturan_jam_tutup.dart';
import 'package:beresin_laundry/domain/kalender/jam_buka.dart';
import 'package:beresin_laundry/domain/kalender/kalender_operasional.dart';
import 'package:beresin_laundry/domain/notifikasi/rencana_notifikasi.dart';
import 'package:flutter_test/flutter_test.dart';

import 'simulasi.dart';

/// SPEC-Antrian bagian 9: kasus uji TC-01..TC-25 dengan angka yang sama
/// persis (WAJIB lulus). Waktu ditulis h(hariKe, jam, menit) dengan
/// H = Senin 11 Januari 2027.
void main() {
  /// Ringkas siklus: `mesin mulai–selesai berat`, mis. `A 08.10–09.00 8000`.
  String r(SiklusAntrian s) =>
      '${s.mesinId} ${_jm(s.mulai!)}–${_jm(s.selesai!)} ${s.beratG}';

  group('TC-01 Contoh 1 BRD (antrian lancar)', () {
    late Simulasi sim;
    late EstimasiOrder e1, e2, e3, e4;
    late List<String> rencana1, rencana2, rencana4Awal;

    setUpAll(() {
      sim = Simulasi(mesin: s0);
      e1 = sim.orderKiloan('#1', h(0, 8, 10), Kelas.reguler, 12000);
      rencana1 = sim.rencana('#1').map(r).toList();
      sim.majuKe(h(0, 8, 20));
      e2 = sim.orderKiloan('#2', h(0, 8, 20), Kelas.reguler, 9000);
      rencana2 = sim.rencana('#2').map(r).toList();
      sim.majuKe(h(0, 8, 30));
      e3 = sim.orderKiloan('#3', h(0, 8, 30), Kelas.reguler, 5000);
      sim.majuKe(h(0, 8, 40));
      e4 = sim.orderKiloan('#4', h(0, 8, 40), Kelas.express, 6000);
      rencana4Awal = sim.rencana('#4').map(r).toList();
    });

    test('#1: A 08.10–09.00 (8 kg), B 08.10–09.00 (4 kg)', () {
      expect(rencana1, ['A 08.10–09.00 8000', 'B 08.10–09.00 4000']);
    });
    test('#1: antrian H 17.00, nota Rab 13 Jan 08.10', () {
      expect(e1.estimasiAntrian, h(0, 17));
      expect(e1.estimasiJanji, DateTime(2027, 1, 13, 8, 10));
      expect(e1.estimasiTerkini, DateTime(2027, 1, 13, 8, 10));
    });
    test('#2: C 08.20–09.20, nota Rab 08.20', () {
      expect(rencana2, ['C 08.20–09.20 9000']);
      expect(e2.estimasiTerkini, DateTime(2027, 1, 13, 8, 20));
    });
    test(
      '#4 Express: A 09.00–09.50, antrian H 12.50, nota Sel 12 Jan 08.40',
      () {
        expect(rencana4Awal, ['A 09.00–09.50 6000']);
        expect(e4.estimasiAntrian, h(0, 12, 50));
        expect(e4.estimasiTerkini, DateTime(2027, 1, 12, 8, 40));
      },
    );
    test('#3 setelah hitung ulang: B 09.00–09.50, antrian H 17.50, '
        'nota Rab 08.30 (tidak berubah)', () {
      expect(sim.rencana('#3').map(r), ['B 09.00–09.50 5000']);
      expect(sim.estimasi('#3').estimasiAntrian, h(0, 17, 50));
      expect(e3.estimasiTerkini, DateTime(2027, 1, 13, 8, 30));
      expect(
        sim.order.firstWhere((o) => o.id == '#3').estimasiNota,
        DateTime(2027, 1, 13, 8, 30),
      );
      expect(sim.estimasi('#3').berisikoTerlambat, isFalse);
    });
    test('no. antrian mengikuti prioritas: #4 sebelum #3', () {
      expect(sim.estimasi('#4').noAntrian, 1);
      expect(sim.estimasi('#3').noAntrian, 2);
      expect(sim.estimasi('#1').noAntrian, isNull);
      expect(sim.estimasi('#1').sedangDicuci, isTrue);
    });
  });

  group('TC-02 Contoh 2 BRD (antrian penuh)', () {
    late Simulasi sim;
    late EstimasiOrder e50;

    setUpAll(() {
      sim = Simulasi(mesin: s0);
      // Antrian disiapkan: order besar (A, B 27 siklus × 8 kg, C 22 × 10 kg
      // = 652 kg) membuat mesin pertama kosong pada H+2 13.00.
      sim.orderKiloan('#49', h(0, 14), Kelas.reguler, 652000);
      e50 = sim.orderKiloan('#50', h(0, 15), Kelas.reguler, 7000);
    });

    test('mesin pertama kosong pada H+2 13.00', () {
      final akhir = sim
          .rencana('#49')
          .map((s) => s.selesai!)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      expect(akhir, h(2, 13));
    });
    test('#50: siklus H+2 13.00–13.50', () {
      expect(sim.rencana('#50').map(r), ['A 13.00–13.50 7000']);
      expect(sim.rencana('#50').single.mulai, h(2, 13));
    });
    test('antrian = 13.50 + 8 jam operasional → H+3 09.50', () {
      expect(e50.estimasiAntrian, h(3, 9, 50));
    });
    test('janji H+2 15.00; nota H+3 09.50; peringatan antrian penuh', () {
      expect(e50.estimasiJanji, h(2, 15));
      expect(e50.estimasiTerkini, h(3, 9, 50));
      expect(e50.antrianPenuh, isTrue);
    });
  });

  test('TC-03 pemecahan mesin berbeda kapasitas: 20 kg → A 8, B 8, C 4', () {
    final sim = Simulasi(mesin: s0);
    final e = sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 20000);
    expect(sim.rencana('#1').map(r), [
      'A 08.00–08.50 8000',
      'B 08.00–08.50 8000',
      'C 08.00–09.00 4000',
    ]);
    expect(e.estimasiAntrian, h(0, 17));
  });

  group('TC-04 / TC-05 / TC-06 menyalip', () {
    Simulasi siapkan({
      required bool expressMenyalip,
      Kelas k3 = Kelas.express,
    }) {
      final sim = Simulasi(mesin: s1);
      sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
      sim.majuKe(h(0, 8, 5));
      sim.orderKiloan('#2', h(0, 8, 5), Kelas.reguler, 8000);
      sim.majuKe(h(0, 8, 10));
      sim.orderKiloan('#3', h(0, 8, 10), k3, 8000, menyalip: expressMenyalip);
      return sim;
    }

    test('TC-04 Express menyalip: #3 08.50–09.40; #2 09.40–10.30', () {
      final sim = siapkan(expressMenyalip: true);
      expect(sim.rencana('#3').map(r), ['A 08.50–09.40 8000']);
      expect(sim.rencana('#2').map(r), ['A 09.40–10.30 8000']);
    });

    test(
      'TC-05 Express tidak boleh menyalip: #2 08.50–09.40; #3 09.40–10.30',
      () {
        final sim = siapkan(expressMenyalip: false);
        expect(sim.rencana('#2').map(r), ['A 08.50–09.40 8000']);
        expect(sim.rencana('#3').map(r), ['A 09.40–10.30 8000']);
      },
    );

    test('TC-06 siklus berjalan tidak disela: #1 tetap 08.00–08.50; '
        '#2 Kilat 08.50–09.40', () {
      final sim = Simulasi(mesin: s1);
      sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
      sim.majuKe(h(0, 8, 10));
      sim.orderKiloan('#2', h(0, 8, 10), Kelas.kilat, 8000);
      final berjalan = sim.siklus.single;
      expect(berjalan.orderId, '#1');
      expect(berjalan.status, StatusSiklus.berjalan);
      expect(berjalan.mulai, h(0, 8));
      expect(sim.estimasi('#1').selesaiCuci, h(0, 8, 50));
      expect(sim.rencana('#2').map(r), ['A 08.50–09.40 8000']);
    });
  });

  group('TC-07..TC-10 jam tutup', () {
    test('TC-07 harus selesai: 19.15 → siklus H+1 08.00–08.50', () {
      final sim = Simulasi(
        mesin: s1,
        aturan: const PengaturanJamTutup(aturan: AturanJamTutup.harusSelesai),
      );
      sim.orderKiloan('#1', h(0, 19, 15), Kelas.reguler, 8000);
      expect(sim.rencana('#1').single.mulai, h(1, 8));
      expect(sim.rencana('#1').map(r), ['A 08.00–08.50 8000']);
    });

    test('TC-08 toleransi 30: siklus H 19.15–20.05; antrian H+1 16.00; '
        'nota H+2 19.15', () {
      final sim = Simulasi(mesin: s1);
      final e = sim.orderKiloan('#1', h(0, 19, 15), Kelas.reguler, 8000);
      expect(sim.rencana('#1').single.mulai, h(0, 19, 15));
      expect(sim.rencana('#1').single.selesai, h(0, 20, 5));
      expect(e.estimasiAntrian, h(1, 16));
      expect(e.estimasiJanji, h(2, 19, 15));
      expect(e.estimasiTerkini, h(2, 19, 15));
    });

    test('TC-09 toleransi terlampaui: 19.45 → siklus H+1 08.00–08.50', () {
      final sim = Simulasi(mesin: s1);
      sim.orderKiloan('#1', h(0, 19, 45), Kelas.reguler, 8000);
      expect(sim.rencana('#1').single.mulai, h(1, 8));
      expect(sim.rencana('#1').single.selesai, h(1, 8, 50));
    });

    test('TC-10 bebas: siklus H 19.45–20.35', () {
      final sim = Simulasi(
        mesin: s1,
        aturan: const PengaturanJamTutup(aturan: AturanJamTutup.bebas),
      );
      sim.orderKiloan('#1', h(0, 19, 45), Kelas.reguler, 8000);
      expect(sim.rencana('#1').single.mulai, h(0, 19, 45));
      expect(sim.rencana('#1').single.selesai, h(0, 20, 35));
    });
  });

  test('TC-11 janji melewati hari libur: Sab 16 Jan 10.00 → nota Sel 19 Jan '
      '10.00', () {
    final minggu = KalenderOperasional(
      jamPerHari: {
        for (var d = 1; d <= 7; d++)
          d: d == DateTime.sunday ? const JamBuka.libur() : JamBuka.bawaan,
      },
    );
    final sim = Simulasi(mesin: s0, kalender: minggu);
    final sab = DateTime(2027, 1, 16, 10);
    final e = sim.orderKiloan('#1', sab, Kelas.reguler, 3000);
    expect(sim.rencana('#1').single.mulai, sab);
    expect(sim.rencana('#1').single.selesai, DateTime(2027, 1, 16, 10, 50));
    expect(e.estimasiAntrian, DateTime(2027, 1, 16, 18, 50));
    expect(e.estimasiJanji, DateTime(2027, 1, 19, 10));
    expect(e.estimasiTerkini, DateTime(2027, 1, 19, 10));
  });

  test('TC-12 janji jatuh saat tutup: Kilat 16.00 → antrian H 18.50, '
      'nota H+1 08.00', () {
    final sim = Simulasi(mesin: s0);
    final e = sim.orderKiloan('#1', h(0, 16), Kelas.kilat, 3000);
    expect(sim.rencana('#1').map(r), ['A 16.00–16.50 3000']);
    expect(e.estimasiAntrian, h(0, 18, 50));
    expect(e.estimasiJanji, h(1, 8));
    expect(e.estimasiTerkini, h(1, 8));
  });

  test('TC-13 item satuan tidak terbagi: 2 bed cover (5 kg) + 4 kg', () {
    final sim = Simulasi(mesin: s0);
    sim.orderKiloan(
      '#1',
      h(0, 8),
      Kelas.reguler,
      4000,
      satuan: const [
        ItemMesin.utuh(kunci: 'bedcover', bobotG: 5000, jumlahUnit: 2),
      ],
    );
    final rr = sim.rencana('#1');
    expect(rr.map(r), ['A 08.00–08.50 8000', 'B 08.00–08.50 6000']);
    expect(rr[0].isi, const [
      IsiSiklus(kunci: 'bedcover', beratG: 5000, utuh: true),
      IsiSiklus(kunci: 'kiloan', beratG: 3000, utuh: false),
    ]);
    expect(rr[1].isi, const [
      IsiSiklus(kunci: 'bedcover', beratG: 5000, utuh: true),
      IsiSiklus(kunci: 'kiloan', beratG: 1000, utuh: false),
    ]);
  });

  test('TC-14 item melebihi kapasitas: ditolak dengan pesan kapasitas', () {
    expect(
      PenjadwalAntrian.validasiKapasitas(
        namaItem: 'Karpet besar',
        bobotG: 9000,
        kapasitasTerbesarG: mesinA.kapasitasG,
      ),
      'Karpet besar (9 kg) melebihi kapasitas mesin terbesar (8 kg).',
    );
    expect(
      PenjadwalAntrian.validasiKapasitas(
        namaItem: 'Bed cover',
        bobotG: 8000,
        kapasitasTerbesarG: 8000,
      ),
      isNull,
    );
  });

  test('TC-15 order tanpa mesin: Setrika Saja 10.00 → antrian H 16.00, '
      'nota H+2 10.00', () {
    final sim = Simulasi(mesin: s0);
    final e = sim.orderKiloan(
      '#1',
      h(0, 10),
      Kelas.reguler,
      0,
      pascaCuciMenit: 360,
    );
    expect(sim.rencana('#1'), isEmpty);
    expect(e.noAntrian, isNull);
    expect(e.estimasiAntrian, h(0, 16));
    expect(e.estimasiJanji, h(2, 10));
    expect(e.estimasiTerkini, h(2, 10));
    expect(e.berisikoTerlambat, isFalse);
  });

  test('TC-16 owner terlambat menekan Mulai: hitung ulang 08.20 → '
      '#1 08.20–09.10, #2 09.10–10.00', () {
    final sim = Simulasi(mesin: s1);
    sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
    sim.orderKiloan('#2', h(0, 8), Kelas.reguler, 8000);
    expect(sim.rencana('#1').map(r), ['A 08.00–08.50 8000']);
    expect(sim.rencana('#2').map(r), ['A 08.50–09.40 8000']);
    sim.jadwal(h(0, 8, 20));
    expect(sim.rencana('#1').map(r), ['A 08.20–09.10 8000']);
    expect(sim.rencana('#2').map(r), ['A 09.10–10.00 8000']);
  });

  test('TC-17 siklus lewat waktu belum ditekan Selesai: A kosong 09.05, '
      '#2 09.05–09.55', () {
    final sim = Simulasi(mesin: s1);
    sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
    sim.mulai(sim.rencana('#1').single, h(0, 8));
    sim.orderKiloan('#2', h(0, 8, 5), Kelas.reguler, 8000);
    sim.jadwal(h(0, 9, 5));
    expect(sim.rencana('#2').map(r), ['A 09.05–09.55 8000']);
  });

  test('TC-18 mesin rusak di tengah siklus: #1 kembali paling depan, '
      'C 08.30–09.30', () {
    final sim = Simulasi(mesin: s0);
    sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
    sim.orderKiloan('#2', h(0, 8), Kelas.reguler, 8000);
    expect(sim.rencana('#1').single.mesinId, 'A');
    expect(sim.rencana('#2').map(r), ['B 08.00–08.50 8000']);
    sim.majuKe(h(0, 8, 30));
    // Order Reguler lain menunggu, tetapi #1 tetap paling depan.
    sim.orderKiloan('#3', h(0, 8, 30), Kelas.express, 8000);
    sim.mesinRusak('A', h(0, 8, 30));
    final batal = sim.siklus.firstWhere((s) => s.orderId == '#1');
    expect(batal.status, StatusSiklus.dibatalkan);
    expect(batal.posisiDarurat, isTrue);
    expect(sim.rencana('#1').map(r), ['C 08.30–09.30 8000']);
    expect(sim.estimasi('#1').noAntrian, 1);
    expect(sim.rencana('#3').map(r), ['B 08.50–09.40 8000']);
  });

  group('TC-19 Berisiko Terlambat', () {
    test(
      'Kilat mendorong #1 melewati nota → bertanda; Kilat batal → hilang',
      () {
        final sim = Simulasi(mesin: s1);
        final e1 = sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
        expect(e1.estimasiTerkini, h(2, 8));
        sim.orderKiloan('#K', h(0, 8, 1), Kelas.kilat, 240000);
        final berisiko = sim.estimasi('#1');
        expect(berisiko.estimasiTerkini.isAfter(h(2, 8)), isTrue);
        expect(berisiko.berisikoTerlambat, isTrue);
        expect(
          sim.order.firstWhere((o) => o.id == '#1').estimasiNota,
          h(2, 8),
          reason: 'nota tidak berubah',
        );
        sim.batalOrder('#K', h(0, 8, 2));
        expect(sim.estimasi('#1').berisikoTerlambat, isFalse);
      },
    );
  });

  test('TC-20 tidak ada mesin aktif: nota = janji H+2 10.00, '
      'Berisiko Terlambat', () {
    final sim = Simulasi(mesin: [for (final m in s0) m.denganAktif(false)]);
    final o = OrderAntrian(
      id: '#1',
      noNota: '#1',
      dibuat: h(0, 10),
      prioritas: 3,
      bolehMenyalip: false,
      janjiJam: 48,
      pascaCuciMenit: 480,
      item: const [ItemMesin.dapatDibagi(kunci: 'kiloan', beratG: 5000)],
    );
    final p = sim.pratinjau(o);
    expect(p.tidakAdaMesin, isTrue);
    expect(p.estimasiTerkini, h(2, 10));
    final e = sim.simpan(o);
    expect(e.estimasiTerkini, h(2, 10));
    expect(sim.estimasi('#1').berisikoTerlambat, isTrue);
  });

  group('TC-21 kuota harian S0 (buka 720 menit)', () {
    final hari = h(0, 0);
    for (final (aturan, total) in [
      (const PengaturanJamTutup(aturan: AturanJamTutup.harusSelesai), 40),
      (const PengaturanJamTutup(), 42),
      (const PengaturanJamTutup(aturan: AturanJamTutup.bebas), 42),
    ]) {
      test('${aturan.aturan.name} → $total', () {
        final p = PenjadwalAntrian(
          kalender: kalenderS0,
          aturanJamTutup: aturan,
          prioritasTerendah: 3,
        );
        final k = p.kapasitasHarian(hari: hari, mesin: s0, siklus: const []);
        expect(k.kuota, total);
        expect(k.terpakai, 0);
      });
    }

    test(
      'terpakai = siklus Rencana, Berjalan, Selesai yang mulai hari itu',
      () {
        final sim = Simulasi(mesin: s0);
        sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 20000);
        sim.majuKe(h(0, 8, 55)); // A & B selesai, C masih berjalan
        sim.orderKiloan('#2', h(0, 8, 55), Kelas.reguler, 16000);
        final k = sim.penjadwal.kapasitasHarian(
          hari: h(0, 0),
          mesin: sim.mesin,
          siklus: [...sim.siklus, ...sim.hasil!.rencana],
        );
        expect(k.terpakai, 5);
        expect(k.kuota, 42);
      },
    );
  });

  test(
    'TC-22 kinerja: 200 siklus Rencana, 3 mesin → hitung ulang ≤ 1 detik',
    () {
      final sim = Simulasi(mesin: s0);
      for (var i = 0; i < 200; i++) {
        sim.order.add(
          OrderAntrian(
            id: 'o$i',
            noNota: 'N${i.toString().padLeft(4, '0')}',
            dibuat: h(0, 8).add(Duration(minutes: i)),
            prioritas: i % 5 == 0 ? 2 : 3,
            bolehMenyalip: i % 5 == 0,
            janjiJam: i % 5 == 0 ? 24 : 48,
            pascaCuciMenit: 480,
            item: const [ItemMesin.dapatDibagi(kunci: 'kiloan', beratG: 7500)],
          ),
        );
      }
      final w = Stopwatch()..start();
      final hasil = sim.jadwal(h(0, 10));
      w.stop();
      expect(hasil.rencana.length, 200);
      expect(w.elapsedMilliseconds, lessThanOrEqualTo(1000));
    },
  );

  test('TC-23 hasil selalu sama: data sama dijadwalkan 2× → identik', () {
    final sim = Simulasi(mesin: s0);
    sim.orderKiloan('#1', h(0, 8, 10), Kelas.reguler, 12000);
    sim.majuKe(h(0, 8, 20));
    sim.orderKiloan('#2', h(0, 8, 20), Kelas.express, 9000);
    sim.orderKiloan('#3', h(0, 8, 20), Kelas.reguler, 25000);
    final a = sim.jadwal(h(0, 9));
    final b = sim.jadwal(h(0, 9));
    expect(b.rencana, a.rencana);
    expect(
      [for (final e in b.estimasi.values) (e.orderId, e.estimasiTerkini)],
      [for (final e in a.estimasi.values) (e.orderId, e.estimasiTerkini)],
    );
  });

  test('TC-24 horizon 7 hari: "Antrian melebihi 7 hari", nota = janji', () {
    final sim = Simulasi(mesin: s1, horizonHari: 7);
    // Antrian penuh sampai H+8 (9 hari × 15 siklus × 8 kg).
    sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 1080000);
    final o = OrderAntrian(
      id: '#2',
      noNota: '#2',
      dibuat: h(0, 9),
      prioritas: 3,
      bolehMenyalip: false,
      janjiJam: 48,
      pascaCuciMenit: 480,
      item: const [ItemMesin.dapatDibagi(kunci: 'kiloan', beratG: 5000)],
    );
    final p = sim.pratinjau(o);
    expect(p.melebihiHorizon, isTrue);
    expect(p.estimasiTerkini, p.estimasiJanji);
    expect(p.estimasiTerkini, h(2, 9));
  });

  test('TC-25 pengingat siklus lewat waktu muncul 09.00 (±1 menit)', () {
    // S1. #1 berjalan 08.00–08.50, belum ditekan Selesai.
    final sim = Simulasi(mesin: s1);
    sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
    final s = sim.mulai(sim.rencana('#1').single, h(0, 8));
    List<NotifikasiTerjadwal> susun(DateTime t) =>
        RencanaNotifikasi(kalenderS0).susun(
          sekarang: t,
          mesin: [
            MesinNotif(
              id: 'A',
              nama: 'Mesin A',
              aktif: true,
              durasiMenit: mesinA.durasiMenit,
              berjalan: SiklusNotif(
                id: s.id,
                mulai: s.mulai!,
                namaPelanggan: 'Bu Rina',
                noNota: '#1',
              ),
            ),
          ],
        );

    final awal = susun(h(0, 8));
    expect(awal.map((n) => (n.jenis, n.waktu)), [
      (JenisNotifikasi.siklusSelesai, h(0, 8, 50)),
      (JenisNotifikasi.pengingatSelesai, h(0, 9)),
    ]);
    expect(awal.first.judul, 'Mesin A selesai — Bu Rina');
    expect(awal.last.isi, 'Tekan Selesai agar antrian akurat.');
    // Disusun ulang 08.55 (belum ditekan Selesai): pengingat tetap 09.00
    // dengan id yang sama, jadi tidak muncul dua kali.
    final ulang = susun(h(0, 8, 55));
    expect(ulang.single.waktu, h(0, 9));
    expect(ulang.single.id, awal.last.id);
    // Lewat 09.00 sudah dimunculkan Android; tidak dijadwalkan lagi.
    expect(susun(h(0, 9, 1)), isEmpty);
  });

  group('kejadian khusus lain', () {
    test(
      'SPEC 7.3: berat diubah ≤ yang sudah dicuci → tidak ada siklus baru',
      () {
        final sim = Simulasi(mesin: s1);
        sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 12000);
        sim.mulai(sim.rencana('#1').first, h(0, 8));
        expect(sim.rencana('#1').single.beratG, 4000);
        // Order diubah menjadi 7 kg (8 kg sudah di mesin).
        final o = sim.order.single;
        sim.order[0] = OrderAntrian(
          id: o.id,
          noNota: o.noNota,
          dibuat: o.dibuat,
          prioritas: o.prioritas,
          bolehMenyalip: o.bolehMenyalip,
          janjiJam: o.janjiJam,
          pascaCuciMenit: o.pascaCuciMenit,
          item: const [ItemMesin.dapatDibagi(kunci: 'kiloan', beratG: 7000)],
          estimasiNota: o.estimasiNota,
        );
        sim.jadwal(h(0, 8, 10));
        expect(sim.rencana('#1'), isEmpty);
        expect(sim.estimasi('#1').sedangDicuci, isTrue);
        expect(sim.estimasi('#1').selesaiCuci, h(0, 8, 50));
      },
    );

    test('item tak terbagi tidak muat di mesin aktif tersisa → tidak ada '
        'mesin, Berisiko Terlambat', () {
      final sim = Simulasi(mesin: [mesinA, mesinC.denganAktif(false)]);
      final e = sim.orderKiloan(
        '#1',
        h(0, 8),
        Kelas.reguler,
        0,
        satuan: const [
          ItemMesin.utuh(kunci: 'karpet', bobotG: 9000, jumlahUnit: 1),
        ],
      );
      expect(e.tidakAdaMesin, isTrue);
      expect(sim.estimasi('#1').berisikoTerlambat, isTrue);
    });

    test('kunci mesin: siklus hanya di mesin pilihan', () {
      final sim = Simulasi(mesin: s0);
      sim.simpan(
        OrderAntrian(
          id: '#1',
          noNota: '#1',
          dibuat: h(0, 8),
          prioritas: 3,
          bolehMenyalip: false,
          janjiJam: 48,
          pascaCuciMenit: 480,
          kunciMesinId: 'C',
          item: const [ItemMesin.dapatDibagi(kunci: 'k', beratG: 15000)],
        ),
      );
      expect(sim.rencana('#1').map(r), [
        'C 08.00–09.00 10000',
        'C 09.00–10.00 5000',
      ]);
    });

    test('Selesai semua siklus → selesai cuci = selesai aktual', () {
      final sim = Simulasi(mesin: s1);
      sim.orderKiloan('#1', h(0, 8), Kelas.reguler, 8000);
      final b = sim.mulai(sim.rencana('#1').single, h(0, 8, 5));
      sim.selesai(b, h(0, 9));
      final e = sim.estimasi('#1');
      expect(e.selesaiCuci, h(0, 9));
      expect(e.estimasiAntrian, h(0, 17));
      expect(e.noAntrian, isNull);
      expect(e.sedangDicuci, isFalse);
    });
  });
}

String _jm(DateTime t) =>
    '${t.hour.toString().padLeft(2, '0')}.${t.minute.toString().padLeft(2, '0')}';
