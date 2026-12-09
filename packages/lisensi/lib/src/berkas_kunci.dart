import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

/// File kunci rahasia lisensi, terenkripsi kata sandi owner (LISENSI 6.5,
/// P-27). Isi JSON; tanpa kata sandi yang benar benih tidak bisa dibuka
/// (LT-16).
class BerkasKunci {
  const BerkasKunci._();

  static const format = 'beresin-kunci-lisensi-1';
  static const iterasiBawaan = 310000;

  static Future<String> kunci({
    required List<int> benih,
    required List<int> kunciPublik,
    required String sandi,
    int iterasi = iterasiBawaan,
    Random? random,
  }) async {
    final r = random ?? Random.secure();
    final salt = List.generate(16, (_) => r.nextInt(256));
    final aes = AesGcm.with256bits();
    final kunci = await _turunkan(sandi, salt, iterasi);
    final nonce = List.generate(12, (_) => r.nextInt(256));
    final kotak = await aes.encrypt(benih, secretKey: kunci, nonce: nonce);
    return const JsonEncoder.withIndent('  ').convert({
      'format': format,
      'kdf': 'pbkdf2-sha256',
      'iterasi': iterasi,
      'salt': base64Encode(salt),
      'nonce': base64Encode(nonce),
      'isi': base64Encode(kotak.cipherText),
      'mac': base64Encode(kotak.mac.bytes),
      'kunci_publik_hex': hex(kunciPublik),
    });
  }

  /// Benih 32 byte, atau `null` bila kata sandi salah / file rusak.
  static Future<List<int>?> buka(String json, String sandi) async {
    try {
      final m = jsonDecode(json) as Map<String, dynamic>;
      if (m['format'] != format) return null;
      final kunci = await _turunkan(
        sandi,
        base64Decode(m['salt'] as String),
        m['iterasi'] as int,
      );
      return await AesGcm.with256bits().decrypt(
        SecretBox(
          base64Decode(m['isi'] as String),
          nonce: base64Decode(m['nonce'] as String),
          mac: Mac(base64Decode(m['mac'] as String)),
        ),
        secretKey: kunci,
      );
    } on SecretBoxAuthenticationError {
      return null;
    } on FormatException {
      return null;
    }
  }

  static Future<SecretKey> _turunkan(
    String sandi,
    List<int> salt,
    int iterasi,
  ) => Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: iterasi,
    bits: 256,
  ).deriveKeyFromPassword(password: sandi, nonce: salt);
}

String hex(List<int> b) =>
    b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();

List<int> dariHex(String h) => [
  for (var i = 0; i < h.length; i += 2)
    int.parse(h.substring(i, i + 2), radix: 16),
];
