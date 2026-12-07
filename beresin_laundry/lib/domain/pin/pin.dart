import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

/// Aturan & hashing PIN aplikasi (US-201, ARSITEKTUR A6).
///
/// PIN tidak pernah disimpan sebagai teks: yang disimpan hanya hash PBKDF2
/// (HMAC-SHA256) + salt acak. Kunci database TIDAK diturunkan dari PIN
/// (ADR-08), sehingga reset PIN tidak memusnahkan data.
class PinHasher {
  PinHasher({this.iterasi = iterasiBawaan, Random? random})
    : _random = random ?? Random.secure();

  /// Cukup lambat untuk menahan tebakan, cukup cepat di HP kelas bawah
  /// (± < 0,5 detik). Disimpan di dalam hash agar bisa dinaikkan nanti.
  static const int iterasiBawaan = 20000;
  static const int panjangPin = 6;

  final int iterasi;
  final Random _random;

  /// `true` bila [pin] tepat 6 digit angka.
  static bool formatValid(String pin) =>
      pin.length == panjangPin && RegExp(r'^\d+$').hasMatch(pin);

  /// Salt acak 16 byte, dalam base64.
  String buatSalt() =>
      base64Encode(List<int>.generate(16, (_) => _random.nextInt(256)));

  /// Hasil: `pbkdf2-sha256$<iterasi>$<hash base64>`.
  Future<String> hash(String pin, String salt) async {
    if (!formatValid(pin)) throw ArgumentError('PIN harus 6 digit angka');
    final h = await _turunkan(pin, salt, iterasi);
    return 'pbkdf2-sha256\$$iterasi\$$h';
  }

  /// Membandingkan [pin] dengan [hashTersimpan] (waktu konstan).
  Future<bool> cocok(String pin, String salt, String hashTersimpan) async {
    if (!formatValid(pin)) return false;
    final bagian = hashTersimpan.split(r'$');
    if (bagian.length != 3 || bagian[0] != 'pbkdf2-sha256') return false;
    final iter = int.tryParse(bagian[1]);
    if (iter == null || iter <= 0) return false;
    final h = await _turunkan(pin, salt, iter);
    return _samaWaktuKonstan(h, bagian[2]);
  }

  Future<String> _turunkan(String pin, String salt, int iter) async {
    final algo = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: iter,
      bits: 256,
    );
    final kunci = await algo.deriveKeyFromPassword(
      password: pin,
      nonce: base64Decode(salt),
    );
    return base64Encode(await kunci.extractBytes());
  }

  static bool _samaWaktuKonstan(String a, String b) {
    if (a.length != b.length) return false;
    var beda = 0;
    for (var i = 0; i < a.length; i++) {
      beda |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return beda == 0;
  }
}

/// Jeda bertahap setelah PIN salah berkali-kali (ARSITEKTUR A6).
///
/// 1–4 kali salah: tanpa jeda. Mulai kali ke-5: 30 dtk, 1 mnt, 5 mnt,
/// 15 mnt, lalu 30 mnt untuk setiap kesalahan berikutnya.
class JedaPin {
  const JedaPin._();

  static const int batasTanpaJeda = 4;
  static const List<Duration> tahap = [
    Duration(seconds: 30),
    Duration(minutes: 1),
    Duration(minutes: 5),
    Duration(minutes: 15),
    Duration(minutes: 30),
  ];

  /// Lama jeda setelah [jumlahGagal] kali salah berturut-turut.
  static Duration setelahGagal(int jumlahGagal) {
    if (jumlahGagal <= batasTanpaJeda) return Duration.zero;
    final i = min(jumlahGagal - batasTanpaJeda - 1, tahap.length - 1);
    return tahap[i];
  }
}
