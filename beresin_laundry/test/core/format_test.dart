import 'package:beresin_laundry/core/format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatRupiah (NFR-08)', () {
    test('ribuan dipisah titik', () {
      expect(formatRupiah(12500), 'Rp 12.500');
      expect(formatRupiah(108150), 'Rp 108.150');
      expect(formatRupiah(1250000), 'Rp 1.250.000');
      expect(formatRupiah(0), 'Rp 0');
      expect(formatRupiah(500), 'Rp 500');
    });
    test('negatif', () => expect(formatRupiah(-5000), '-Rp 5.000'));
  });

  group('formatBerat', () {
    test('gram → kg dengan koma', () {
      expect(formatBerat(5300), '5,3 kg');
      expect(formatBerat(5000), '5 kg');
      expect(formatBerat(5250), '5,25 kg');
      expect(formatBerat(50), '0,05 kg');
    });
    test('jumlah satuan', () => expect(formatJumlahMilli(3500), '3,5'));
  });

  group('tanggal & jam (NFR-08, USERFLOW 4)', () {
    final t = DateTime(2026, 12, 7, 14, 30);
    test(
      'lengkap',
      () => expect(formatTanggalWaktu(t), 'Sen, 7 Des 2026 14.30'),
    );
    test('ringkas', () {
      expect(
        formatWaktuRingkas(DateTime(2027, 1, 11, 14, 30)),
        'Sen, 11 Jan 14.30',
      );
    });
    test('menit hari', () {
      expect(formatMenitHari(480), '08.00');
      expect(formatMenitHari(1200), '20.00');
      expect(formatMenitHari(1440), '24.00');
    });
    test('kunci tanggal bolak-balik', () {
      expect(kunciTanggal(DateTime(2027, 3, 9)), '2027-03-09');
      expect(parseKunciTanggal('2027-03-09'), DateTime(2027, 3, 9));
      expect(() => parseKunciTanggal('9/3/2027'), throwsFormatException);
    });
  });

  group('parse input owner', () {
    test('rupiah', () {
      expect(parseRupiah('Rp 12.500'), 12500);
      expect(parseRupiah('7000'), 7000);
      expect(parseRupiah(''), isNull);
    });
    test('desimal → mili', () {
      expect(parseDesimalMilli('5,3'), 5300);
      expect(parseDesimalMilli('5.3'), 5300);
      expect(parseDesimalMilli('3'), 3000);
      expect(parseDesimalMilli('0,125'), 125);
      expect(parseDesimalMilli('1,2345'), isNull);
      expect(parseDesimalMilli('abc'), isNull);
    });
  });
}
