import 'dart:math';

import 'package:beresin_laundry/domain/pin/pin.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Iterasi kecil agar tes cepat; perilakunya sama.
  final hasher = PinHasher(iterasi: 1000, random: Random(42));

  group('format PIN (US-201 KP1)', () {
    test('tepat 6 digit angka', () {
      expect(PinHasher.formatValid('123456'), isTrue);
      expect(PinHasher.formatValid('12345'), isFalse);
      expect(PinHasher.formatValid('1234567'), isFalse);
      expect(PinHasher.formatValid('12a456'), isFalse);
    });
  });

  group('hash & cocok', () {
    test('PIN yang benar cocok, yang salah tidak', () async {
      final salt = hasher.buatSalt();
      final h = await hasher.hash('246810', salt);
      expect(h, startsWith(r'pbkdf2-sha256$1000$'));
      expect(h, isNot(contains('246810')));
      expect(await hasher.cocok('246810', salt, h), isTrue);
      expect(await hasher.cocok('246811', salt, h), isFalse);
    });

    test('salt berbeda → hash berbeda', () async {
      final a = await hasher.hash('111111', hasher.buatSalt());
      final b = await hasher.hash('111111', hasher.buatSalt());
      expect(a, isNot(b));
    });

    test('iterasi dibaca dari hash tersimpan', () async {
      final salt = hasher.buatSalt();
      final lama = await PinHasher(iterasi: 500).hash('135790', salt);
      expect(await hasher.cocok('135790', salt, lama), isTrue);
    });

    test('hash rusak → tidak cocok, tidak melempar', () async {
      final salt = hasher.buatSalt();
      expect(await hasher.cocok('123456', salt, 'sembarang'), isFalse);
      expect(
        await hasher.cocok('123456', salt, r'pbkdf2-sha256$x$abc'),
        isFalse,
      );
    });
  });

  group('jeda bertahap (ARSITEKTUR A6)', () {
    test('1–4 kali salah tanpa jeda', () {
      for (var i = 0; i <= 4; i++) {
        expect(JedaPin.setelahGagal(i), Duration.zero);
      }
    });
    test('mulai kali ke-5 bertahap, maksimal 30 menit', () {
      expect(JedaPin.setelahGagal(5), const Duration(seconds: 30));
      expect(JedaPin.setelahGagal(6), const Duration(minutes: 1));
      expect(JedaPin.setelahGagal(7), const Duration(minutes: 5));
      expect(JedaPin.setelahGagal(8), const Duration(minutes: 15));
      expect(JedaPin.setelahGagal(9), const Duration(minutes: 30));
      expect(JedaPin.setelahGagal(50), const Duration(minutes: 30));
    });
  });
}
