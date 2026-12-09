import 'package:beresin_laundry/domain/bayar/aturan_bayar.dart';
import 'package:beresin_laundry/domain/order/tidak_diambil.dart';
import 'package:flutter_test/flutter_test.dart';

/// US-801, 802, 805, P-23, P-24 (aturan bayar) dan US-704 (penanda belum
/// diambil).
void main() {
  const tunai = MetodeBayar.tunai;

  group('US-801 pembayaran saat order', () {
    test('KP3: tunai menampilkan kembalian', () {
      const b = InputBayar(metode: tunai, nominalRp: 35000, diterimaRp: 50000);
      expect(b.kembalianRp, 15000);
      expect(AturanBayar.validasiLunas(b, 35000), isNull);
    });

    test('KP3: Lunas dengan nominal kurang dari tagihan ditolak', () {
      expect(
        AturanBayar.validasiLunas(
          const InputBayar(metode: tunai, nominalRp: 30000),
          35000,
        ),
        isNotNull,
      );
      expect(
        AturanBayar.validasiLunas(
          const InputBayar(metode: tunai, nominalRp: 35000, diterimaRp: 30000),
          35000,
        ),
        contains('kurang'),
      );
    });

    test('KP2: non-tunai tanpa kembalian', () {
      const b = InputBayar(
        metode: MetodeBayar.qris,
        nominalRp: 35000,
        diterimaRp: 50000,
      );
      expect(b.kembalianRp, 0);
    });

    test('KP4 (UF-02): Lunas Tunai Pas', () {
      final p = PilihanBayar.lunasTunaiPas(35000);
      expect(p.waktu, WaktuBayar.lunas);
      expect(p.jenis, JenisBayar.lunas);
      expect(p.bayar!.kembalianRp, 0);
      expect(p.validasi(35000), isNull);
    });

    test('P-24: DP bebas, > Rp 0 dan < total', () {
      InputBayar dp(int n) => InputBayar(metode: tunai, nominalRp: n);
      expect(AturanBayar.validasiDp(dp(1000), 35000), isNull);
      expect(AturanBayar.validasiDp(dp(34999), 35000), isNull);
      expect(AturanBayar.validasiDp(dp(0), 35000), isNotNull);
      expect(AturanBayar.validasiDp(dp(35000), 35000), contains('Lunas'));
    });

    test('Bayar saat ambil tanpa pembayaran', () {
      const p = PilihanBayar.saatAmbil();
      expect(p.jenis, isNull);
      expect(p.validasi(35000), isNull);
    });
  });

  group('US-802 pembayaran bertahap & piutang', () {
    test('KP1: tidak melebihi sisa; pas sisa = pelunasan', () {
      const b = InputBayar(metode: tunai, nominalRp: 25000);
      expect(AturanBayar.validasiTambahan(b, 25000), isNull);
      expect(AturanBayar.jenisTambahan(25000, 25000), JenisBayar.pelunasan);
      expect(AturanBayar.jenisTambahan(10000, 25000), JenisBayar.tambahan);
      expect(AturanBayar.validasiTambahan(b, 20000), contains('sisa'));
      expect(AturanBayar.validasiTambahan(b, 0), contains('lunas'));
    });

    test('status bayar', () {
      expect(AturanBayar.status(35000, 35000), StatusBayar.lunas);
      expect(AturanBayar.status(35000, 10000), StatusBayar.sebagian);
      expect(AturanBayar.status(35000, 0), StatusBayar.belum);
      expect(AturanBayar.status(0, 0), StatusBayar.lunas);
    });

    test('KP2: umur piutang dalam hari kalender', () {
      expect(
        AturanBayar.umurHari(
          DateTime(2027, 1, 11, 23, 50),
          DateTime(2027, 1, 12, 0, 10),
        ),
        1,
      );
      expect(
        AturanBayar.umurHari(
          DateTime(2027, 1, 11, 8),
          DateTime(2027, 1, 11, 20),
        ),
        0,
      );
    });
  });

  test('P-23: pengembalian Rp 0 sampai yang sudah dibayar', () {
    expect(AturanBayar.validasiPengembalian(0, 10000), isNull);
    expect(AturanBayar.validasiPengembalian(10000, 10000), isNull);
    expect(AturanBayar.validasiPengembalian(10001, 10000), isNotNull);
    expect(AturanBayar.validasiPengembalian(-1, 10000), isNotNull);
  });

  group('US-704 penanda belum diambil (bawaan H+7, H+30)', () {
    final est = DateTime(2027, 1, 11, 17);
    PenandaAmbil? p(DateTime t, {bool siap = true}) =>
        AturanTidakDiambil.penanda(
          siapDiambil: siap,
          estimasiNota: est,
          sekarang: t,
          batasBelum: 7,
          batasTindakLanjut: 30,
        );

    test('dihitung dari estimasi selesai', () {
      expect(p(DateTime(2027, 1, 18, 16, 59)), isNull);
      expect(p(DateTime(2027, 1, 18, 17)), PenandaAmbil.belumDiambil);
      expect(p(DateTime(2027, 2, 10, 17)), PenandaAmbil.perluTindakLanjut);
      expect(p(DateTime(2027, 2, 10, 17), siap: false), isNull);
      expect(AturanTidakDiambil.lewatHari(est, DateTime(2027, 2, 10, 17)), 30);
    });
  });
}
