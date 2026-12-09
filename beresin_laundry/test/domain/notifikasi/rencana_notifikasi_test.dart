import 'package:beresin_laundry/domain/notifikasi/rencana_notifikasi.dart';
import 'package:beresin_laundry/domain/order/tenggat.dart';
import 'package:flutter_test/flutter_test.dart';

import '../antrian/simulasi.dart';

/// US-611 (notifikasi siklus selesai), US-614 (pengingat mesin kosong),
/// BR-PRC-03 / P-21 (penanda tenggat). TC-25 ada di
/// `test/domain/antrian/penjadwal_antrian_test.dart`.
void main() {
  final rencana = RencanaNotifikasi(kalenderS0);

  MesinNotif kosong({DateTime? sejak, DateTime? antrian, bool aktif = true}) =>
      MesinNotif(
        id: 'A',
        nama: 'Mesin A',
        aktif: aktif,
        durasiMenit: 50,
        kosongSejak: sejak,
        antrianMulai: antrian,
      );

  group('US-614 pengingat mesin kosong', () {
    test('kosong > 10 menit di jam buka, lalu tiap 30 menit', () {
      final n = rencana.susun(
        sekarang: h(0, 9),
        mesin: [kosong(sejak: h(0, 9), antrian: h(0, 9))],
      );
      expect(n.map((x) => x.waktu), [
        h(0, 9, 10),
        h(0, 9, 40),
        h(0, 10, 10),
        h(0, 10, 40),
      ]);
      expect(n.first.jenis, JenisNotifikasi.mesinKosong);
      expect(n.first.judul, 'Mesin A kosong');
    });

    test('jadwal tetap saat disusun ulang 5 menit kemudian (tidak dobel)', () {
      final a = rencana.susun(
        sekarang: h(0, 9),
        mesin: [kosong(sejak: h(0, 9), antrian: h(0, 9))],
      );
      final b = rencana.susun(
        sekarang: h(0, 9, 5),
        mesin: [kosong(sejak: h(0, 9), antrian: h(0, 9, 5))],
      );
      expect(b.first.id, a.first.id);
      expect(b.first.waktu, h(0, 9, 10));
    });

    test('hanya dihitung di jam buka: kosong 19.55 → besok 08.05', () {
      final n = rencana.susun(
        sekarang: h(0, 19, 55),
        mesin: [kosong(sejak: h(0, 19, 55), antrian: h(0, 19, 55))],
      );
      expect(n.first.waktu, h(1, 8, 5));
    });

    test('antrian baru bisa mulai besok (aturan jam tutup) → tidak '
        'diingatkan sebelum itu', () {
      final n = rencana.susun(
        sekarang: h(0, 19, 30),
        mesin: [kosong(sejak: h(0, 19, 30), antrian: h(1, 8))],
      );
      expect(n.first.waktu, h(1, 8, 10));
    });

    test('tanpa antrian, mesin rusak, atau mesin berjalan → tidak ada', () {
      expect(
        rencana.susun(
          sekarang: h(0, 9),
          mesin: [kosong(sejak: h(0, 9))],
        ),
        isEmpty,
      );
      expect(
        rencana.susun(
          sekarang: h(0, 9),
          mesin: [kosong(sejak: h(0, 9), antrian: h(0, 9), aktif: false)],
        ),
        isEmpty,
      );
      final berjalan = rencana.susun(
        sekarang: h(0, 9),
        mesin: [
          MesinNotif(
            id: 'A',
            nama: 'Mesin A',
            aktif: true,
            durasiMenit: 50,
            kosongSejak: h(0, 8),
            antrianMulai: h(0, 9, 50),
            berjalan: SiklusNotif(
              id: 's1',
              mulai: h(0, 9),
              namaPelanggan: 'Pak Budi',
              noNota: 'BRS-1',
            ),
          ),
        ],
      );
      expect(berjalan.map((x) => x.jenis), [
        JenisNotifikasi.siklusSelesai,
        JenisNotifikasi.pengingatSelesai,
      ]);
    });
  });

  test('id notifikasi stabil dan positif 31 bit', () {
    final a = NotifikasiTerjadwal.idDariKunci('selesai|abc');
    expect(a, NotifikasiTerjadwal.idDariKunci('selesai|abc'));
    expect(a, isNot(NotifikasiTerjadwal.idDariKunci('ingat|abc')));
    expect(a, inInclusiveRange(0, 0x7fffffff));
  });

  group('BR-PRC-03 penanda tenggat (P-21)', () {
    List<PenandaTenggat> p(
      DateTime sekarang, {
      String status = 'diproses',
      bool berisiko = false,
    }) => AturanTenggat.penanda(
      status: status,
      estimasiNota: h(0, 17),
      berisikoTerlambat: berisiko,
      sekarang: sekarang,
    );

    test('lebih dari 2 jam sebelum estimasi → tanpa penanda', () {
      expect(p(h(0, 14, 59)), isEmpty);
    });
    test('≤ 2 jam sebelum estimasi → Mendekati tenggat', () {
      expect(p(h(0, 15)), [PenandaTenggat.mendekati]);
      expect(p(h(0, 17)), [PenandaTenggat.mendekati]);
    });
    test('lewat estimasi, belum Siap Diambil → Terlambat', () {
      expect(p(h(0, 17, 1)), [PenandaTenggat.terlambat]);
      expect(p(h(0, 17, 1), status: 'antri'), [PenandaTenggat.terlambat]);
    });
    test('Siap Diambil / Selesai / Dibatalkan → tanpa penanda', () {
      for (final s in ['siap_diambil', 'selesai', 'dibatalkan']) {
        expect(p(h(1, 9), status: s), isEmpty);
      }
    });
    test('Berisiko Terlambat tetap tampil bersama Mendekati', () {
      expect(p(h(0, 9), berisiko: true), [PenandaTenggat.berisiko]);
      expect(p(h(0, 16), berisiko: true), [
        PenandaTenggat.mendekati,
        PenandaTenggat.berisiko,
      ]);
    });
  });
}
