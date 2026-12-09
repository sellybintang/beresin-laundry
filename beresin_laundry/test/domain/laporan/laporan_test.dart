import 'package:beresin_laundry/domain/laporan/laporan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Senin 4 Jan 2027, Rabu 6 Jan 2027.
  final senin = DateTime(2027, 1, 4, 9);
  final rabu = DateTime(2027, 1, 6, 15);

  test('RB-15 (US-1002 KP2): order 50 rb Senin, DP 20 rb Senin, '
      'pelunasan 30 rb Rabu', () {
    final order = [OrderLaporan(dibuatPada: senin, totalRp: 50000)];
    final bayar = [
      BayarLaporan(
        dibayarPada: senin,
        jenis: 'dp',
        metode: 'tunai',
        nominalRp: 20000,
      ),
      BayarLaporan(
        dibayarPada: rabu,
        jenis: 'pelunasan',
        metode: 'qris',
        nominalRp: 30000,
      ),
    ];
    RingkasanLaporan pada(DateTime t) => HitungLaporan.hitung(
      periode: Periode.hariIni(t),
      order: order,
      bayar: bayar,
      pengeluaran: const [],
    );
    final s = pada(senin);
    expect(s.omzetRp, 50000);
    expect(s.uangMasukRp, 20000);
    final r = pada(rabu);
    expect(r.omzetRp, 0);
    expect(r.uangMasukRp, 30000);
    expect(r.uangMasukPerMetode, {'qris': 30000});
    // Selasa: nol semua.
    expect(pada(DateTime(2027, 1, 5)).uangMasukRp, 0);
  });

  test('order batal tidak masuk omzet; bayar batal tidak dihitung; '
      'pengembalian mengurangi uang masuk (P-23)', () {
    final s = HitungLaporan.hitung(
      periode: Periode(senin, rabu),
      order: [
        OrderLaporan(dibuatPada: senin, totalRp: 40000, dibatalkan: true),
        OrderLaporan(dibuatPada: rabu, totalRp: 25000, beratG: 3500),
      ],
      bayar: [
        BayarLaporan(
          dibayarPada: senin,
          jenis: 'lunas',
          metode: 'tunai',
          nominalRp: 40000,
        ),
        BayarLaporan(
          dibayarPada: rabu,
          jenis: 'pengembalian',
          metode: 'tunai',
          nominalRp: 35000,
        ),
        BayarLaporan(
          dibayarPada: rabu,
          jenis: 'lunas',
          metode: 'transfer',
          nominalRp: 25000,
          dibatalkan: true,
        ),
      ],
      pengeluaran: const [
        PengeluaranLaporan(
          tanggal: '2027-01-05',
          kategori: 'Deterjen',
          nominalRp: 3000,
        ),
        PengeluaranLaporan(
          tanggal: '2027-01-06',
          kategori: 'Listrik',
          nominalRp: 1000,
          dibatalkan: true,
        ),
        PengeluaranLaporan(
          tanggal: '2027-01-07',
          kategori: 'Gas',
          nominalRp: 9999,
        ),
      ],
    );
    expect(s.jumlahOrder, 1);
    expect(s.beratG, 3500);
    expect(s.omzetRp, 25000);
    expect(s.uangMasukRp, 5000);
    expect(s.pengeluaranRp, 3000);
    expect(s.pengeluaranPerKategori, {'Deterjen': 3000});
    expect(s.labaRp, 2000);
  });

  test('periode bawaan', () {
    final t = DateTime(2027, 1, 20, 22);
    expect(Periode.tujuhHari(t).dari, DateTime(2027, 1, 14));
    expect(Periode.bulanIni(t).dari, DateTime(2027, 1, 1));
    expect(Periode.hariIni(t).akhir, DateTime(2027, 1, 21));
    expect(() => Periode(t, DateTime(2027, 1, 1)), throwsArgumentError);
  });
}
