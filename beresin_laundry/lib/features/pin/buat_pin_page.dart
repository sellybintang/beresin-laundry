import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/kunci_aplikasi.dart';
import '../../app/providers.dart';
import '../../app/router.dart';
import '../umum/widget_umum.dart';
import 'pin_pad.dart';

enum ModePin {
  /// Pertama kali (US-201 KP1).
  buat,

  /// Dari Pengaturan, wajib memasukkan PIN lama (US-201 KP3).
  ganti,
}

enum _Tahap { lama, baru, ulangi }

/// SCR-02 Buat PIN / Ganti PIN.
class BuatPinPage extends ConsumerStatefulWidget {
  const BuatPinPage({super.key, this.mode = ModePin.buat});
  final ModePin mode;

  @override
  ConsumerState<BuatPinPage> createState() => _BuatPinPageState();
}

class _BuatPinPageState extends ConsumerState<BuatPinPage> {
  late _Tahap _tahap = widget.mode == ModePin.ganti ? _Tahap.lama : _Tahap.baru;
  String? _pinBaru;
  String? _pesanGalat;

  String get _judul => switch (_tahap) {
    _Tahap.lama => 'Masukkan PIN lama',
    _Tahap.baru =>
      widget.mode == ModePin.buat ? 'Buat PIN 6 digit' : 'Masukkan PIN baru',
    _Tahap.ulangi => 'Ulangi PIN',
  };

  String get _keterangan => switch (_tahap) {
    _Tahap.lama => 'Untuk keamanan, masukkan PIN yang sekarang dipakai.',
    _Tahap.baru =>
      'PIN diminta setiap aplikasi dibuka, dan setelah aplikasi '
          'ditinggal lebih dari 5 menit. Jangan pakai tanggal lahir atau 123456.',
    _Tahap.ulangi => 'Masukkan sekali lagi PIN yang sama.',
  };

  Future<void> _lengkap(String pin) async {
    switch (_tahap) {
      case _Tahap.lama:
        final p = await ref
            .read(pengaturanRepositoryProvider)
            .ambilPengaturan();
        final cocok = await ref
            .read(pinHasherProvider)
            .cocok(pin, p.pinSalt ?? '', p.pinHash ?? '');
        setState(() {
          if (cocok) {
            _tahap = _Tahap.baru;
            _pesanGalat = null;
          } else {
            _pesanGalat = 'PIN lama salah';
          }
        });
      case _Tahap.baru:
        if (_pinLemah(pin)) {
          setState(
            () => _pesanGalat = 'PIN terlalu mudah ditebak. Pilih angka lain.',
          );
          return;
        }
        setState(() {
          _pinBaru = pin;
          _tahap = _Tahap.ulangi;
          _pesanGalat = null;
        });
      case _Tahap.ulangi:
        if (pin != _pinBaru) {
          setState(() {
            _pinBaru = null;
            _tahap = _Tahap.baru;
            _pesanGalat = 'PIN tidak sama. Silakan buat ulang.';
          });
          return;
        }
        await _simpan(pin);
    }
  }

  Future<void> _simpan(String pin) async {
    final hasher = ref.read(pinHasherProvider);
    final salt = hasher.buatSalt();
    final hash = await hasher.hash(pin, salt);
    // Buka kunci dulu agar router tidak mengarahkan ke layar Masuk PIN.
    ref.read(kunciAplikasiProvider.notifier).buka();
    await ref
        .read(pengaturanRepositoryProvider)
        .simpanPin(hash: hash, salt: salt);
    if (!mounted) return;
    if (widget.mode == ModePin.ganti) {
      tampilkanPesan(context, 'PIN berhasil diganti');
      context.pop();
    }
  }

  /// Menolak pola yang sangat mudah: semua sama atau berurutan.
  static bool _pinLemah(String pin) {
    if (pin.split('').toSet().length == 1) return true;
    const naik = '0123456789';
    const turun = '9876543210';
    return naik.contains(pin) || turun.contains(pin);
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      appBar: widget.mode == ModePin.ganti
          ? AppBar(title: const Text('Ganti PIN'))
          : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                if (widget.mode == ModePin.buat) ...[
                  Icon(
                    Icons.lock_outline,
                    size: 48,
                    color: t.colorScheme.primary,
                  ),
                  const SizedBox(height: 8),
                  Text('BeresIn Laundry', style: t.textTheme.titleMedium),
                  const SizedBox(height: 24),
                ],
                Text(
                  _judul,
                  key: const ValueKey('pin.judul'),
                  style: t.textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(_keterangan, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                SizedBox(
                  height: 24,
                  child: _pesanGalat == null
                      ? null
                      : Text(
                          _pesanGalat!,
                          key: const ValueKey('pin.pesan_galat'),
                          style: TextStyle(color: t.colorScheme.error),
                        ),
                ),
                const SizedBox(height: 16),
                PinPad(key: ValueKey(_tahap), onLengkap: _lengkap),
                // US-1203 KP2: HP baru (setelah aktivasi) bisa langsung
                // memulihkan data dari HP lama.
                if (widget.mode == ModePin.buat &&
                    !(ref.watch(pengaturanProvider).value?.setupSelesai ??
                        true)) ...[
                  const SizedBox(height: 16),
                  TextButton.icon(
                    key: const ValueKey('pin.pulihkan'),
                    onPressed: () => context.push(Rute.pulihkan),
                    icon: const Icon(Icons.restore),
                    label: const Text('Pindah dari HP lama? Pulihkan backup'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
