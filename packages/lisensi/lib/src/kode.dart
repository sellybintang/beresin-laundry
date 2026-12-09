import 'dart:convert';
import 'dart:math';

import 'package:cryptography/cryptography.dart';

import 'base32.dart';

/// ID Perangkat (LISENSI bagian 3): `BRS-` + 12 karakter (4-4-4).
class IdPerangkat {
  const IdPerangkat._();

  static const awalan = 'BRS';

  /// Dari Android ID aplikasi (`Settings.Secure.ANDROID_ID`).
  static Future<String> dariAndroidId(String androidId) async {
    final hash = await Sha256().hash(
      utf8.encode('beresin-perangkat|$androidId'),
    );
    final data = Base32.enkode(hash.bytes, jumlahBit: 55);
    final isi = data + Base32.hurufCek(data);
    return '$awalan-${Base32.kelompokkan(isi, 4, '-')}';
  }

  /// Bentuk baku dari ketikan bebas, atau `null` bila format/huruf cek
  /// salah (LT-12: ID salah ketik ditolak sebelum kode dibuat).
  static String? baku(String ketikan) {
    var t = ketikan.toUpperCase().replaceAll(RegExp(r'[\s\-–_]'), '');
    if (t.startsWith(awalan)) t = t.substring(awalan.length);
    t = Base32.normalisasi(t);
    if (t.length != 12 || !Base32.sah(t)) return null;
    if (Base32.hurufCek(t.substring(0, 11)) != t[11]) return null;
    return '$awalan-${Base32.kelompokkan(t, 4, '-')}';
  }

  /// 4 karakter pertama setelah `BRS-` (tag di Kode Aktivasi).
  static String tag(String id) =>
      id.substring(awalan.length + 1, awalan.length + 5);
}

/// No. Lisensi (LISENSI bagian 4): `BL-` + 5 + `-` + 5 karakter.
class NoLisensi {
  const NoLisensi._();

  static const awalan = 'BL';

  static String buat([Random? random]) {
    final r = random ?? Random.secure();
    final data = List.generate(9, (_) => Base32.alfabet[r.nextInt(32)]).join();
    return _format(data + Base32.hurufCek(data));
  }

  /// Bentuk baku dari ketikan bebas, atau `null` bila tidak valid (LT-04).
  static String? baku(String ketikan) {
    var t = ketikan.toUpperCase().replaceAll(RegExp(r'[\s\-–_]'), '');
    // Awalan dibuang sebelum normalisasi: huruf L di "BL" bukan angka 1.
    if (t.startsWith(awalan)) t = t.substring(awalan.length);
    t = Base32.normalisasi(t);
    if (t.length != 10 || !Base32.sah(t)) return null;
    if (Base32.hurufCek(t.substring(0, 9)) != t[9]) return null;
    return _format(t);
  }

  static String _format(String isi) =>
      '$awalan-${isi.substring(0, 5)}-${isi.substring(5)}';
}

/// Kode Aktivasi (LISENSI bagian 5): tag 4 karakter + Base32(tanda tangan
/// Ed25519 64 byte) = 107 karakter.
class KodeAktivasi {
  const KodeAktivasi._();

  static const panjang = 107;

  /// Isi yang ditandatangani (LISENSI 5.1).
  static String pesan(int versiMayor, String noLisensi, String idPerangkat) =>
      'BERESIN|v$versiMayor|$noLisensi|$idPerangkat';

  static String susun(String idPerangkat, List<int> tandaTangan) =>
      IdPerangkat.tag(idPerangkat) + Base32.enkode(tandaTangan);

  /// Untuk ditampilkan/dikirim: per 5 karakter.
  static String tampil(String kode) => Base32.kelompokkan(kode, 5);
}

/// Hasil verifikasi (LISENSI 5.4) beserta pesan untuk owner.
sealed class HasilVerifikasi {
  const HasilVerifikasi();
  bool get aktif => this is Aktif;
  String get pesan;
}

class Aktif extends HasilVerifikasi {
  const Aktif(this.noLisensi, this.kode);
  final String noLisensi;
  final String kode;
  @override
  String get pesan => 'Aplikasi aktif';
}

class NoLisensiTidakValid extends HasilVerifikasi {
  const NoLisensiTidakValid();
  @override
  String get pesan => 'No. Lisensi tidak valid. Periksa kembali dari email.';
}

class BukanHpIni extends HasilVerifikasi {
  const BukanHpIni();
  @override
  String get pesan =>
      'Kode aktivasi ini bukan untuk HP ini. Pastikan ID Perangkat yang '
      'dikirim sudah benar.';
}

class KodeTidakValid extends HasilVerifikasi {
  const KodeTidakValid();
  @override
  String get pesan => 'Kode aktivasi tidak valid.';
}

class ButuhUpgrade extends HasilVerifikasi {
  const ButuhUpgrade(this.versiKode, this.versiAplikasi);
  final int versiKode;
  final int versiAplikasi;
  @override
  String get pesan =>
      'Kode ini untuk BeresIn v$versiKode. Versi ini membutuhkan kode '
      'upgrade v$versiAplikasi.';
}

/// Memeriksa kode dengan kunci publik yang tertanam di aplikasi.
class Verifikator {
  Verifikator(List<int> kunciPublik, {required this.versiMayor})
    : _kunci = SimplePublicKey(kunciPublik, type: KeyPairType.ed25519);

  final SimplePublicKey _kunci;
  final int versiMayor;
  final _ed = Ed25519();

  Future<HasilVerifikasi> periksa({
    required String noLisensi,
    required String kode,
    required String idPerangkat,
  }) async {
    final no = NoLisensi.baku(noLisensi);
    if (no == null) return const NoLisensiTidakValid();
    final k = Base32.normalisasi(kode);
    if (k.length != KodeAktivasi.panjang || !Base32.sah(k)) {
      return const KodeTidakValid();
    }
    final ttd = Base32.dekode(k.substring(4), 64);
    if (ttd == null) return const KodeTidakValid();
    if (k.substring(0, 4) != IdPerangkat.tag(idPerangkat)) {
      return const BukanHpIni();
    }
    if (await _cocok(versiMayor, no, idPerangkat, ttd)) return Aktif(no, k);
    if (versiMayor > 1 && await _cocok(versiMayor - 1, no, idPerangkat, ttd)) {
      return ButuhUpgrade(versiMayor - 1, versiMayor);
    }
    return const KodeTidakValid();
  }

  Future<bool> _cocok(int versi, String no, String id, List<int> ttd) =>
      _ed.verify(
        utf8.encode(KodeAktivasi.pesan(versi, no, id)),
        signature: Signature(ttd, publicKey: _kunci),
      );
}

/// Pembuat kode (hanya di BeresIn Penerbit / alat laptop owner).
class Penandatangan {
  Penandatangan._(this._pasangan, this.kunciPublik);

  final SimpleKeyPair _pasangan;
  final List<int> kunciPublik;

  static Future<Penandatangan> dariBenih(List<int> benih) async {
    if (benih.length != 32) throw ArgumentError('Benih harus 32 byte');
    final p = await Ed25519().newKeyPairFromSeed(benih);
    final pub = await p.extractPublicKey();
    return Penandatangan._(p, pub.bytes);
  }

  /// Kode Aktivasi untuk [noLisensi] + [idPerangkat] (keduanya bentuk baku).
  Future<String> buatKode({
    required String noLisensi,
    required String idPerangkat,
    int versiMayor = 1,
  }) async {
    final ttd = await Ed25519().sign(
      utf8.encode(KodeAktivasi.pesan(versiMayor, noLisensi, idPerangkat)),
      keyPair: _pasangan,
    );
    return KodeAktivasi.susun(idPerangkat, ttd.bytes);
  }
}

/// Blok teks email #2 (LISENSI 5.3).
class BlokAktivasi {
  const BlokAktivasi._();

  static String susun({
    required String noLisensi,
    required String idPerangkat,
    required String kode,
  }) =>
      '=== AKTIVASI BERESIN ===\n'
      'Lisensi  : $noLisensi\n'
      'Perangkat: $idPerangkat\n'
      'Kode     : ${KodeAktivasi.tampil(kode)}\n'
      '========================';

  /// Mencari baris `Lisensi` dan `Kode` di teks tempelan (LT-05). Kode boleh
  /// terpotong ke beberapa baris oleh aplikasi email.
  static ({String? noLisensi, String? kode}) urai(String teks) {
    String? no;
    final kode = StringBuffer();
    var bacaKode = false;
    for (final baris in const LineSplitter().convert(teks)) {
      final b = baris.trim();
      final mLisensi = RegExp(
        r'^lisensi\s*:\s*(.+)$',
        caseSensitive: false,
      ).firstMatch(b);
      final mKode = RegExp(
        r'^kode(\s+aktivasi)?\s*:\s*(.+)$',
        caseSensitive: false,
      ).firstMatch(b);
      if (mLisensi != null) {
        no = mLisensi.group(1)!.trim();
        bacaKode = false;
      } else if (mKode != null) {
        kode.write(mKode.group(2));
        bacaKode = true;
      } else if (bacaKode) {
        if (b.isEmpty || b.startsWith('=') || b.contains(':')) {
          bacaKode = false;
        } else {
          kode.write(b);
        }
      }
    }
    final k = Base32.normalisasi(kode.toString());
    return (noLisensi: no, kode: k.isEmpty ? null : k);
  }
}

/// Pasangan kunci UJI (build `dev` & tes). Benihnya sengaja terbuka; build
/// `prod` tidak pernah menerima kode dari kunci ini (LT-09).
class KunciUji {
  const KunciUji._();

  static final List<int> benih = List.generate(32, (i) => (i * 7 + 3) & 0xff);

  static Future<Penandatangan> penandatangan() =>
      Penandatangan.dariBenih(benih);
}
