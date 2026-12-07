import 'package:beresin_laundry/domain/kalender/aturan_jam_tutup.dart';
import 'package:beresin_laundry/domain/kalender/jam_buka.dart';
import 'package:beresin_laundry/domain/kalender/kalender_operasional.dart';
import 'package:flutter_test/flutter_test.dart';

/// Angka-angka di sini mengikuti SPEC-Antrian bagian 9 (Setup S0):
/// buka setiap hari 08.00–20.00; H = Senin, 11 Januari 2027.
void main() {
  DateTime h(int hariKe, int jam, [int menit = 0]) =>
      DateTime(2027, 1, 11 + hariKe, jam, menit);

  final s0 = KalenderOperasional.setiapHari(JamBuka.bawaan);
  const toleransi30 = PengaturanJamTutup();
  const harusSelesai = PengaturanJamTutup(aturan: AturanJamTutup.harusSelesai);
  const bebas = PengaturanJamTutup(aturan: AturanJamTutup.bebas);

  group('validasi', () {
    test('menolak jam tutup sebelum jam buka', () {
      expect(
        () => KalenderOperasional.setiapHari(
          const JamBuka(bukaMenit: 1200, tutupMenit: 480),
        ),
        throwsArgumentError,
      );
    });

    test('menolak hari yang belum diisi', () {
      expect(
        () => KalenderOperasional(jamPerHari: {1: JamBuka.bawaan}),
        throwsArgumentError,
      );
    });

    test('semua hari tutup → bukaBerikutnya melempar StateError', () {
      final semuaTutup = KalenderOperasional.setiapHari(const JamBuka.libur());
      expect(semuaTutup.adaHariBuka, isFalse);
      expect(() => semuaTutup.bukaBerikutnya(h(0, 10)), throwsStateError);
    });
  });

  group('bukaBerikutnya', () {
    test('di dalam jam buka → waktu itu sendiri', () {
      expect(s0.bukaBerikutnya(h(0, 8, 10)), h(0, 8, 10));
    });

    test('detik dibulatkan ke bawah ke menit', () {
      expect(s0.bukaBerikutnya(DateTime(2027, 1, 11, 9, 30, 45)), h(0, 9, 30));
    });

    test('sebelum buka → jam buka hari yang sama', () {
      expect(s0.bukaBerikutnya(h(0, 6)), h(0, 8));
    });

    test('tepat jam tutup → jam buka hari berikutnya', () {
      expect(s0.bukaBerikutnya(h(0, 20)), h(1, 8));
    });

    test('TC-12: janji 22.00 digeser ke H+1 08.00', () {
      expect(s0.bukaBerikutnya(h(0, 22)), h(1, 8));
    });

    test('melewati Minggu tutup & libur khusus', () {
      final kal = KalenderOperasional(
        jamPerHari: {
          for (var d = 1; d <= 6; d++) d: JamBuka.bawaan,
          7: const JamBuka.libur(),
        },
        liburKhusus: [DateTime(2027, 1, 18)], // Senin
      );
      // Sabtu 16 Jan 21.00 → Minggu tutup, Senin libur khusus → Selasa 08.00
      expect(
        kal.bukaBerikutnya(DateTime(2027, 1, 16, 21)),
        DateTime(2027, 1, 19, 8),
      );
    });
  });

  group('tambahMenitOperasional', () {
    test('TC-01: #1 selesai cuci 09.00 + 8 jam → antrian H 17.00', () {
      expect(s0.tambahMenitOperasional(h(0, 9), 8 * 60), h(0, 17));
    });

    test('TC-02: H+2 13.50 + 8 jam operasional → H+3 09.50', () {
      expect(s0.tambahMenitOperasional(h(2, 13, 50), 8 * 60), h(3, 9, 50));
    });

    test('TC-08: 20.05 + 8 jam mulai H+1 08.00 → H+1 16.00', () {
      expect(s0.tambahMenitOperasional(h(0, 20, 5), 8 * 60), h(1, 16));
    });

    test('TC-15: Setrika Saja H 10.00 + 6 jam → H 16.00', () {
      expect(s0.tambahMenitOperasional(h(0, 10), 6 * 60), h(0, 16));
    });

    test('tepat habis di jam tutup → jam tutup', () {
      expect(s0.tambahMenitOperasional(h(0, 19), 60), h(0, 20));
    });

    test('0 menit → bukaBerikutnya', () {
      expect(s0.tambahMenitOperasional(h(0, 21), 0), h(1, 8));
    });

    test('menit negatif ditolak', () {
      expect(() => s0.tambahMenitOperasional(h(0, 9), -1), throwsArgumentError);
    });
  });

  group('tambahJamKalenderTanpaLibur', () {
    test('TC-01: janji Reguler 48 jam dari Sen 08.10 → Rab 13 Jan 08.10', () {
      expect(s0.tambahJamKalenderTanpaLibur(h(0, 8, 10), 48), h(2, 8, 10));
    });

    test('TC-08: janji 48 jam dari H 19.15 → H+2 19.15', () {
      expect(s0.tambahJamKalenderTanpaLibur(h(0, 19, 15), 48), h(2, 19, 15));
    });

    test(
      'TC-11: Sab 16 Jan 10.00 + 48 jam, Minggu libur → Sel 19 Jan 10.00',
      () {
        final kal = KalenderOperasional(
          jamPerHari: {
            for (var d = 1; d <= 6; d++) d: JamBuka.bawaan,
            7: const JamBuka.libur(),
          },
        );
        expect(
          kal.tambahJamKalenderTanpaLibur(DateTime(2027, 1, 16, 10), 48),
          DateTime(2027, 1, 19, 10),
        );
      },
    );

    test('TC-12: Kilat 6 jam dari 16.00 → 22.00 (sebelum digeser)', () {
      expect(s0.tambahJamKalenderTanpaLibur(h(0, 16), 6), h(0, 22));
    });

    test('mulai di hari libur → dihitung dari 00.00 hari berikutnya', () {
      final kal = KalenderOperasional.setiapHari(
        JamBuka.bawaan,
        liburKhusus: [DateTime(2027, 1, 11)],
      );
      expect(kal.tambahJamKalenderTanpaLibur(h(0, 10), 6), h(1, 6));
    });
  });

  group('waktuMulaiSah (SPEC 2.3)', () {
    test('TC-07: harus selesai — 19.15 + 50 > 20.00 → H+1 08.00', () {
      expect(s0.waktuMulaiSah(h(0, 19, 15), 50, harusSelesai), h(1, 8));
    });

    test('TC-08: toleransi 30 — 19.15 + 50 = 20.05 ≤ 20.30 → 19.15', () {
      expect(s0.waktuMulaiSah(h(0, 19, 15), 50, toleransi30), h(0, 19, 15));
    });

    test('TC-09: toleransi 30 — 19.45 + 50 = 20.35 > 20.30 → H+1 08.00', () {
      expect(s0.waktuMulaiSah(h(0, 19, 45), 50, toleransi30), h(1, 8));
    });

    test('TC-10: bebas — 19.45 tetap boleh mulai', () {
      expect(s0.waktuMulaiSah(h(0, 19, 45), 50, bebas), h(0, 19, 45));
    });

    test('di luar jam buka → mulai pada jam buka berikutnya', () {
      expect(s0.waktuMulaiSah(h(0, 23), 50, toleransi30), h(1, 8));
    });

    test('durasi tidak pernah muat → StateError', () {
      final pendek = KalenderOperasional.setiapHari(
        const JamBuka(bukaMenit: 480, tutupMenit: 540),
      );
      expect(
        () => pendek.waktuMulaiSah(h(0, 8), 120, harusSelesai),
        throwsStateError,
      );
    });
  });

  group('TC-21: kuota siklus harian S0 (buka 720 menit)', () {
    final hari = h(0, 0);
    final kasus = <(String, PengaturanJamTutup, int, int)>[
      ('harus selesai, 50 mnt', harusSelesai, 50, 14),
      ('harus selesai, 60 mnt', harusSelesai, 60, 12),
      ('toleransi 30, 50 mnt', toleransi30, 50, 15),
      ('toleransi 30, 60 mnt', toleransi30, 60, 12),
      ('bebas, 50 mnt', bebas, 50, 15),
      ('bebas, 60 mnt', bebas, 60, 12),
    ];
    for (final (nama, aturan, durasi, kuota) in kasus) {
      test(nama, () {
        expect(s0.kuotaSiklusHarian(hari, durasi, aturan), kuota);
      });
    }

    test('total mesin A, B (50) + C (60)', () {
      int total(PengaturanJamTutup a) =>
          s0.kuotaSiklusHarian(hari, 50, a) * 2 +
          s0.kuotaSiklusHarian(hari, 60, a);
      expect(total(harusSelesai), 40);
      expect(total(toleransi30), 42);
      expect(total(bebas), 42);
    });

    test('hari libur → 0', () {
      final kal = KalenderOperasional.setiapHari(
        JamBuka.bawaan,
        liburKhusus: [hari],
      );
      expect(kal.kuotaSiklusHarian(hari, 50, toleransi30), 0);
    });
  });
}
