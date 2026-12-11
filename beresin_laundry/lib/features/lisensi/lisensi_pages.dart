import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lisensi/lisensi.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/kunci_aplikasi.dart';
import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/repository/lisensi_repository.dart';
import '../../domain/lisensi/batas_percobaan.dart';
import '../../domain/lisensi/kunci_lisensi.dart';
import '../umum/widget_umum.dart';

/// Percobaan aktivasi / Lupa PIN yang gagal (US-102 KP4, LT-10).
class PercobaanNotifier extends Notifier<BatasPercobaan> {
  @override
  BatasPercobaan build() => const BatasPercobaan();

  void gagal() => state = state.setelahGagal(ref.read(clockProvider).now());
  void berhasil() => state = state.setelahBerhasil();
}

final percobaanAktivasiProvider =
    NotifierProvider<PercobaanNotifier, BatasPercobaan>(PercobaanNotifier.new);

/// Kolom No. Lisensi + Kode Aktivasi, tombol Tempel dari email (LISENSI
/// 5.3), dan batas percobaan. Dipakai SCR-01 Aktivasi & Lupa PIN.
class FormKodeAktivasi extends ConsumerStatefulWidget {
  const FormKodeAktivasi({
    super.key,
    required this.kunci,
    required this.labelTombol,
    required this.onKirim,
  });

  /// Awalan ID elemen, mis. `aktivasi` atau `lupa_pin`.
  final String kunci;
  final String labelTombol;

  /// Mengembalikan hasil verifikasi; form menampilkan pesannya bila gagal.
  final Future<HasilVerifikasi> Function(String noLisensi, String kode) onKirim;

  @override
  ConsumerState<FormKodeAktivasi> createState() => _FormKodeAktivasiState();
}

class _FormKodeAktivasiState extends ConsumerState<FormKodeAktivasi> {
  final _no = TextEditingController();
  final _kode = TextEditingController();
  String? _galat;
  bool _proses = false;
  Timer? _detak;

  @override
  void initState() {
    super.initState();
    _detak = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted &&
          ref.read(percobaanAktivasiProvider).terkunciSampai != null) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _detak?.cancel();
    _no.dispose();
    _kode.dispose();
    super.dispose();
  }

  Future<void> _tempel() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final teks = data?.text ?? '';
    final u = BlokAktivasi.urai(teks);
    setState(() {
      if (u.noLisensi == null && u.kode == null) {
        _galat =
            'Isi salinan tidak dikenali. Salin seluruh blok "AKTIVASI '
            'BERESIN" dari email.';
        return;
      }
      if (u.noLisensi != null) _no.text = u.noLisensi!;
      if (u.kode != null) _kode.text = KodeAktivasi.tampil(u.kode!);
      _galat = null;
    });
  }

  Future<void> _kirim() async {
    final batas = ref.read(percobaanAktivasiProvider);
    if (batas.terkunci(ref.read(clockProvider).now())) return;
    if (_no.text.trim().isEmpty || _kode.text.trim().isEmpty) {
      setState(() => _galat = 'Isi No. Lisensi dan Kode Aktivasi');
      return;
    }
    setState(() => _proses = true);
    final h = await widget.onKirim(_no.text, _kode.text);
    if (!mounted) return;
    final p = ref.read(percobaanAktivasiProvider.notifier);
    if (h.aktif) {
      p.berhasil();
    } else {
      p.gagal();
    }
    setState(() {
      _proses = false;
      _galat = h.aktif ? null : h.pesan;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final batas = ref.watch(percobaanAktivasiProvider);
    final sekarang = ref.watch(clockProvider).now();
    final terkunci = batas.terkunci(sekarang);
    final k = widget.kunci;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          key: ValueKey('$k.tempel'),
          onPressed: _tempel,
          icon: const Icon(Icons.content_paste),
          label: const Text('Tempel dari email'),
        ),
        const SizedBox(height: 12),
        TextField(
          key: ValueKey('$k.no_lisensi'),
          controller: _no,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'No. Lisensi',
            hintText: 'BL-XXXXX-XXXXX',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          key: ValueKey('$k.kode'),
          controller: _kode,
          minLines: 3,
          maxLines: 6,
          textCapitalization: TextCapitalization.characters,
          decoration: const InputDecoration(
            labelText: 'Kode Aktivasi',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 8),
        if (terkunci)
          Text(
            'Terlalu banyak percobaan gagal. Coba lagi dalam '
            '${batas.sisa(sekarang).inSeconds + 1} detik.',
            key: ValueKey('$k.terkunci'),
            style: TextStyle(color: t.colorScheme.error),
          )
        else if (_galat != null)
          Text(
            _galat!,
            key: ValueKey('$k.galat'),
            style: TextStyle(color: t.colorScheme.error),
          ),
        const SizedBox(height: 12),
        FilledButton(
          key: ValueKey('$k.kirim'),
          onPressed: terkunci || _proses ? null : _kirim,
          child: _proses
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(widget.labelTombol),
        ),
      ],
    );
  }
}

/// Kotak ID Perangkat + tombol Salin (US-101 KP2–KP3).
class KotakIdPerangkat extends ConsumerWidget {
  const KotakIdPerangkat({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = ref.watch(idPerangkatProvider).value;
    final t = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ID Perangkat', style: t.textTheme.labelMedium),
                  SelectableText(
                    id ?? '…',
                    key: const ValueKey('aktivasi.id_perangkat'),
                    style: t.textTheme.titleLarge?.copyWith(
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              key: const ValueKey('aktivasi.salin'),
              tooltip: 'Salin',
              icon: const Icon(Icons.copy),
              onPressed: id == null
                  ? null
                  : () async {
                      await Clipboard.setData(ClipboardData(text: id));
                      if (context.mounted) {
                        tampilkanPesan(context, 'ID Perangkat disalin');
                      }
                    },
            ),
          ],
        ),
      ),
    );
  }
}

/// SCR-01 Aktivasi (US-101, US-102, US-104).
class AktivasiPage extends ConsumerWidget {
  const AktivasiPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final status = ref.watch(statusLisensiProvider).value;
    final pesanUpgrade = status is BelumAktif ? status.pesan : null;
    final id = ref.watch(idPerangkatProvider).value;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Icon(
              Icons.verified_outlined,
              size: 48,
              color: t.colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              'Aktivasi BeresIn Laundry',
              textAlign: TextAlign.center,
              style: t.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              '1. Kirim ID Perangkat di bawah ke BeresIn (balas email '
              'pembelian).\n2. Setelah menerima email berisi kode, salin '
              'seluruh blok aktivasi lalu tekan "Tempel dari email".\n'
              'Aktivasi tidak butuh internet.',
            ),
            if (pesanUpgrade != null) ...[
              const SizedBox(height: 12),
              Card(
                color: t.colorScheme.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    '$pesanUpgrade Beli Upgrade di toko BeresIn, lalu kirim '
                    'ID Perangkat yang sama untuk mendapatkan kodenya.',
                    key: const ValueKey('aktivasi.upgrade'),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
            const KotakIdPerangkat(),
            TextButton.icon(
              key: const ValueKey('aktivasi.email'),
              onPressed: id == null
                  ? null
                  : () async {
                      final ok = await ref
                          .read(perangkatProvider)
                          .kirimEmail(
                            emailAktivasi,
                            'Aktivasi BeresIn Laundry - $id',
                            'Halo BeresIn,\n\nMohon kode aktivasi untuk HP '
                                'saya.\n\nNo. Lisensi: (isi dari email '
                                'pembelian)\nID Perangkat: $id\n\nTerima kasih.',
                          );
                      if (!ok && context.mounted) {
                        tampilkanPesan(
                          context,
                          'Aplikasi email tidak ditemukan. Salin ID lalu '
                          'kirim ke $emailAktivasi lewat aplikasi lain.',
                        );
                      }
                    },
              icon: const Icon(Icons.email_outlined),
              label: const Text('Kirim via Email'),
            ),
            Text(
              'Ke: $emailAktivasi',
              key: const ValueKey('aktivasi.alamat_email'),
              textAlign: TextAlign.center,
              style: t.textTheme.bodySmall,
            ),
            const Divider(height: 32),
            FormKodeAktivasi(
              kunci: 'aktivasi',
              labelTombol: 'Aktifkan',
              onKirim: (no, kode) =>
                  ref.read(statusLisensiProvider.notifier).aktifkan(no, kode),
            ),
          ],
        ),
      ),
    );
  }
}

/// Lupa PIN (P-07, LT-11): verifikasi No. Lisensi + Kode untuk HP ini,
/// lalu PIN dihapus sehingga gerbang meminta PIN baru. Data tetap utuh.
class LupaPinPage extends ConsumerWidget {
  const LupaPinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Lupa PIN')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text(
          'Masukkan No. Lisensi dan Kode Aktivasi dari email pembelian. '
          'Setelah cocok, Anda membuat PIN baru. Data laundry tidak '
          'berubah.',
        ),
        const SizedBox(height: 16),
        FormKodeAktivasi(
          kunci: 'lupa_pin',
          labelTombol: 'Buat PIN baru',
          onKirim: (no, kode) async {
            final h = await ref
                .read(lisensiRepositoryProvider)
                .cocokkan(no, kode);
            if (h.aktif) {
              ref.read(kunciAplikasiProvider.notifier).kunci();
              await ref.read(pengaturanRepositoryProvider).hapusPin();
            }
            return h;
          },
        ),
      ],
    ),
  );
}

/// Info Lisensi (US-105 KP1).
class InfoLisensiPage extends ConsumerWidget {
  const InfoLisensiPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(statusLisensiProvider).value;
    final l = s is SudahAktif ? s.lisensi : null;
    final id = ref.watch(idPerangkatProvider).value;
    final v = ref.watch(versiAplikasiProvider).value;
    Widget baris(String kunci, String label, String nilai) => ListTile(
      title: Text(label),
      subtitle: SelectableText(nilai, key: ValueKey('info_lisensi.$kunci')),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Info lisensi')),
      body: ListView(
        children: [
          baris('no', 'No. Lisensi', l?.noLisensi ?? '-'),
          baris('email', 'Email pemilik', l?.email ?? '-'),
          baris('id', 'ID Perangkat', id ?? '-'),
          baris(
            'tanggal',
            'Tanggal aktivasi',
            l == null
                ? '-'
                : formatTanggal(
                    DateTime.fromMillisecondsSinceEpoch(l.diaktifkanPada),
                  ),
          ),
          baris(
            'versi',
            'Versi aplikasi',
            v == null || v.kode == 0 ? '-' : '${v.nama} (build ${v.kode})',
          ),
          baris('mayor', 'Berlaku untuk', 'BeresIn v${l?.versiMayor ?? 1}.x'),
          ListTile(
            key: const ValueKey('info_lisensi.catatan_versi'),
            leading: const Icon(Icons.new_releases_outlined),
            title: const Text('Catatan perubahan versi'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => tampilkanCatatanVersi(context),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              '1 lisensi untuk 1 HP aktif. Pindah HP: beli Jasa Pindah '
              'Lisensi, kirim ID Perangkat HP baru, lalu pulihkan backup di '
              'HP baru.',
            ),
          ),
        ],
      ),
    );
  }
}

/// L-04: APK bukan salinan resmi (sertifikat berbeda).
class TidakResmiPage extends StatelessWidget {
  const TidakResmiPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: LayarKosong(
      ikon: Icons.gpp_bad_outlined,
      judul: 'Aplikasi tidak resmi',
      keterangan:
          'Salinan BeresIn Laundry ini telah diubah dan tidak bisa dipakai. '
          'Pasang APK dari link resmi di email pembelian.',
    ),
  );
}

// ------------------------------------------------- US-105 KP2 catatan versi

/// Catatan perubahan per build (terbaru dulu).
const catatanVersi = <int, List<String>>{
  8: [
    'Kirim via Email: subjek & isi (ID Perangkat) kini ikut terisi di '
        'aplikasi email.',
  ],
  7: [
    'Tombol Kirim via Email di layar Aktivasi langsung ke beresinadmin@gmail.com.',
  ],
  6: [
    'Aktivasi lisensi tanpa internet & Lupa PIN.',
    'Pengeluaran, dashboard Beranda, dan tab Laporan (Omzet, Uang Masuk, '
        'Laba, Piutang).',
    'Backup otomatis harian di folder Documents/BeresIn, Bagikan Backup, '
        'dan Pulihkan data.',
  ],
};

void tampilkanCatatanVersi(BuildContext context, {int? hanyaBuild}) {
  final daftar = catatanVersi.entries
      .where((e) => hanyaBuild == null || e.key == hanyaBuild)
      .toList();
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      key: const ValueKey('catatan_versi.dialog'),
      title: const Text('Yang baru di BeresIn'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final e in daftar) ...[
              Text(
                'Build ${e.key}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              for (final b in e.value) Text('• $b'),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          key: const ValueKey('catatan_versi.tutup'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Mengerti'),
        ),
      ],
    ),
  );
}

/// Menampilkan catatan versi sekali setelah update (US-105 KP2).
class PenjagaCatatanVersi extends ConsumerStatefulWidget {
  const PenjagaCatatanVersi({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<PenjagaCatatanVersi> createState() =>
      _PenjagaCatatanVersiState();
}

class _PenjagaCatatanVersiState extends ConsumerState<PenjagaCatatanVersi> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _periksa());
  }

  Future<void> _periksa() async {
    try {
      final v = await ref.read(versiAplikasiProvider.future);
      if (v.kode == 0 || !catatanVersi.containsKey(v.kode)) return;
      final f = await ref.read(folderDataProvider)();
      final tanda = File('${f.path}/versi_dilihat.txt');
      final dilihat = tanda.existsSync()
          ? int.tryParse(tanda.readAsStringSync().trim()) ?? 0
          : 0;
      if (dilihat >= v.kode) return;
      tanda.writeAsStringSync('${v.kode}');
      if (mounted) tampilkanCatatanVersi(context, hanyaBuild: v.kode);
    } catch (_) {
      // Bukan hal penting; abaikan.
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
