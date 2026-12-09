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
          namaItem: 'Bed cover',
          bobotSetaraG: 12000,
          kapasitasTerbesarG: 10000,
        ),
        isNotNull,
      );
      expect(
        AturanOrder.validasiBobotItem(
          namaItem: 'Bed cover',
          bobotSetaraG: 5000,
          kapasitasTerbesarG: 10000,
        ),
        isNull,
      );
      expect(
        AturanOrder.validasiBobotItem(
          namaItem: 'Bed cover',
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

  group('estimasi manual P-06 & janji', () {
    test('TC-12 janji jatuh saat tutup digeser ke buka berikutnya', () {
      expect(AturanOrder.estimasiJanji(s0, h(0, 16), 6), h(1, 8));
    });

    test('estimasi manual hanya boleh memundurkan', () {
      expect(AturanOrder.validasiEstimasiManual(null, h(2, 15)), isNull);
      expect(AturanOrder.validasiEstimasiManual(h(2, 15), h(2, 15)), isNull);
      expect(AturanOrder.validasiEstimasiManual(h(3, 9), h(2, 15)), isNull);
      expect(AturanOrder.validasiEstimasiManual(h(2, 14), h(2, 15)), isNotNull);
    });
  });
}
