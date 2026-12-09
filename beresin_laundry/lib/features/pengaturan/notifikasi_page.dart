import 'package:clock/clock.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../domain/notifikasi/rencana_notifikasi.dart';
import '../../platform/perangkat.dart';
import '../umum/widget_umum.dart';

/// Pengaturan › Notifikasi & penghemat baterai (US-611, P-22).
class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Notifikasi & baterai')),
    body: const SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 32),
      child: PanelNotifikasi(),
    ),
  );
}

/// Izin notifikasi, pengecualian penghemat baterai, dan panduan per merek
/// HP. Dipakai di wizard (ringkasan) dan di Pengaturan.
///
/// ID elemen: `notifikasi.izinkan`, `notifikasi.baterai`,
/// `notifikasi.mulai_otomatis`, `notifikasi.info_aplikasi`, `notifikasi.coba`.
class PanelNotifikasi extends ConsumerStatefulWidget {
  const PanelNotifikasi({super.key});

  @override
  ConsumerState<PanelNotifikasi> createState() => _PanelNotifikasiState();
}

class _PanelNotifikasiState extends ConsumerState<PanelNotifikasi>
    with WidgetsBindingObserver {
  bool? _izin;
  bool? _baterai;
  String _merek = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _muat();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Kembali dari Pengaturan HP → periksa ulang.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _muat();
  }

  Future<void> _muat() async {
    final notif = ref.read(layananNotifikasiProvider);
    final hp = ref.read(perangkatProvider);
    final izin = await notif.izinDiberikan();
    final baterai = await hp.bebasOptimasiBaterai();
    final merek = await hp.merek();
    if (!mounted) return;
    setState(() {
      _izin = izin;
      _baterai = baterai;
      _merek = merek;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final hp = ref.read(perangkatProvider);
    final panduan = PanduanBaterai.untuk(_merek);
    Widget status(bool? ok, String ya, String tidak) => Row(
      children: [
        Icon(
          ok == true ? Icons.check_circle : Icons.error_outline,
          color: ok == true ? Colors.green : t.colorScheme.error,
          size: 20,
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(ok == true ? ya : tidak)),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'BeresIn memberi tahu saat mesin selesai mencuci, walau aplikasi '
          'ditutup dan tanpa internet. Beberapa HP menahan notifikasi untuk '
          'menghemat baterai, jadi atur dua hal di bawah ini.',
          style: t.textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        status(_izin, 'Notifikasi diizinkan', 'Notifikasi belum diizinkan'),
        if (_izin == false)
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              key: const ValueKey('notifikasi.izinkan'),
              onPressed: () async {
                final ok = await ref
                    .read(layananNotifikasiProvider)
                    .mintaIzin();
                if (!ok) await hp.bukaInfoAplikasi();
                await _muat();
              },
              child: const Text('Izinkan notifikasi'),
            ),
          ),
        const SizedBox(height: 8),
        status(
          _baterai,
          'Penghemat baterai tidak membatasi BeresIn',
          'Penghemat baterai masih membatasi BeresIn',
        ),
        if (_baterai == false)
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              key: const ValueKey('notifikasi.baterai'),
              onPressed: () async {
                await hp.mintaBebasOptimasiBaterai();
                await _muat();
              },
              child: const Text('Matikan penghemat baterai'),
            ),
          ),
        const SizedBox(height: 16),
        Text('Panduan untuk ${panduan.merek}', style: t.textTheme.titleSmall),
        const SizedBox(height: 4),
        for (final (i, l) in panduan.langkah.indexed)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text('${i + 1}. $l'),
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (panduan.adaMulaiOtomatis)
              OutlinedButton(
                key: const ValueKey('notifikasi.mulai_otomatis'),
                onPressed: hp.bukaMulaiOtomatis,
                child: const Text('Buka Mulai otomatis'),
              ),
            OutlinedButton(
              key: const ValueKey('notifikasi.info_aplikasi'),
              onPressed: hp.bukaInfoAplikasi,
              child: const Text('Buka info aplikasi'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          key: const ValueKey('notifikasi.coba'),
          icon: const Icon(Icons.notifications_outlined),
          label: const Text('Coba notifikasi (muncul 10 detik lagi)'),
          onPressed: () => jalankanAksi(
            context,
            () => ref
                .read(layananNotifikasiProvider)
                .jadwalkan(
                  NotifikasiTerjadwal(
                    kunci: NotifikasiTerjadwal.kunciUji,
                    jenis: JenisNotifikasi.siklusSelesai,
                    waktu: clock.now().add(const Duration(seconds: 10)),
                    judul: 'Tes notifikasi BeresIn',
                    isi:
                        'Bila ini muncul saat aplikasi ditutup, notifikasi '
                        'mesin sudah siap.',
                  ),
                ),
            pesanBerhasil:
                'Tutup aplikasi sekarang; notifikasi muncul 10 detik lagi',
          ),
        ),
      ],
    );
  }
}
