import 'package:beresin_laundry/domain/kalender/jam_buka.dart';
import 'package:beresin_laundry/domain/kalender/kalender_operasional.dart';
import 'package:beresin_laundry/domain/order/aturan_order.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // SPEC 9 Setup S0: buka 08.00–20.00 setiap hari; H = Sen 11 Jan 2027.
  DateTime h(int hariKe, int jam, [int menit = 0]) =>
      DateTime(2027, 1, 11 + hariKe, jam, menit);
  final s0 = KalenderOperasional.setiapHari(JamBuka.bawaan);

  group('validasi isian (US-501 KP5, US-302)', () {
    test('berat 1 desimal, > 0', () {
      expect(AturanOrder.validasiBerat(null), isNotNull);
      expect(AturanOrder.validasiBerat(0), isNotNull);
      expect(AturanOrder.validasiBerat(5300), isNull);
      expect(AturanOrder.validasiBerat(5350), contains('1 angka'));
      expect(AturanOrder.validasiBerat(500100), contains('maksimal'));
    });

    test('jumlah satuan: bulat kecuali layanan izinkan desimal', () {
      expect(AturanOrder.validasiJumlah(2000, desimal: false), isNull);
      expect(AturanOrder.validasiJumlah(2500, desimal: false), isNotNull);
      expect(AturanOrder.validasiJumlah(3500, desimal: true), isNull);
      expect(AturanOrder.validasiJumlah(3550, desimal: true), isNotNull);
      expect(AturanOrder.validasiJumlah(0, desimal: true), isNotNull);
    });

    test('F02 D1: item satuan lebih berat dari mesin terbesar ditolak', () {
      expect(
        AturanOrder.validasiBobotItem(
          bobotSetaraG: 12000,
          kapasitasTerbesarG: 10000,
        ),
        isNotNull,
      );
      expect(
        AturanOrder.validasiBobotItem(
          bobotSetaraG: 5000,
          kapasitasTerbesarG: 10000,
        ),
        isNull,
      );
      expect(
        AturanOrder.validasiBobotItem(
          bobotSetaraG: 5000,
          kapasitasTerbesarG: null,
        ),
        isNull,
      );
    });

    test('alasan ubah/batal wajib', () {
      expect(AturanOrder.validasiAlasan(''), isNotNull);
      expect(AturanOrder.validasiAlasan('  a '), isNotNull);
      expect(AturanOrder.validasiAlasan('Salah timbang'), isNull);
    });
  });

  test('berat mesin = kiloan + jumlah × bobot setara', () {
    expect(
      AturanOrder.beratMesinG([
        (beratG: 5300, kiloan: true, bobotG: null),
        (beratG: 2000, kiloan: false, bobotG: 3000), // 2 bed cover
        (beratG: 1000, kiloan: false, bobotG: null), // sepatu, tanpa mesin
      ]),
      11300,
    );
  });

  group('estimasi sementara Sprint 2 (SPEC 4.4)', () {
    test('TC-15 order tanpa mesin: Setrika Saja Reg 5 kg H 10.00', () {
      // Antrian H 16.00 (10.00 + 6 jam pasca-cuci); janji H+2 10.00.
      final e = AturanOrder.estimasiSementara(
        kalender: s0,
        dibuat: h(0, 10),
        janjiJam: 48,
        pascaCuciMenit: 360,
        pakaiMesin: false,
      );
      expect(e, h(2, 10));
    });

    test('TC-12 janji jatuh saat tutup digeser ke buka berikutnya', () {
      // Kilat 6 jam dari H 16.00 = 22.00 → H+1 08.00.
      expect(AturanOrder.estimasiJanji(s0, h(0, 16), 6), h(1, 8));
    });

    test('order dengan mesin memakai janji minimum (antrian di Sprint 3)', () {
      final e = AturanOrder.estimasiSementara(
        kalender: s0,
        dibuat: h(0, 15),
        janjiJam: 48,
        pascaCuciMenit: 480,
        pakaiMesin: true,
      );
      expect(e, h(2, 15));
    });

    test('tanpa mesin, pasca-cuci lebih lama dari janji → pasca-cuci', () {
      // Kilat (janji 6 jam) untuk Sepatu pasca-cuci 24 jam operasional.
      final e = AturanOrder.estimasiSementara(
        kalender: s0,
        dibuat: h(0, 8),
        janjiJam: 6,
        pascaCuciMenit: 24 * 60,
        pakaiMesin: false,
      );
      // 24 jam operasional = 2 hari penuh (12 jam/hari) → H+1 20.00
      expect(e, h(1, 20));
    });
  });
}
