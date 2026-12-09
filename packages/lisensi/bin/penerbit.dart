// Alat penerbit lisensi di laptop owner (P-27), sementara BeresIn Penerbit
// (WBS 7.4) belum dibuat. Kunci rahasia disimpan terenkripsi kata sandi di
// folder kunci (bawaan D:\beresin-kunci), TIDAK PERNAH di repositori.
//
// Pemakaian (dari folder packages/lisensi):
//   dart run bin/penerbit.dart buat-kunci
//   dart run bin/penerbit.dart buat-lisensi [--catatan "no pesanan Shopee"]
//   dart run bin/penerbit.dart buat-kode --lisensi BL-xxxxx-xxxxx --perangkat BRS-xxxx-xxxx-xxxx [--versi 1] [--catatan ".."]
import 'dart:io';
import 'dart:math';

import 'package:lisensi/lisensi.dart';

const namaRahasia = 'kunci-rahasia-lisensi.json';
const namaPublik = 'kunci-publik-lisensi.txt';
const namaRegister = 'register-lisensi.csv';

Future<void> main(List<String> args) async {
  if (args.isEmpty) return _bantuan();
  final opsi = _opsi(args.skip(1).toList());
  final folder = Directory(
    opsi['folder'] ??
        Platform.environment['BERESIN_KUNCI'] ??
        r'D:\beresin-kunci',
  );
  try {
    switch (args.first) {
      case 'buat-kunci':
        await _buatKunci(folder);
      case 'buat-lisensi':
        _buatLisensi(folder, opsi['catatan']);
      case 'buat-kode':
        await _buatKode(folder, opsi);
      default:
        _bantuan();
    }
  } on _Gagal catch (e) {
    stderr.writeln('GAGAL: ${e.pesan}');
    exitCode = 1;
  }
}

Future<void> _buatKunci(Directory folder) async {
  final rahasia = File('${folder.path}${Platform.pathSeparator}$namaRahasia');
  if (rahasia.existsSync()) {
    throw _Gagal(
      'Kunci sudah ada di ${rahasia.path}. Kunci tidak boleh dibuat ulang: '
      'semua kode lama akan tidak berlaku.',
    );
  }
  folder.createSync(recursive: true);
  stdout.writeln('Membuat kunci rahasia lisensi PRODUKSI di ${folder.path}');
  stdout.writeln(
    'Kata sandi minimal 10 karakter. Catat di tempat terpisah '
    'dari file kunci. Tanpa kata sandi, kode baru tidak bisa dibuat.',
  );
  final sandi = _bacaSandi('Kata sandi baru   : ');
  if (sandi.length < 10) throw _Gagal('Kata sandi kurang dari 10 karakter');
  if (_bacaSandi('Ulangi kata sandi : ') != sandi) {
    throw _Gagal('Kata sandi tidak sama');
  }
  final benih = List<int>.generate(32, (_) => _acak.nextInt(256));
  final p = await Penandatangan.dariBenih(benih);
  stdout.writeln('Mengenkripsi kunci (beberapa detik)...');
  rahasia.writeAsStringSync(
    await BerkasKunci.kunci(
      benih: benih,
      kunciPublik: p.kunciPublik,
      sandi: sandi,
    ),
  );
  File(
    '${folder.path}${Platform.pathSeparator}$namaPublik',
  ).writeAsStringSync('${hex(p.kunciPublik)}\n');
  stdout.writeln('Selesai.');
  stdout.writeln('  Kunci rahasia : ${rahasia.path}');
  stdout.writeln('  Kunci publik  : ${hex(p.kunciPublik)}');
  stdout.writeln('Cadangkan folder ${folder.path} di 2 tempat terpisah.');
}

void _buatLisensi(Directory folder, String? catatan) {
  final no = NoLisensi.buat(_acak);
  _catat(folder, 'lisensi', no, '', '', catatan);
  stdout.writeln('No. Lisensi baru: $no');
}

Future<void> _buatKode(Directory folder, Map<String, String> opsi) async {
  final no = NoLisensi.baku(opsi['lisensi'] ?? '');
  if (no == null) throw _Gagal('No. Lisensi tidak valid (huruf cek salah)');
  final id = IdPerangkat.baku(opsi['perangkat'] ?? '');
  if (id == null) {
    throw _Gagal('ID Perangkat tidak valid (salah ketik?). Kode tidak dibuat.');
  }
  final versi = int.tryParse(opsi['versi'] ?? '1') ?? 0;
  if (versi < 1) throw _Gagal('Versi mayor tidak valid');
  final rahasia = File('${folder.path}${Platform.pathSeparator}$namaRahasia');
  if (!rahasia.existsSync()) throw _Gagal('Kunci belum ada: ${rahasia.path}');
  final sandi = _bacaSandi('Kata sandi kunci: ');
  final benih = await BerkasKunci.buka(rahasia.readAsStringSync(), sandi);
  if (benih == null) throw _Gagal('Kata sandi salah. Kode tidak dibuat.');
  final p = await Penandatangan.dariBenih(benih);
  final kode = await p.buatKode(
    noLisensi: no,
    idPerangkat: id,
    versiMayor: versi,
  );
  // Periksa ulang dengan kunci publik sebelum dikirim.
  final cek = await Verifikator(
    p.kunciPublik,
    versiMayor: versi,
  ).periksa(noLisensi: no, kode: kode, idPerangkat: id);
  if (!cek.aktif) throw _Gagal('Kode gagal diperiksa ulang: ${cek.pesan}');
  _catat(
    folder,
    'kode_v$versi',
    no,
    id,
    KodeAktivasi.tampil(kode),
    opsi['catatan'],
  );
  stdout.writeln('\nSalin blok di bawah ini ke email pembeli:\n');
  stdout.writeln(
    BlokAktivasi.susun(noLisensi: no, idPerangkat: id, kode: kode),
  );
}

void _catat(
  Directory folder,
  String jenis,
  String no,
  String id,
  String kode,
  String? catatan,
) {
  folder.createSync(recursive: true);
  final f = File('${folder.path}${Platform.pathSeparator}$namaRegister');
  if (!f.existsSync()) {
    f.writeAsStringSync('waktu,jenis,no_lisensi,id_perangkat,kode,catatan\n');
  }
  String sel(String s) => '"${s.replaceAll('"', '""')}"';
  f.writeAsStringSync(
    '${[DateTime.now().toIso8601String(), jenis, no, id, kode, catatan ?? ''].map(sel).join(',')}\n',
    mode: FileMode.append,
  );
}

String _bacaSandi(String label) {
  stdout.write(label);
  final tty = stdin.hasTerminal;
  if (tty) stdin.echoMode = false;
  try {
    return stdin.readLineSync() ?? '';
  } finally {
    if (tty) {
      stdin.echoMode = true;
      stdout.writeln();
    }
  }
}

Map<String, String> _opsi(List<String> a) {
  final m = <String, String>{};
  for (var i = 0; i < a.length; i++) {
    if (a[i].startsWith('--') && i + 1 < a.length) {
      m[a[i].substring(2)] = a[++i];
    }
  }
  return m;
}

void _bantuan() {
  stdout.writeln('''
Alat penerbit lisensi BeresIn (laptop owner)
  buat-kunci                      Sekali saja: kunci rahasia produksi
  buat-lisensi [--catatan ..]     No. Lisensi baru untuk pembelian
  buat-kode --lisensi BL-.. --perangkat BRS-.. [--versi 1] [--catatan ..]
Opsi --folder <path> (bawaan D:\\beresin-kunci).''');
}

final _acak = Random.secure();

class _Gagal implements Exception {
  _Gagal(this.pesan);
  final String pesan;
}
