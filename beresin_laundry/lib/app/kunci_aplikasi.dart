import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// Status kunci PIN (US-201 KP2).
///
/// Aplikasi terkunci saat dibuka, dan terkunci lagi bila kembali dari latar
/// belakang setelah lebih dari [batasLatar].
class KunciAplikasi extends Notifier<bool> {
  static const batasLatar = Duration(minutes: 5);

  DateTime? _masukLatarPada;

  /// `true` = terkunci.
  @override
  bool build() => true;

  void buka() => state = false;

  void kunci() => state = true;

  void masukLatarBelakang() {
    _masukLatarPada ??= ref.read(clockProvider).now();
  }

  void kembaliKeDepan() {
    final sejak = _masukLatarPada;
    _masukLatarPada = null;
    if (sejak == null) return;
    final lama = ref.read(clockProvider).now().difference(sejak);
    if (lama > batasLatar) state = true;
  }
}

final kunciAplikasiProvider = NotifierProvider<KunciAplikasi, bool>(
  KunciAplikasi.new,
);
