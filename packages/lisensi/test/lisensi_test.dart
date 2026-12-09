// Kasus uji LISENSI bagian 9 yang berada di tingkat kode lisensi.
// LT-01/02/07/10/11 (alur aplikasi) diuji di beresin_laundry.
import 'dart:math';

import 'package:lisensi/lisensi.dart';
import 'package:test/test.dart';

void main() {
  late Penandatangan uji;
  late String idHp;
  late String idHpLain;
  const no = 'BL-4QZ7M-8KD2Z';

  setUpAll(() async {
    uji = await KunciUji.penandatangan();
    idHp = await IdPerangkat.dariAndroidId('a1b2c3d4e5f60718');
    idHpLain = await IdPerangkat.dariAndroidId('ffffeeeeddddcccc');
  });

  Verifikator v1() => Verifikator(uji.kunciPublik, versiMayor: 1);

  group('format kode', () {
    test(
      'ID Perangkat: BRS- + 12 karakter, tetap untuk Android ID sama',
      () async {
        expect(
          idHp,
          matches(RegExp(r'^BRS-[0-9A-Z]{4}-[0-9A-Z]{4}-[0-9A-Z]{4}$')),
        );
        expect(await IdPerangkat.dariAndroidId('a1b2c3d4e5f60718'), idHp);
        expect(IdPerangkat.baku(idHp), idHp);
        expect(IdPerangkat.baku(idHp.toLowerCase().replaceAll('-', ' ')), idHp);
      },
    );

    test('No. Lisensi contoh di dokumen valid; buat() selalu valid', () {
      expect(NoLisensi.baku('BL-4QZ7M-8KD2Z'), 'BL-4QZ7M-8KD2Z');
      final r = Random(1);
      for (var i = 0; i < 50; i++) {
        final n = NoLisensi.buat(r);
        expect(NoLisensi.baku(n), n);
      }
    });

    test('Kode = 107 karakter, 4 pertama = tag ID Perangkat', () async {
      final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
      expect(kode.length, KodeAktivasi.panjang);
      expect(kode.substring(0, 4), idHp.substring(4, 8));
    });

    test('Base32 enkode/dekode bolak-balik', () {
      final b = List.generate(64, (i) => (i * 37) & 0xff);
      expect(Base32.dekode(Base32.enkode(b), 64), b);
    });
  });

  test('LT-01 kode benar untuk HP ini → aktif', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
    final h = await v1().periksa(noLisensi: no, kode: kode, idPerangkat: idHp);
    expect(h, isA<Aktif>());
  });

  test('LT-02 kode milik HP lain → "bukan untuk HP ini"', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHpLain);
    final h = await v1().periksa(noLisensi: no, kode: kode, idPerangkat: idHp);
    // Bila tag kebetulan sama (peluang 1/32^4), tanda tangan tetap gagal.
    expect(h, anyOf(isA<BukanHpIni>(), isA<KodeTidakValid>()));
    expect(const BukanHpIni().pesan, contains('bukan untuk HP ini'));
  });

  test('LT-03 satu karakter kode diubah → "Kode tidak valid"', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
    final i = 50;
    final ganti = kode[i] == 'A' ? 'B' : 'A';
    final rusak = kode.replaceRange(i, i + 1, ganti);
    final h = await v1().periksa(noLisensi: no, kode: rusak, idPerangkat: idHp);
    expect(h, isA<KodeTidakValid>());
    expect(h.pesan, 'Kode aktivasi tidak valid.');
  });

  test('LT-04 No. Lisensi salah ketik → "No. Lisensi tidak valid"', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
    final h = await v1().periksa(
      noLisensi: 'BL-4QZ7M-8KD2X',
      kode: kode,
      idPerangkat: idHp,
    );
    expect(h, isA<NoLisensiTidakValid>());
    expect(h.pesan, startsWith('No. Lisensi tidak valid'));
  });

  test('LT-05 tempel seluruh isi email → kolom terisi benar, aktif', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
    final blok = BlokAktivasi.susun(
      noLisensi: no,
      idPerangkat: idHp,
      kode: kode,
    );
    // Aplikasi email memotong baris kode menjadi dua.
    final tampil = KodeAktivasi.tampil(kode);
    final potong = blok.replaceFirst(
      tampil,
      '${tampil.substring(0, 60)}\n${tampil.substring(60)}',
    );
    final email =
        'Halo Kak, terima kasih sudah membeli BeresIn.\n\n$potong\n\n'
        'Salam,\nBeresIn\nDikirim dari HP saya';
    final u = BlokAktivasi.urai(email);
    expect(u.noLisensi, no);
    expect(u.kode, kode);
    final h = await v1().periksa(
      noLisensi: u.noLisensi!,
      kode: u.kode!,
      idPerangkat: idHp,
    );
    expect(h, isA<Aktif>());
  });

  test(
    'LT-06 huruf kecil, spasi, O sebagai 0 → dinormalisasi, aktif',
    () async {
      final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
      final ketik = KodeAktivasi.tampil(
        kode,
      ).toLowerCase().replaceAll('0', 'o');
      final h = await v1().periksa(
        noLisensi: ' bl 4qz7m 8kd2z ',
        kode: ketik,
        idPerangkat: idHp,
      );
      expect(h, isA<Aktif>());
      expect((h as Aktif).noLisensi, no);
    },
  );

  test('LT-08 APK v2 dengan kode v1 → "butuh kode upgrade"', () async {
    final kode = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
    final h = await Verifikator(
      uji.kunciPublik,
      versiMayor: 2,
    ).periksa(noLisensi: no, kode: kode, idPerangkat: idHp);
    expect(h, isA<ButuhUpgrade>());
    expect(h.pesan, contains('kode upgrade v2'));
    // US-104 KP2: kode v1 tetap berlaku untuk semua 1.x.
    expect(
      await v1().periksa(noLisensi: no, kode: kode, idPerangkat: idHp),
      isA<Aktif>(),
    );
  });

  test(
    'LT-09 build prod dengan kode dari kunci uji → "Kode tidak valid"',
    () async {
      final prod = await Penandatangan.dariBenih(List.filled(32, 9));
      final kodeUji = await uji.buatKode(noLisensi: no, idPerangkat: idHp);
      final h = await Verifikator(
        prod.kunciPublik,
        versiMayor: 1,
      ).periksa(noLisensi: no, kode: kodeUji, idPerangkat: idHp);
      expect(h, isA<KodeTidakValid>());
    },
  );

  test('LT-12 ID Perangkat salah ketik → ditolak sebelum kode dibuat', () {
    final rusak = '${idHp.substring(0, 13)}${idHp[13] == 'A' ? 'B' : 'A'}';
    expect(IdPerangkat.baku(rusak), isNull);
    expect(IdPerangkat.baku('BRS-1234'), isNull);
  });

  group('berkas kunci rahasia (P-27)', () {
    test('LT-16 kata sandi salah → kunci tidak terbuka', () async {
      final p = await Penandatangan.dariBenih(List.filled(32, 5));
      final json = await BerkasKunci.kunci(
        benih: List.filled(32, 5),
        kunciPublik: p.kunciPublik,
        sandi: 'sandi-benar-123',
        iterasi: 1000,
      );
      expect(await BerkasKunci.buka(json, 'sandi-salah-123'), isNull);
    });

    test(
      'LT-17 kunci dipulihkan + sandi benar → kode lolos verifikasi',
      () async {
        final benih = List.generate(32, (i) => i);
        final p = await Penandatangan.dariBenih(benih);
        final json = await BerkasKunci.kunci(
          benih: benih,
          kunciPublik: p.kunciPublik,
          sandi: 'sandi-benar-123',
          iterasi: 1000,
        );
        final dibuka = await BerkasKunci.buka(json, 'sandi-benar-123');
        final p2 = await Penandatangan.dariBenih(dibuka!);
        final kode = await p2.buatKode(noLisensi: no, idPerangkat: idHp);
        final h = await Verifikator(
          p.kunciPublik,
          versiMayor: 1,
        ).periksa(noLisensi: no, kode: kode, idPerangkat: idHp);
        expect(h, isA<Aktif>());
      },
    );
  });
}
