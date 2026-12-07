import 'package:beresin_laundry/data/db/app_database.dart';
import 'package:beresin_laundry/data/repository/master_repository.dart';
import 'package:beresin_laundry/data/repository/pengaturan_repository.dart';
import 'package:beresin_laundry/domain/kalender/aturan_jam_tutup.dart';
import 'package:beresin_laundry/domain/kalender/jam_buka.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late PengaturanRepository repo;
  late MasterRepository master;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = PengaturanRepository(db);
    master = MasterRepository(db);
  });
  tearDown(() => db.close());

  Matcher galat(String isi) => throwsA(
    isA<GalatValidasi>().having((e) => e.pesan, 'pesan', contains(isi)),
  );

  group('US-203 profil usaha', () {
    test('tersimpan & no. HP dinormalisasi', () async {
      await repo.simpanProfil(
        namaLaundry: '  Laundry Bu Rina ',
        alamat: 'Jl. Melati 3',
        noHp: '+62 812-3456-7890',
        catatanKakiNota:
            'Cucian tidak diambil 30 hari bukan tanggung jawab kami',
        prefixNota: 'lbr',
      );
      final p = await repo.ambilPengaturan();
      expect(p.namaLaundry, 'Laundry Bu Rina');
      expect(p.noHp, '081234567890');
      expect(p.prefixNota, 'LBR');
    });

    test('nama wajib', () {
      expect(repo.simpanProfil(namaLaundry: ' '), galat('Nama laundry wajib'));
    });
  });

  group('US-204 jam operasional & libur', () {
    test('ubah per hari & tandai tutup', () async {
      final jam = {
        for (var h = 1; h <= 6; h++)
          h: const JamBuka(bukaMenit: 420, tutupMenit: 1260),
        7: const JamBuka.libur(),
      };
      await repo.simpanJamOperasional(jam);
      final kal = await repo.ambilKalender();
      expect(kal.jamHari(1), const JamBuka(bukaMenit: 420, tutupMenit: 1260));
      expect(kal.isHariLibur(DateTime(2027, 1, 17)), isTrue); // Minggu
    });

    test('jam tutup sebelum buka ditolak', () {
      final jam = {for (var h = 1; h <= 7; h++) h: JamBuka.bawaan};
      jam[3] = const JamBuka(bukaMenit: 1000, tutupMenit: 900);
      expect(
        repo.simpanJamOperasional(jam),
        galat('Jam tutup harus setelah jam buka'),
      );
    });

    test('semua hari tutup ditolak', () {
      expect(
        repo.simpanJamOperasional({
          for (var h = 1; h <= 7; h++) h: const JamBuka.libur(),
        }),
        galat('Minimal satu hari'),
      );
    });

    test('libur khusus masuk kalender; tidak boleh dobel', () async {
      await repo.tambahHariLibur(DateTime(2027, 3, 20), 'Idul Fitri');
      final kal = await repo.ambilKalender();
      expect(kal.isHariLibur(DateTime(2027, 3, 20)), isTrue);
      await expectLater(
        repo.tambahHariLibur(DateTime(2027, 3, 20), 'x'),
        galat('sudah ada'),
      );
      await repo.hapusHariLibur('2027-03-20');
      expect(
        (await repo.ambilKalender()).isHariLibur(DateTime(2027, 3, 20)),
        isFalse,
      );
    });
  });

  group('US-205 aturan jam tutup & horizon', () {
    test('tersimpan', () async {
      await repo.simpanAturanAntrian(
        aturan: const PengaturanJamTutup(
          aturan: AturanJamTutup.toleransi,
          toleransiMenit: 45,
        ),
        horizonHari: 90,
      );
      final p = await repo.ambilPengaturan();
      expect(p.aturanJamTutup, 'toleransi');
      expect(p.toleransiMenit, 45);
      expect(p.horizonAntrianHari, 90);
    });

    test('bebas tidak mengubah toleransi tersimpan', () async {
      await repo.simpanAturanAntrian(
        aturan: const PengaturanJamTutup(
          aturan: AturanJamTutup.bebas,
          toleransiMenit: 0,
        ),
        horizonHari: 60,
      );
      final p = await repo.ambilPengaturan();
      expect(p.aturanJamTutup, 'bebas');
      expect(p.toleransiMenit, 30);
    });

    test('horizon di luar 7–180 ditolak', () {
      expect(
        repo.simpanAturanAntrian(
          aturan: const PengaturanJamTutup(),
          horizonHari: 200,
        ),
        galat('antara 7 dan 180'),
      );
    });
  });

  group('US-206 batas tidak diambil', () {
    test('tersimpan bila batas kedua > pertama', () async {
      await repo.simpanBatasTidakDiambil(
        belumDiambilHari: 5,
        tindakLanjutHari: 20,
      );
      final p = await repo.ambilPengaturan();
      expect((p.batasBelumDiambilHari, p.batasTindakLanjutHari), (5, 20));
    });
    test('ditolak bila tidak', () {
      expect(
        repo.simpanBatasTidakDiambil(
          belumDiambilHari: 10,
          tindakLanjutHari: 10,
        ),
        galat('harus lebih lama'),
      );
    });
  });

  group('US-202 wizard', () {
    test('tidak bisa selesai tanpa nama & mesin (KP2)', () async {
      await expectLater(repo.selesaikanSetup(), galat('Nama laundry wajib'));
      await repo.simpanProfil(namaLaundry: 'Laundry A');
      await expectLater(repo.selesaikanSetup(), galat('minimal 1 mesin'));
      await master.tambahMesin(
        nama: 'Mesin A',
        kapasitasG: 8000,
        durasiMenit: 50,
      );
      await repo.selesaikanSetup();
      expect((await repo.ambilPengaturan()).setupSelesai, isTrue);
    });

    test('langkah wizard tersimpan', () async {
      await repo.simpanLangkahSetup(2);
      expect((await repo.ambilPengaturan()).langkahSetup, 2);
    });
  });

  group('master untuk wizard', () {
    test('mesin bernomor urut & validasi', () async {
      await master.tambahMesin(nama: 'A', kapasitasG: 8000, durasiMenit: 50);
      await master.tambahMesin(nama: 'B', kapasitasG: 10000, durasiMenit: 60);
      final mesin = await master.pantauMesin().first;
      expect(mesin.map((m) => (m.nama, m.urutan)), [('A', 1), ('B', 2)]);
      await expectLater(
        master.tambahMesin(nama: 'C', kapasitasG: 0, durasiMenit: 50),
        galat('Kapasitas'),
      );
      await master.hapusMesin(mesin.first.id);
      expect(await master.pantauMesin().first, hasLength(1));
    });

    test('harga layanan harus > 0', () async {
      await expectLater(
        master.ubahHargaLayanan('layanan-cs', 0),
        galat('lebih dari Rp 0'),
      );
      await master.ubahHargaLayanan('layanan-cs', 8000);
      final l = (await master.pantauLayanan().first).firstWhere(
        (x) => x.layanan.id == 'layanan-cs',
      );
      expect(l.layanan.hargaRp, 8000);
    });
  });

  group('US-201 PIN tersimpan sebagai hash', () {
    test('simpan & catat gagal', () async {
      await repo.simpanPin(hash: 'h', salt: 's');
      await repo.catatPinGagal(jumlahGagal: 5, terkunciSampai: DateTime(2027));
      var p = await repo.ambilPengaturan();
      expect(p.pinGagal, 5);
      expect(p.pinTerkunciSampai, isNotNull);
      await repo.resetPinGagal();
      p = await repo.ambilPengaturan();
      expect((p.pinGagal, p.pinTerkunciSampai), (0, null));
    });
  });
}
