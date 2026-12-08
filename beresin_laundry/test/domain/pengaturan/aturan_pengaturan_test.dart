import 'package:beresin_laundry/domain/nota/format_nota.dart';
import 'package:beresin_laundry/domain/pengaturan/aturan_pengaturan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('US-202/203 profil usaha', () {
    test('nama laundry wajib', () {
      expect(AturanPengaturan.validasiNamaLaundry(''), isNotNull);
      expect(AturanPengaturan.validasiNamaLaundry('   '), isNotNull);
      expect(AturanPengaturan.validasiNamaLaundry('Laundry Bu Rina'), isNull);
    });

    test('no. HP opsional, bila diisi harus valid', () {
      expect(AturanPengaturan.validasiNoHp(''), isNull);
      expect(AturanPengaturan.validasiNoHp('0812 3456 7890'), isNull);
      expect(AturanPengaturan.validasiNoHp('+62 812-3456-7890'), isNull);
      expect(AturanPengaturan.validasiNoHp('12345'), isNotNull);
    });

    // Feedback owner Sprint 1: minimal 10, maksimal 13 digit (bentuk 08…).
    test('no. HP 10–13 digit', () {
      String? v(String s) => AturanPengaturan.validasiNoHp(s);
      expect(v('081234567'), 'Nomor HP minimal 10 digit'); // 9
      expect(v('0812345678'), isNull); // 10
      expect(v('0812345678901'), isNull); // 13
      expect(v('08123456789012'), 'Nomor HP maksimal 13 digit'); // 14
      // +62/62 dihitung setelah diubah ke 08…
      expect(v('+62812345678'), isNull); // 0812345678 = 10
      expect(v('+6281234567'), 'Nomor HP minimal 10 digit'); // 9
      expect(v('62812345678901'), isNull); // 13
      expect(v('628123456789012'), 'Nomor HP maksimal 13 digit'); // 14
      expect(v('0812-abc-7890'), 'Nomor HP hanya boleh berisi angka');
      expect(v('8123456789'), startsWith('Nomor HP diawali 0'));
    });

    test('no. HP dinormalisasi ke 08…', () {
      expect(
        AturanPengaturan.normalisasiNoHp('+62 812-3456-7890'),
        '081234567890',
      );
      expect(AturanPengaturan.normalisasiNoHp('6281234567890'), '081234567890');
      expect(
        AturanPengaturan.normalisasiNoHp('0812 3456 7890'),
        '081234567890',
      );
    });
  });

  group('US-203 KP2 nomor nota (P-02)', () {
    test('format bawaan BRS-YYYYMMDD-NNNN', () {
      expect(
        FormatNota.bentuk('BRS', DateTime(2027, 1, 11), 1),
        'BRS-20270111-0001',
      );
      expect(
        FormatNota.bentuk('brs', DateTime(2026, 12, 6), 23),
        'BRS-20261206-0023',
      );
    });
    test('prefix kosong → bawaan', () {
      expect(
        FormatNota.bentuk('', DateTime(2027, 1, 11), 2),
        'BRS-20270111-0002',
      );
    });
    test('validasi prefix', () {
      expect(FormatNota.validasiPrefix('LBR'), isNull);
      expect(FormatNota.validasiPrefix(''), isNotNull);
      expect(FormatNota.validasiPrefix('AB-C'), isNotNull);
      expect(FormatNota.validasiPrefix('ABCDEFG'), isNotNull);
    });
  });

  group('US-205 KP3 horizon antrian (Q-04)', () {
    test('rentang 7–180 hari', () {
      expect(AturanPengaturan.validasiHorizon(60), isNull);
      expect(AturanPengaturan.validasiHorizon(7), isNull);
      expect(AturanPengaturan.validasiHorizon(180), isNull);
      expect(AturanPengaturan.validasiHorizon(6), isNotNull);
      expect(AturanPengaturan.validasiHorizon(181), isNotNull);
      expect(AturanPengaturan.validasiHorizon(null), isNotNull);
    });
  });

  group('US-206 KP1 batas tidak diambil', () {
    test('batas kedua harus > batas pertama', () {
      expect(
        AturanPengaturan.validasiBatasTidakDiambil(
          belumDiambil: 7,
          tindakLanjut: 30,
        ),
        isNull,
      );
      expect(
        AturanPengaturan.validasiBatasTidakDiambil(
          belumDiambil: 7,
          tindakLanjut: 7,
        ),
        isNotNull,
      );
      expect(
        AturanPengaturan.validasiBatasTidakDiambil(
          belumDiambil: 10,
          tindakLanjut: 5,
        ),
        isNotNull,
      );
      expect(
        AturanPengaturan.validasiBatasTidakDiambil(
          belumDiambil: 0,
          tindakLanjut: 5,
        ),
        isNotNull,
      );
    });
  });
}
