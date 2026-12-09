import 'dart:math';
import 'dart:typed_data';

import 'package:beresin_laundry/domain/backup/arsip_backup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final manifest = ManifestBackup(
    versiAplikasi: '1.0.0+6',
    versiSkema: 2,
    dibuatPada: DateTime(2027, 1, 25, 8, 30),
    noLisensi: 'BL-4QZ7M-8KD2Z',
  );

  test('kemas → buka dengan PIN yang sama: isi utuh (US-1201 KP2)', () async {
    final data = await ArsipBackup.kemas(
      manifest: manifest,
      berkas: {
        'database.sqlite': List.generate(5000, (i) => i & 0xff),
        'logo.png': [1, 2, 3],
      },
      pin: '135790',
      iterasi: 100,
      random: Random(1),
    );
    expect(ArsipBackup.tampakBackup(data), isTrue);
    final isi = await ArsipBackup.buka(data, '135790');
    expect(isi.manifest.versiSkema, 2);
    expect(isi.manifest.noLisensi, 'BL-4QZ7M-8KD2Z');
    expect(isi.manifest.dibuatPada, DateTime(2027, 1, 25, 8, 30));
    expect(isi.berkas['database.sqlite']!.length, 5000);
    expect(isi.berkas['logo.png'], [1, 2, 3]);
  });

  test('PIN salah → pesan PIN backup salah', () async {
    final data = await ArsipBackup.kemas(
      manifest: manifest,
      berkas: {
        'database.sqlite': [9],
      },
      pin: '135790',
      iterasi: 100,
    );
    await expectLater(
      ArsipBackup.buka(data, '000000'),
      throwsA(
        isA<GalatBackup>().having((g) => g.pesan, 'pesan', contains('PIN')),
      ),
    );
  });

  test('bukan file backup', () async {
    await expectLater(
      ArsipBackup.buka(Uint8List.fromList(List.filled(80, 7)), '135790'),
      throwsA(isA<GalatBackup>()),
    );
  });

  test('aturan harian, nama file, pengingat 7 hari (US-1202 KP2)', () {
    final t = DateTime(2027, 1, 25, 8, 5);
    expect(AturanBackup.namaFile(t), 'BeresIn-20270125-080500.beresin');
    expect(AturanBackup.perluBackupHarian(null, t), isTrue);
    expect(
      AturanBackup.perluBackupHarian(DateTime(2027, 1, 25, 1), t),
      isFalse,
    );
    expect(
      AturanBackup.perluBackupHarian(DateTime(2027, 1, 24, 23), t),
      isTrue,
    );
    expect(
      AturanBackup.perluPengingatBagikan(
        terakhirDibagikan: null,
        backupPertama: DateTime(2027, 1, 17, 8),
        sekarang: t,
      ),
      isTrue,
    );
    expect(
      AturanBackup.perluPengingatBagikan(
        terakhirDibagikan: DateTime(2027, 1, 20),
        backupPertama: DateTime(2027, 1, 1),
        sekarang: t,
      ),
      isFalse,
    );
    expect(
      AturanBackup.perluPengingatBagikan(
        terakhirDibagikan: null,
        backupPertama: null,
        sekarang: t,
      ),
      isFalse,
    );
  });
}
