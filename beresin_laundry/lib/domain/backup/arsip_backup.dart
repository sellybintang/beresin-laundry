import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// Format file backup BeresIn (ARSITEKTUR A5.4, ADR-13).
///
/// ```
/// "BRSBAK" | versi(1) | iterasi(4, BE) | salt(16) | nonce(12) | mac(16) | isi
/// isi (AES-256-GCM, kunci = PBKDF2-SHA256(PIN, salt, iterasi)):
///   panjang manifest(4, BE) | manifest JSON | berkas-berkas berurutan
/// ```
/// PIN = PIN aplikasi saat backup dibuat (A-04).
class ArsipBackup {
  const ArsipBackup._();

  static final _magic = ascii.encode('BRSBAK');
  static const versiFormat = 1;
  static const iterasiBawaan = 60000;
  static const ekstensi = '.beresin';

  static Future<Uint8List> kemas({
    required ManifestBackup manifest,
    required Map<String, List<int>> berkas,
    required String pin,
    int iterasi = iterasiBawaan,
    Random? random,
  }) async {
    final r = random ?? Random.secure();
    final daftar = [
      for (final e in berkas.entries) {'nama': e.key, 'ukuran': e.value.length},
    ];
    final m = utf8.encode(jsonEncode({...manifest.keJson(), 'berkas': daftar}));
    final isi = BytesBuilder(copy: false)
      ..add(_int32(m.length))
      ..add(m);
    for (final b in berkas.values) {
      isi.add(b);
    }
    final salt = List.generate(16, (_) => r.nextInt(256));
    final nonce = List.generate(12, (_) => r.nextInt(256));
    final kotak = await AesGcm.with256bits().encrypt(
      isi.takeBytes(),
      secretKey: await _kunci(pin, salt, iterasi),
      nonce: nonce,
    );
    return (BytesBuilder(copy: false)
          ..add(_magic)
          ..addByte(versiFormat)
          ..add(_int32(iterasi))
          ..add(salt)
          ..add(nonce)
          ..add(kotak.mac.bytes)
          ..add(kotak.cipherText))
        .takeBytes();
  }

  /// `true` bila [data] diawali penanda file backup BeresIn.
  static bool tampakBackup(List<int> data) =>
      data.length > 51 &&
      List.generate(6, (i) => data[i]).toString() == _magic.toString();

  static Future<IsiBackup> buka(Uint8List data, String pin) async {
    if (!tampakBackup(data)) {
      throw const GalatBackup('Ini bukan file backup BeresIn.');
    }
    if (data[6] != versiFormat) {
      throw const GalatBackup(
        'Format backup lebih baru. Perbarui aplikasi terlebih dahulu.',
      );
    }
    final bd = ByteData.sublistView(data);
    final iterasi = bd.getUint32(7);
    final salt = data.sublist(11, 27);
    final nonce = data.sublist(27, 39);
    final mac = data.sublist(39, 55);
    final List<int> isi;
    try {
      isi = await AesGcm.with256bits().decrypt(
        SecretBox(data.sublist(55), nonce: nonce, mac: Mac(mac)),
        secretKey: await _kunci(pin, salt, iterasi),
      );
    } on SecretBoxAuthenticationError {
      throw const GalatBackup(
        'PIN backup salah atau file rusak. Gunakan PIN yang berlaku saat '
        'backup dibuat.',
      );
    }
    final u = Uint8List.fromList(isi);
    final pm = ByteData.sublistView(u).getUint32(0);
    final json =
        jsonDecode(utf8.decode(u.sublist(4, 4 + pm))) as Map<String, dynamic>;
    final berkas = <String, Uint8List>{};
    var pos = 4 + pm;
    for (final b in (json['berkas'] as List).cast<Map<String, dynamic>>()) {
      final n = b['ukuran'] as int;
      berkas[b['nama'] as String] = u.sublist(pos, pos + n);
      pos += n;
    }
    return IsiBackup(ManifestBackup.dariJson(json), berkas);
  }

  static Future<SecretKey> _kunci(String pin, List<int> salt, int iterasi) =>
      Pbkdf2(
        macAlgorithm: Hmac.sha256(),
        iterations: iterasi,
        bits: 256,
      ).deriveKeyFromPassword(password: pin, nonce: salt);

  static List<int> _int32(int v) =>
      (ByteData(4)..setUint32(0, v)).buffer.asUint8List();
}

class ManifestBackup {
  const ManifestBackup({
    required this.versiAplikasi,
    required this.versiSkema,
    required this.dibuatPada,
    this.noLisensi,
    this.namaLaundry,
  });

  factory ManifestBackup.dariJson(Map<String, dynamic> j) => ManifestBackup(
    versiAplikasi: j['versi_aplikasi'] as String? ?? '',
    versiSkema: j['versi_skema'] as int,
    dibuatPada: DateTime.fromMillisecondsSinceEpoch(j['dibuat_pada'] as int),
    noLisensi: j['no_lisensi'] as String?,
    namaLaundry: j['nama_laundry'] as String?,
  );

  final String versiAplikasi;
  final int versiSkema;
  final DateTime dibuatPada;
  final String? noLisensi;
  final String? namaLaundry;

  Map<String, Object?> keJson() => {
    'versi_aplikasi': versiAplikasi,
    'versi_skema': versiSkema,
    'dibuat_pada': dibuatPada.millisecondsSinceEpoch,
    'no_lisensi': noLisensi,
    'nama_laundry': namaLaundry,
  };
}

class IsiBackup {
  const IsiBackup(this.manifest, this.berkas);
  final ManifestBackup manifest;
  final Map<String, Uint8List> berkas;
}

class GalatBackup implements Exception {
  const GalatBackup(this.pesan);
  final String pesan;
  @override
  String toString() => pesan;
}

/// Aturan simpan & pengingat backup (US-1201 KP1, US-1202 KP2).
class AturanBackup {
  const AturanBackup._();

  static const simpanTerakhir = 7;
  static const batasBelumDibagikanHari = 7;

  /// Nama file: `BeresIn-20270125-083000.beresin`.
  static String namaFile(DateTime t) {
    String d(int v) => v.toString().padLeft(2, '0');
    return 'BeresIn-${t.year}${d(t.month)}${d(t.day)}-'
        '${d(t.hour)}${d(t.minute)}${d(t.second)}${ArsipBackup.ekstensi}';
  }

  /// Perlu backup otomatis bila belum ada backup pada tanggal lokal hari ini.
  static bool perluBackupHarian(DateTime? terakhir, DateTime sekarang) =>
      terakhir == null ||
      terakhir.year != sekarang.year ||
      terakhir.month != sekarang.month ||
      terakhir.day != sekarang.day;

  /// Pengingat bila backup terakhir yang dibagikan (atau sejak backup pertama,
  /// bila belum pernah dibagikan) lebih dari 7 hari lalu.
  static bool perluPengingatBagikan({
    required DateTime? terakhirDibagikan,
    required DateTime? backupPertama,
    required DateTime sekarang,
  }) {
    final acuan = terakhirDibagikan ?? backupPertama;
    if (acuan == null) return false;
    return sekarang.difference(acuan) >
        const Duration(days: batasBelumDibagikanHari);
  }
}
