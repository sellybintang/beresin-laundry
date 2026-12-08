import 'package:beresin_laundry/domain/harga/harga_order.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const persen50 = BiayaKelas(JenisBiaya.persen, 5000);
  const persen100 = BiayaKelas(JenisBiaya.persen, 10000);

  group('RB-01 berat tertagih', () {
    test('dibulatkan ke atas sesuai aturan pembulatan', () {
      expect(HargaOrder.beratTagihG(3210, 100, 0), 3300);
      expect(HargaOrder.beratTagihG(3300, 100, 0), 3300);
      expect(HargaOrder.beratTagihG(3210, 500, 0), 3500);
      expect(HargaOrder.beratTagihG(3210, 1000, 0), 4000);
    });

    test('tidak kurang dari berat minimal', () {
      expect(HargaOrder.beratTagihG(2000, 100, 3000), 3000);
      expect(HargaOrder.beratTagihG(2950, 100, 3000), 3000);
      expect(HargaOrder.beratTagihG(3010, 100, 3000), 3100);
    });
  });

  group('US-501 KP3 harga per baris', () {
    test('kiloan: max(berat dibulatkan, minimal) × harga/kg', () {
      // Cuci Setrika Rp 7.000/kg, min. 3 kg, ditimbang 5,3 kg, Reguler.
      final h = HargaOrder.hitungItem(
        const MasukanItem.kiloan(
          hargaRp: 7000,
          beratInputG: 5300,
          beratMinimalG: 3000,
        ),
      );
      expect(h.jumlahTagih, 5300);
      expect(h.subtotalRp, 37100);
      expect(h.biayaKelasRp, 0);
      expect(h.totalRp, 37100);
    });

    test('kiloan di bawah minimal ditagih minimal', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.kiloan(
          hargaRp: 6000,
          beratInputG: 2000,
          beratMinimalG: 3000,
        ),
      );
      expect(h.subtotalRp, 18000);
    });

    test('satuan: jumlah × harga, desimal (Karpet 3,5 m² × Rp 15.000)', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.satuan(hargaRp: 15000, jumlahMilli: 3500),
      );
      expect(h.jumlahTagih, 3500);
      expect(h.subtotalRp, 52500);
    });
  });

  group('P-16 biaya kelas per layanan: persen atau nominal', () {
    test('persen dari harga normal (Express +50%)', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.kiloan(
          hargaRp: 7000,
          beratInputG: 3300,
          beratMinimalG: 3000,
          biaya: persen50,
        ),
      );
      expect(h.subtotalRp, 23100);
      expect(h.biayaKelasRp, 11550);
      expect(h.totalRp, 34650); // P-09: tanpa pembulatan otomatis
    });

    test('nominal per kg untuk kiloan (Rp 3.000/kg × 5,3 kg)', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.kiloan(
          hargaRp: 7000,
          beratInputG: 5300,
          biaya: BiayaKelas(JenisBiaya.nominal, 3000),
        ),
      );
      expect(h.biayaKelasRp, 15900);
    });

    test('nominal per kg memakai berat tertagih (minimal 3 kg)', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.kiloan(
          hargaRp: 6000,
          beratInputG: 2000,
          beratMinimalG: 3000,
          biaya: BiayaKelas(JenisBiaya.nominal, 2000),
        ),
      );
      expect(h.biayaKelasRp, 6000);
    });

    test('nominal per satuan (Sepatu 2 pasang + Rp 10.000/pasang)', () {
      final h = HargaOrder.hitungItem(
        const MasukanItem.satuan(
          hargaRp: 30000,
          jumlahMilli: 2000,
          biaya: BiayaKelas(JenisBiaya.nominal, 10000),
        ),
      );
      expect(h.subtotalRp, 60000);
      expect(h.biayaKelasRp, 20000);
    });

    test('persen tidak bulat dibulatkan ke rupiah terdekat', () {
      // 3,5 m² × Rp 15.000 = Rp 52.500; 33,33% = Rp 17.498,25 → 17.498
      final h = HargaOrder.hitungItem(
        const MasukanItem.satuan(
          hargaRp: 15000,
          jumlahMilli: 3500,
          biaya: BiayaKelas(JenisBiaya.persen, 3333),
        ),
      );
      expect(h.biayaKelasRp, 17498);
    });

    test('validasi nilai biaya', () {
      expect(BiayaKelas.validasi(JenisBiaya.persen, -1), isNotNull);
      expect(BiayaKelas.validasi(JenisBiaya.persen, 100001), isNotNull);
      expect(BiayaKelas.validasi(JenisBiaya.persen, 10000), isNull);
      expect(BiayaKelas.validasi(JenisBiaya.nominal, 0), isNull);
    });

    test('kode lama per_kg dibaca sebagai nominal', () {
      expect(JenisBiaya.dariKode('per_kg'), JenisBiaya.nominal);
      expect(JenisBiaya.dariKode('persen'), JenisBiaya.persen);
    });
  });

  group('order multi-layanan & diskon (US-501 KP4, P-17)', () {
    // Cuci Setrika 5 kg (Rp 35.000) + Sepatu 1 pasang (Rp 30.000), Express.
    const item = [
      MasukanItem.kiloan(
        hargaRp: 7000,
        beratInputG: 5000,
        beratMinimalG: 3000,
        biaya: persen50,
      ),
      MasukanItem.satuan(hargaRp: 30000, jumlahMilli: 1000, biaya: persen50),
    ];

    test('biaya kelas berlaku ke kiloan dan satuan', () {
      final h = HargaOrder.hitung(item);
      expect(h.subtotalRp, 65000);
      expect(h.biayaKelasRp, 32500);
      expect(h.totalRp, 97500);
    });

    test('diskon persen dihitung SESUDAH biaya kelas', () {
      final h = HargaOrder.hitung(item, diskon: const Diskon.persen(1000));
      expect(h.sebelumDiskonRp, 97500);
      expect(h.diskonRp, 9750);
      expect(h.totalRp, 87750);
    });

    test('diskon nominal', () {
      final h = HargaOrder.hitung(item, diskon: const Diskon.nominal(7500));
      expect(h.totalRp, 90000);
    });

    test('diskon 100% → total 0; melebihi total ditolak', () {
      expect(
        HargaOrder.hitung(item, diskon: const Diskon.persen(10000)).totalRp,
        0,
      );
      expect(
        HargaOrder.validasiDiskon(const Diskon.nominal(97501), 97500),
        'Diskon melebihi total',
      );
      expect(
        HargaOrder.validasiDiskon(const Diskon.persen(10001), 97500),
        'Diskon maksimal 100%',
      );
      expect(
        () => HargaOrder.hitung(item, diskon: const Diskon.nominal(100000)),
        throwsArgumentError,
      );
    });

    test('Kilat +100% per layanan berbeda', () {
      final h = HargaOrder.hitung(const [
        MasukanItem.kiloan(
          hargaRp: 6000,
          beratInputG: 4000,
          beratMinimalG: 3000,
          biaya: persen100,
        ),
        MasukanItem.satuan(
          hargaRp: 15000,
          jumlahMilli: 2000,
          biaya: BiayaKelas.nol, // karpet tidak dipercepat
        ),
      ]);
      expect(h.subtotalRp, 54000);
      expect(h.biayaKelasRp, 24000);
      expect(h.totalRp, 78000);
    });
  });
}
