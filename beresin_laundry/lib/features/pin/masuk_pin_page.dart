import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/kunci_aplikasi.dart';
import '../../app/providers.dart';
import '../../domain/pin/pin.dart';
import 'pin_pad.dart';

/// SCR-02 Masuk PIN (US-201 KP2) dengan jeda bertahap (ARSITEKTUR A6).
class MasukPinPage extends ConsumerStatefulWidget {
  const MasukPinPage({super.key});

  @override
  ConsumerState<MasukPinPage> createState() => _MasukPinPageState();
}

class _MasukPinPageState extends ConsumerState<MasukPinPage> {
  String? _pesan;
  Timer? _detak;

  @override
  void initState() {
    super.initState();
    // Memperbarui hitung mundur jeda setiap detik.
    _detak = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _detak?.cancel();
    super.dispose();
  }

  Duration? _sisaJeda(int? terkunciSampaiMs) {
    if (terkunciSampaiMs == null) return null;
    final sisa = DateTime.fromMillisecondsSinceEpoch(terkunciSampaiMs)
        .difference(ref.read(clockProvider).now());
    return sisa > Duration.zero ? sisa : null;
  }

  Future<void> _periksa(String pin) async {
    final repo = ref.read(pengaturanRepositoryProvider);
    final p = await repo.ambilPengaturan();
    if (_sisaJeda(p.pinTerkunciSampai) != null) return;

    final cocok = await ref
        .read(pinHasherProvider)
        .cocok(pin, p.pinSalt ?? '', p.pinHash ?? '');
    if (cocok) {
      await repo.resetPinGagal();
      ref.read(kunciAplikasiProvider.notifier).buka();
      return;
    }

    final gagal = p.pinGagal + 1;
    final jeda = JedaPin.setelahGagal(gagal);
    await repo.catatPinGagal(
      jumlahGagal: gagal,
      terkunciSampai: jeda == Duration.zero
          ? null
          : ref.read(clockProvider).now().add(jeda),
    );
    if (!mounted) return;
    final sisaCoba = JedaPin.batasTanpaJeda + 1 - gagal;
    setState(() {
      _pesan = sisaCoba > 0
          ? 'PIN salah. $sisaCoba kali lagi sebelum harus menunggu.'
          : 'PIN salah.';
    });
  }

  void _lupaPin() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Lupa PIN?'),
        content: const Text(
          'PIN bisa dibuat ulang dengan memasukkan No. Lisensi dan Kode '
          'Aktivasi dari email pembelian. Data Anda tetap utuh.\n\n'
          'Fitur ini aktif bersama menu lisensi (sedang dikembangkan).',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final p = ref.watch(pengaturanProvider).value;
    final sisa = _sisaJeda(p?.pinTerkunciSampai);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(
                  Icons.lock_outline,
                  size: 48,
                  color: t.colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  (p?.namaLaundry.isNotEmpty ?? false)
                      ? p!.namaLaundry
                      : 'BeresIn Laundry',
                  style: t.textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                Text('Masukkan PIN', style: t.textTheme.headlineSmall),
                const SizedBox(height: 16),
                SizedBox(
                  height: 48,
                  child: Text(
                    sisa != null
                        ? 'Terlalu banyak salah. Coba lagi dalam ${_formatSisa(sisa)}.'
                        : (_pesan ?? ''),
                    key: const ValueKey('pin.pesan_galat'),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: t.colorScheme.error),
                  ),
                ),
                PinPad(onLengkap: _periksa, aktif: sisa == null),
                const SizedBox(height: 16),
                TextButton(
                  key: const ValueKey('pin.lupa'),
                  onPressed: _lupaPin,
                  child: const Text('Lupa PIN?'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _formatSisa(Duration d) {
    final detik = d.inSeconds + 1;
    if (detik < 60) return '$detik detik';
    final menit = (detik / 60).ceil();
    return '$menit menit';
  }
}
