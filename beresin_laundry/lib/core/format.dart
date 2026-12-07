/// Format angka & waktu Indonesia (NFR-08, USERFLOW 4).
///
/// Ditulis manual (bukan `intl`) supaya hasilnya pasti sama di semua HP dan
/// tidak bergantung pada data locale yang harus dimuat lebih dulu.
library;

const _namaHariPendek = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
const namaHariPanjang = [
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];
const _namaBulanPendek = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', //
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// `12500` → `Rp 12.500`; `-5000` → `-Rp 5.000`.
String formatRupiah(int rupiah) {
  final negatif = rupiah < 0;
  return '${negatif ? '-' : ''}Rp ${_ribuan(rupiah.abs())}';
}

/// `5300` gram → `5,3 kg`; `5000` → `5 kg`; `5250` → `5,25 kg`.
String formatBerat(int gram) => '${_desimal(gram, 1000)} kg';

/// Jumlah satuan dalam mili-unit: `3500` → `3,5`.
String formatJumlahMilli(int milli) => _desimal(milli, 1000);

/// `Sen, 7 Des 2026 14.30` (NFR-08).
String formatTanggalWaktu(DateTime t) => '${formatTanggal(t)} ${formatJam(t)}';

/// `Sen, 7 Des 2026`.
String formatTanggal(DateTime t) =>
    '${_namaHariPendek[t.weekday - 1]}, ${t.day} '
    '${_namaBulanPendek[t.month - 1]} ${t.year}';

/// `Sen, 11 Jan 14.30` — bentuk ringkas tanpa tahun (USERFLOW 4).
String formatWaktuRingkas(DateTime t) =>
    '${_namaHariPendek[t.weekday - 1]}, ${t.day} '
    '${_namaBulanPendek[t.month - 1]} ${formatJam(t)}';

/// `14.30`.
String formatJam(DateTime t) => formatMenitHari(t.hour * 60 + t.minute);

/// Menit sejak 00.00 → `08.00`. 1440 ditampilkan `24.00`.
String formatMenitHari(int menit) {
  final jam = menit ~/ 60;
  final sisa = menit % 60;
  return '${jam.toString().padLeft(2, '0')}.${sisa.toString().padLeft(2, '0')}';
}

/// `YYYY-MM-DD` untuk kolom tanggal (`hari_libur.tanggal`, dll.).
String kunciTanggal(DateTime t) =>
    '${t.year.toString().padLeft(4, '0')}-'
    '${t.month.toString().padLeft(2, '0')}-'
    '${t.day.toString().padLeft(2, '0')}';

/// Kebalikan [kunciTanggal]. Melempar [FormatException] bila salah format.
DateTime parseKunciTanggal(String s) {
  final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(s);
  if (m == null) throw FormatException('Tanggal tidak valid', s);
  return DateTime(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
}

String _ribuan(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return b.toString();
}

String _desimal(int nilai, int pembagi) {
  final negatif = nilai < 0;
  final abs = nilai.abs();
  final bulat = abs ~/ pembagi;
  var pecahan = (abs % pembagi).toString().padLeft(
    pembagi.toString().length - 1,
    '0',
  );
  pecahan = pecahan.replaceFirst(RegExp(r'0+$'), '');
  final teks = pecahan.isEmpty ? _ribuan(bulat) : '${_ribuan(bulat)},$pecahan';
  return negatif ? '-$teks' : teks;
}

/// Mengubah teks Rupiah yang diketik owner (`12.500`, `Rp 12500`) menjadi int.
/// Mengembalikan `null` bila tidak ada angka.
int? parseRupiah(String teks) {
  final angka = teks.replaceAll(RegExp(r'[^0-9]'), '');
  if (angka.isEmpty) return null;
  return int.tryParse(angka);
}

/// Mengubah teks desimal Indonesia (`5,3` atau `5.3`) menjadi mili-unit
/// (gram untuk berat). Maksimal 3 angka di belakang koma.
int? parseDesimalMilli(String teks) {
  final t = teks.trim().replaceAll(' ', '').replaceAll('.', ',');
  final m = RegExp(r'^(\d+)(?:,(\d{0,3}))?$').firstMatch(t);
  if (m == null) return null;
  final bulat = int.parse(m[1]!);
  final pecahan = (m[2] ?? '').padRight(3, '0');
  return bulat * 1000 + int.parse(pecahan.isEmpty ? '0' : pecahan);
}
