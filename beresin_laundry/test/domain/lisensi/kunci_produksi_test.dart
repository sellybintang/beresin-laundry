import 'package:beresin_laundry/domain/lisensi/kunci_lisensi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lisensi/lisensi.dart';

/// Kunci publik produksi (P-27) terpasang & LT-09 di aplikasi: kode dari
/// kunci uji ditolak verifikator produksi.
void main() {
  test('kunci publik produksi terisi 32 byte', () async {
    expect(kunciPublikProduksiHex, hasLength(64));
    expect(await KunciLisensi.verifikator(produksi: true), isA<Verifikator>());
  });

  test('LT-09 build prod menolak kode dari kunci uji', () async {
    const no = 'BL-4QZ7M-8KD2Z';
    final id = await IdPerangkat.dariAndroidId('hp-uji');
    final kode = await (await KunciUji.penandatangan()).buatKode(
      noLisensi: no,
      idPerangkat: id,
    );
    final uji = await (await KunciLisensi.verifikator(produksi: false))
        .periksa(noLisensi: no, kode: kode, idPerangkat: id);
    expect(uji, isA<Aktif>());
    final prod = await (await KunciLisensi.verifikator(produksi: true))
        .periksa(noLisensi: no, kode: kode, idPerangkat: id);
    expect(prod, isA<KodeTidakValid>());
  });
}
