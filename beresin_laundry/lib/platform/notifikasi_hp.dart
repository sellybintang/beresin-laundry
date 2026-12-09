import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../domain/notifikasi/rencana_notifikasi.dart';

/// Notifikasi lokal HP (US-611, US-614): terjadwal lewat AlarmManager
/// Android, jadi tetap muncul tanpa internet, saat aplikasi ditutup, dan
/// setelah HP restart (dijadwalkan ulang oleh receiver plugin).
abstract interface class LayananNotifikasi {
  /// Payload notifikasi yang diketuk owner (mis. `mesin`), lalu dikosongkan
  /// oleh penerima.
  ValueListenable<String?> get ketukan;
  void bersihkanKetukan();

  Future<bool> izinDiberikan();
  Future<bool> mintaIzin();

  /// Id notifikasi yang sedang menunggu waktunya.
  Future<Set<int>> terjadwal();
  Future<void> jadwalkan(NotifikasiTerjadwal n);
  Future<void> batal(int id);
}

/// Dipakai saat tes & bila plugin tidak tersedia: tidak melakukan apa pun.
class NotifikasiNonaktif implements LayananNotifikasi {
  NotifikasiNonaktif();

  final _ketukan = ValueNotifier<String?>(null);

  /// Untuk tes: yang "terjadwal".
  final dijadwalkan = <int, NotifikasiTerjadwal>{};

  @override
  ValueListenable<String?> get ketukan => _ketukan;
  @override
  void bersihkanKetukan() => _ketukan.value = null;

  /// Untuk tes: seolah owner mengetuk notifikasi.
  void ketuk(String payload) => _ketukan.value = payload;

  @override
  Future<bool> izinDiberikan() async => true;
  @override
  Future<bool> mintaIzin() async => true;
  @override
  Future<Set<int>> terjadwal() async => dijadwalkan.keys.toSet();
  @override
  Future<void> jadwalkan(NotifikasiTerjadwal n) async => dijadwalkan[n.id] = n;
  @override
  Future<void> batal(int id) async => dijadwalkan.remove(id);
}

class NotifikasiAndroid implements LayananNotifikasi {
  NotifikasiAndroid._(this._plugin);

  final FlutterLocalNotificationsPlugin _plugin;
  final _ketukan = ValueNotifier<String?>(null);

  /// Kanal: bunyi notifikasi bawaan HP + getar (P-20). Bunyi bisa diganti
  /// owner di Pengaturan HP › Aplikasi › BeresIn › Notifikasi.
  static const _kanalSelesai = AndroidNotificationDetails(
    'mesin_selesai',
    'Mesin selesai',
    channelDescription: 'Siklus cuci selesai — keluarkan cucian',
    importance: Importance.high,
    priority: Priority.high,
    category: AndroidNotificationCategory.reminder,
  );
  static const _kanalPengingat = AndroidNotificationDetails(
    'pengingat_mesin',
    'Pengingat mesin',
    channelDescription:
        'Siklus belum ditekan Selesai, atau mesin kosong padahal ada antrian',
    importance: Importance.high,
    priority: Priority.high,
    category: AndroidNotificationCategory.reminder,
  );

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  /// Dipanggil sekali di `main` sebelum aplikasi tampil.
  static Future<LayananNotifikasi> siapkan() async {
    try {
      final plugin = FlutterLocalNotificationsPlugin();
      final n = NotifikasiAndroid._(plugin);
      await plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('@drawable/ic_notifikasi'),
        ),
        onDidReceiveNotificationResponse: (r) =>
            n._ketukan.value = r.payload ?? 'mesin',
      );
      final awal = await plugin.getNotificationAppLaunchDetails();
      if (awal?.didNotificationLaunchApp ?? false) {
        n._ketukan.value = awal!.notificationResponse?.payload ?? 'mesin';
      }
      return n;
    } catch (e) {
      debugPrint('Notifikasi tidak tersedia: $e');
      return NotifikasiNonaktif();
    }
  }

  @override
  ValueListenable<String?> get ketukan => _ketukan;
  @override
  void bersihkanKetukan() => _ketukan.value = null;

  @override
  Future<bool> izinDiberikan() async =>
      await _android?.areNotificationsEnabled() ?? false;

  @override
  Future<bool> mintaIzin() async =>
      await _android?.requestNotificationsPermission() ?? false;

  @override
  Future<Set<int>> terjadwal() async => {
    for (final p in await _plugin.pendingNotificationRequests()) p.id,
  };

  @override
  Future<void> jadwalkan(NotifikasiTerjadwal n) async {
    final tepat = await _android?.canScheduleExactNotifications() ?? false;
    await _plugin.zonedSchedule(
      id: n.id,
      scheduledDate: tz.TZDateTime.from(n.waktu.toUtc(), tz.UTC),
      notificationDetails: NotificationDetails(
        android: n.jenis == JenisNotifikasi.siklusSelesai
            ? _kanalSelesai
            : _kanalPengingat,
      ),
      // US-611 KP1: toleransi ±1 menit → alarm tepat, juga saat HP diam.
      androidScheduleMode: tepat
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      title: n.judul,
      body: n.isi,
      payload: 'mesin',
    );
  }

  @override
  Future<void> batal(int id) => _plugin.cancel(id: id);
}
