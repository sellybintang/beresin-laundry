import '../kalender/kalender_operasional.dart';

/// Jenis notifikasi papan mesin (US-611, US-614).
enum JenisNotifikasi {
  /// US-611 KP1: "Mesin A selesai — Bu Rina".
  siklusSelesai,

  /// US-611 KP3 / SPEC 7.1 / Q-05: 10 menit setelah waktu selesai bila
  /// belum ditekan Selesai (TC-25).
  pengingatSelesai,

  /// US-614: mesin aktif kosong > 10 menit di jam buka padahal ada antrian.
  mesinKosong,
}

/// Satu notifikasi yang harus terjadwal di HP.
class NotifikasiTerjadwal {
  const NotifikasiTerjadwal({
    required this.kunci,
    required this.jenis,
    required this.waktu,
    required this.judul,
    required this.isi,
  });

  /// Kunci stabil, mis. `selesai|<id siklus>`. Menentukan [id].
  final String kunci;
  final JenisNotifikasi jenis;
  final DateTime waktu;
  final String judul;
  final String isi;

  /// Id notifikasi Android (31 bit, FNV-1a dari [kunci]) agar penjadwalan
  /// ulang mengganti notifikasi yang sama, bukan menambah.
  int get id => idDariKunci(kunci);

  /// Notifikasi uji dari Pengaturan; tidak dibatalkan saat penyelarasan.
  static const kunciUji = 'uji';
  static final idUji = idDariKunci(kunciUji);

  static int idDariKunci(String kunci) {
    var h = 0x811c9dc5;
    for (final c in kunci.codeUnits) {
      h ^= c;
      h = (h * 0x01000193) & 0xffffffff;
    }
    return h & 0x7fffffff;
  }

  @override
  String toString() => '$jenis ${waktu.toIso8601String()} $judul — $isi';
}

/// Keadaan satu mesin yang dibutuhkan untuk menyusun notifikasi.
class MesinNotif {
  const MesinNotif({
    required this.id,
    required this.nama,
    required this.aktif,
    required this.durasiMenit,
    this.berjalan,
    this.antrianMulai,
    this.kosongSejak,
  });

  final String id;
  final String nama;
  final bool aktif;
  final int durasiMenit;

  /// Siklus yang sedang berjalan di mesin ini.
  final SiklusNotif? berjalan;

  /// Waktu mulai rencana siklus pertama di antrian mesin ini (`null` =
  /// antrian kosong).
  final DateTime? antrianMulai;

  /// Sejak kapan mesin kosong **dan** sudah ada cucian menunggu: yang paling
  /// akhir dari selesai siklus terakhir di mesin ini dan order antrian paling
  /// awal dibuat.
  final DateTime? kosongSejak;
}

class SiklusNotif {
  const SiklusNotif({
    required this.id,
    required this.mulai,
    required this.namaPelanggan,
    required this.noNota,
  });
  final String id;
  final DateTime mulai;
  final String namaPelanggan;
  final String noNota;
}

/// Menyusun daftar notifikasi yang harus terjadwal pada saat [sekarang].
///
/// Dart murni dan pasti (tanpa membaca jam): hasilnya dibandingkan dengan
/// notifikasi yang sudah terjadwal di HP, lalu yang kurang dijadwalkan dan
/// yang tidak perlu dibatalkan. Hanya notifikasi di masa depan yang disusun;
/// yang sudah lewat sudah dimunculkan Android.
class RencanaNotifikasi {
  const RencanaNotifikasi(this.kalender);

  final KalenderOperasional kalender;

  /// SPEC 7.1 / Q-05.
  static const pengingatMenit = 10;

  /// US-614: kosong lebih dari 10 menit; maksimal 1× per 30 menit per mesin.
  static const kosongMenit = 10;
  static const ulangKosongMenit = 30;

  /// Jumlah pengingat mesin kosong yang disiapkan ke depan. Selama aplikasi
  /// dibuka, daftar ini diperbarui setiap 5 menit.
  static const maksPengingatKosong = 4;

  List<NotifikasiTerjadwal> susun({
    required List<MesinNotif> mesin,
    required DateTime sekarang,
  }) {
    final hasil = <NotifikasiTerjadwal>[];
    for (final m in mesin) {
      final b = m.berjalan;
      if (b != null) {
        final selesai = _tambah(b.mulai, m.durasiMenit);
        if (selesai.isAfter(sekarang)) {
          hasil.add(
            NotifikasiTerjadwal(
              kunci: 'selesai|${b.id}',
              jenis: JenisNotifikasi.siklusSelesai,
              waktu: selesai,
              judul: '${m.nama} selesai — ${b.namaPelanggan}',
              isi: '${b.noNota}. Keluarkan cucian lalu tekan Selesai.',
            ),
          );
        }
        final ingat = _tambah(selesai, pengingatMenit);
        if (ingat.isAfter(sekarang)) {
          hasil.add(
            NotifikasiTerjadwal(
              kunci: 'ingat|${b.id}',
              jenis: JenisNotifikasi.pengingatSelesai,
              waktu: ingat,
              judul: '${m.nama} sudah selesai',
              isi: 'Tekan Selesai agar antrian akurat.',
            ),
          );
        }
        continue;
      }
      if (!m.aktif || m.antrianMulai == null || m.kosongSejak == null) {
        continue;
      }
      // Waktu kosong hanya dihitung di jam buka (US-614 KP1).
      var t = kalender.tambahMenitOperasional(m.kosongSejak!, kosongMenit);
      var n = 0;
      var putaran = 0;
      while (n < maksPengingatKosong && putaran < 500) {
        putaran++;
        if (t.isAfter(sekarang) && !t.isBefore(m.antrianMulai!)) {
          hasil.add(
            NotifikasiTerjadwal(
              kunci: 'kosong|${m.id}|${t.millisecondsSinceEpoch}',
              jenis: JenisNotifikasi.mesinKosong,
              waktu: t,
              judul: '${m.nama} kosong',
              isi: 'Masih ada cucian di antrian. Tekan Mulai.',
            ),
          );
          n++;
        }
        t = kalender.tambahMenitOperasional(t, ulangKosongMenit);
      }
    }
    hasil.sort((a, b) => a.waktu.compareTo(b.waktu));
    return hasil;
  }

  static DateTime _tambah(DateTime t, int menit) =>
      DateTime(t.year, t.month, t.day, t.hour, t.minute + menit, t.second);
}
