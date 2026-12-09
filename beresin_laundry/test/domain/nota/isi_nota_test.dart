import 'dart:typed_data';

import 'package:beresin_laundry/domain/bayar/aturan_bayar.dart';
import 'package:beresin_laundry/domain/nota/escpos.dart';
import 'package:beresin_laundry/domain/nota/isi_nota.dart';
import 'package:flutter_test/flutter_test.dart';

/// US-1102..1105, P-08, P-25: isi nota & perintah printer.
void main() {
  const usaha = UsahaNota(
    nama: 'Laundry Bu Rina',
    alamat: 'Jl. Melati 3',
    noHp: '081234567890',
    syarat: 'Cucian tidak diambil 30 hari bukan tanggung jawab kami.',
  );
  final order = OrderNota(
    noNota: 'BRS-20270111-0001',
    dibuat: DateTime(2027, 1, 11, 8, 15),
    namaPelanggan: 'Bu Rina',
    noHp: '08123456789',
    kelas: 'Reguler',
    item: const [
      ItemNota(
        nama: 'Cuci Setrika',
        jumlah: '5 kg',
        hargaRp: 7000,
        subtotalRp: 35000,
      ),
    ],
    subtotalRp: 35000,
    totalRp: 35000,
    pembayaran: [
      BayarNota(
        jenis: JenisBayar.dp,
        metode: MetodeBayar.tunai,
        nominalRp: 10000,
        waktu: DateTime(2027, 1, 11, 8, 15),
        diterimaRp: 20000,
        kembalianRp: 10000,
      ),
    ],
    noAntrian: 3,
    estimasi: DateTime(2027, 1, 12, 17),
    kondisi: const ['Luntur'],
    jumlahPotong: 20,
  );

  test('P-08: no. HP disamarkan sebagian', () {
    expect(samarkanHp('08123456789'), '0812****789');
    expect(samarkanHp('081234567890'), '0812*****890');
  });

  test('US-1102 KP1: isi nota terima 58 mm (32 kolom)', () {
    final t = TataNota.teks(NotaTerima.susun(usaha, order), 32);
    for (final b in t) {
      expect(b.length, lessThanOrEqualTo(32), reason: b);
    }
    final s = t.join('\n');
    expect(s, contains('Laundry Bu Rina'));
    expect(s, contains('HP 081234567890'));
    expect(s, contains('BRS-20270111-0001'));
    expect(s, contains('11/01/27 08.15'));
    expect(s, contains('0812****789'));
    expect(
      t.firstWhere((b) => b.startsWith('No. HP')),
      endsWith('0812****789'),
    );
    expect(s, contains('5 kg x Rp 7.000'));
    expect(s, contains('TOTAL'));
    expect(s, contains('Rp 35.000'));
    expect(s, contains('DP Tunai'));
    expect(s, contains('Sisa tagihan'));
    expect(s, contains('Rp 25.000'));
    expect(s, contains('BELUM LUNAS (DP)'));
    expect(s, contains('No. Antrian 3'));
    expect(s, contains('Sel, 12 Jan 2027 17.00'));
    expect(s, contains('Kondisi: Luntur'));
    expect(s, contains('20 potong'));
    expect(s, contains('tanggung jawab'));
    expect(s, isNot(contains('CETAK ULANG')));
  });

  test('US-1105: cetak ulang bertanda', () {
    final s = TataNota.teks(
      NotaTerima.susun(usaha, order, cetakUlang: true),
      48,
    ).join('\n');
    expect(s, contains('*** CETAK ULANG ***'));
  });

  test('US-1103: label per kantong', () {
    final s = TataNota.teks(
      LabelCucian.susun(order, kantong: 2, jumlahKantong: 3),
      32,
    ).join('\n');
    expect(s, contains('BRS-20270111-0001'));
    expect(s, contains('Bu Rina'));
    expect(s, contains('Reguler'));
    expect(s, contains('Kantong 2 dari 3'));
    expect(LabelCucian.validasiJumlah(0), isNotNull);
    expect(LabelCucian.validasiJumlah(3), isNull);
  });

  test('US-1104: nota pengambilan LUNAS', () {
    final s = TataNota.teks(
      NotaPengambilan.susun(
        usaha,
        order,
        diambilPada: DateTime(2027, 1, 13, 10),
        pengambil: 'Pak Budi',
        diterimaSaatAmbil: [
          BayarNota(
            jenis: JenisBayar.pelunasan,
            metode: MetodeBayar.transfer,
            nominalRp: 25000,
            waktu: DateTime(2027, 1, 13, 10),
          ),
        ],
      ),
      32,
    ).join('\n');
    expect(s, contains('NOTA PENGAMBILAN'));
    expect(s, contains('13/01/27 10.00'));
    expect(s, contains('Pak Budi'));
    expect(s, contains('Dibayar Transfer'));
    expect(s, contains('LUNAS'));
  });

  test('P-25: S&K bawaan mengikuti batas hari; kosong = tanpa S&K', () {
    expect(SyaratNota.berlaku(null, 30), contains('lebih dari 30 hari'));
    expect(SyaratNota.berlaku(null, 45), contains('lebih dari 45 hari'));
    expect(SyaratNota.berlaku('', 30), '');
    expect(SyaratNota.berlaku(' Teks saya ', 30), 'Teks saya');
  });

  test('tata letak: bungkus kata & dua kolom panjang', () {
    expect(TataNota.bungkus('satu dua tiga empat', 9), [
      'satu dua',
      'tiga',
      'empat',
    ]);
    final b = TataNota.teks([
      const DuaKolomNota(
        'Pelanggan',
        'Nama Pelanggan Yang Sangat Panjang Sekali',
      ),
    ], 32);
    for (final x in b) {
      expect(x.length, lessThanOrEqualTo(32));
    }
    expect(TataNota.ascii('Rina · 2×'), 'Rina - 2x');
  });

  test('ESC/POS: inisialisasi, teks, potong', () {
    final byte = EscPos.dokumen(
      TataNota.baris(const [TeksNota('Halo', tebal: true)], 32),
    );
    expect(byte.sublist(0, 2), [0x1B, 0x40]);
    expect(String.fromCharCodes(byte), contains('Halo'));
    expect(byte.sublist(byte.length - 4), [0x1D, 0x56, 0x42, 0x00]);
  });

  test('ESC/POS: logo raster 1 bit', () {
    // 2x1 piksel: hitam, putih transparan.
    final rgba = Uint8List.fromList([0, 0, 0, 255, 0, 0, 0, 0]);
    final g = GambarRaster.dariRgba(rgba, 2, 1);
    expect(g.lebar, 8);
    expect(g.data, [0x80]);
    final r = EscPos.raster(g);
    expect(r.sublist(0, 8), [0x1D, 0x76, 0x30, 0x00, 1, 0, 1, 0]);
  });
}
