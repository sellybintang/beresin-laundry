import 'package:clock/clock.dart';
import 'package:drift/drift.dart';
import 'package:lisensi/lisensi.dart';

import '../../domain/lisensi/kunci_lisensi.dart';
import '../db/app_database.dart';

/// Status aktivasi aplikasi (US-101..105).
sealed class StatusLisensi {
  const StatusLisensi();
}

class BelumAktif extends StatusLisensi {
  const BelumAktif([this.pesan]);

  /// Alasan bila kode tersimpan tidak berlaku lagi (mis. butuh upgrade).
  final String? pesan;
}

class SudahAktif extends StatusLisensi {
  const SudahAktif(this.lisensi);
  final LisensiRow lisensi;
}

/// Aktivasi offline & verifikasi ulang setiap aplikasi dibuka (LISENSI 5.4).
class LisensiRepository {
  LisensiRepository(
    this._db, {
    required this.sumberVerifikator,
    required this.sumberIdPerangkat,
  });

  final AppDatabase _db;
  final Future<Verifikator> Function() sumberVerifikator;
  final Future<String> Function() sumberIdPerangkat;

  Future<String> idPerangkat() => sumberIdPerangkat();

  Future<LisensiRow?> baris() =>
      (_db.select(_db.lisensi)..limit(1)).getSingleOrNull();

  Future<StatusLisensi> periksa() async {
    final l = await baris();
    if (l == null) return const BelumAktif();
    final h = await cocokkan(l.noLisensi, l.kodeAktivasi);
    if (h is Aktif) return SudahAktif(l);
    // Kode lama tidak berlaku (HP berbeda setelah pulihkan, v2, dll.).
    return BelumAktif(h is ButuhUpgrade ? h.pesan : null);
  }

  /// Verifikasi tanpa menyimpan (dipakai juga oleh Lupa PIN, P-07/LT-11).
  Future<HasilVerifikasi> cocokkan(String noLisensi, String kode) async =>
      (await sumberVerifikator()).periksa(
        noLisensi: noLisensi,
        kode: kode,
        idPerangkat: await sumberIdPerangkat(),
      );

  /// US-102: aktifkan; menyimpan lisensi bila kode benar.
  Future<HasilVerifikasi> aktifkan(String noLisensi, String kode) async {
    final h = await cocokkan(noLisensi, kode);
    if (h is Aktif) {
      final sekarang = clock.now().millisecondsSinceEpoch;
      await _db.transaction(() async {
        await _db.delete(_db.lisensi).go();
        await _db
            .into(_db.lisensi)
            .insert(
              LisensiCompanion.insert(
                noLisensi: h.noLisensi,
                idPerangkat: await sumberIdPerangkat(),
                kodeAktivasi: h.kode,
                versiMayor: versiMayorAplikasi,
                diaktifkanPada: sekarang,
                dibuatPada: Value(sekarang),
                diubahPada: Value(sekarang),
              ),
            );
      });
    }
    return h;
  }
}
