import 'package:clock/clock.dart';
import 'package:flutter/foundation.dart';

import '../../domain/notifikasi/rencana_notifikasi.dart';
import '../../platform/notifikasi_hp.dart';
import '../db/app_database.dart';
import 'antrian_repository.dart';

/// Menyelaraskan notifikasi terjadwal di HP dengan keadaan papan mesin
/// (US-611, US-614). Dipanggil setiap papan mesin berubah, saat aplikasi
/// dibuka, dan tiap 5 menit.
class NotifikasiRepository {
  NotifikasiRepository(this._db, this._antrian, this._layanan);

  final AppDatabase _db;
  final AntrianRepository _antrian;
  final LayananNotifikasi _layanan;

  /// Mengembalikan notifikasi yang seharusnya terjadwal (untuk tes).
  Future<List<NotifikasiTerjadwal>> sinkronkan() async {
    try {
      final rencana = RencanaNotifikasi(
        await AntrianRepository.bacaKalender(_db),
      ).susun(mesin: await _antrian.keadaanNotifikasi(), sekarang: clock.now());
      final ada = await _layanan.terjadwal();
      final ingin = {for (final n in rencana) n.id};
      for (final id in ada) {
        if (!ingin.contains(id) && id != NotifikasiTerjadwal.idUji) {
          await _layanan.batal(id);
        }
      }
      for (final n in rencana) {
        if (!ada.contains(n.id)) await _layanan.jadwalkan(n);
      }
      return rencana;
    } catch (e, st) {
      // Notifikasi tidak boleh membuat aplikasi gagal.
      debugPrint('Sinkron notifikasi gagal: $e\n$st');
      return const [];
    }
  }
}
