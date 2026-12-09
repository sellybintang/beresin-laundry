import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../domain/backup/arsip_backup.dart';
import '../umum/widget_umum.dart';

final logBackupProvider = StreamProvider.autoDispose<List<LogBackupRow>>(
  (ref) => ref.watch(backupRepositoryProvider).pantauLog(),
);

/// US-1202 KP2: pengingat bagikan backup (> 7 hari).
final pengingatBackupProvider = StreamProvider.autoDispose<bool>((ref) {
  final sekarang = ref.watch(clockProvider).now();
  return ref.watch(backupRepositoryProvider).pantauPerluPengingat(sekarang);
});

/// Dialog PIN 6 digit. [kunci] awalan ID elemen.
Future<String?> mintaPin(
  BuildContext context, {
  required String judul,
  required String keterangan,
  String kunci = 'pin_backup',
}) {
  final c = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(judul),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(keterangan),
          const SizedBox(height: 12),
          TextField(
            key: ValueKey('$kunci.isian'),
            controller: c,
            autofocus: true,
            obscureText: true,
            maxLength: 6,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(labelText: 'PIN 6 digit'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(
          key: ValueKey('$kunci.ok'),
          style: gayaTombolRingkas,
          onPressed: () {
            if (c.text.length == 6) Navigator.of(context).pop(c.text);
          },
          child: const Text('Lanjut'),
        ),
      ],
    ),
  );
}

/// Backup & pulihkan (US-1201..1203). ID: `backup.buat`, `backup.pengingat`,
/// `backup.item_<id>`, `backup.bagikan_<id>`, `backup.pulihkan`.
class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  bool _proses = false;

  Future<void> _buat() async {
    final pin = await mintaPin(
      context,
      judul: 'Backup sekarang',
      keterangan:
          'Masukkan PIN aplikasi. File backup dikunci dengan PIN ini dan '
          'hanya bisa dipulihkan dengan PIN yang sama.',
    );
    if (pin == null || !mounted) return;
    final p = await ref.read(pengaturanRepositoryProvider).ambilPengaturan();
    final cocok = await ref
        .read(pinHasherProvider)
        .cocok(pin, p.pinSalt ?? '', p.pinHash ?? '');
    if (!mounted) return;
    if (!cocok) {
      tampilkanPesan(context, 'PIN salah', galat: true);
      return;
    }
    final berkas = ref.read(layananBerkasProvider);
    if (!await berkas.izinPenyimpanan()) await berkas.mintaIzinPenyimpanan();
    setState(() => _proses = true);
    try {
      final h = await ref.read(backupRepositoryProvider).buat(pin);
      if (!mounted) return;
      tampilkanPesan(
        context,
        h.galatDokumen == null
            ? 'Backup dibuat di Documents/BeresIn'
            : 'Backup dibuat di folder aplikasi saja (${h.galatDokumen}). '
                  'Segera bagikan ke luar HP.',
        galat: h.galatDokumen != null,
      );
    } catch (e) {
      if (mounted) tampilkanPesan(context, 'Backup gagal: $e', galat: true);
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  Future<void> _bagikan(LogBackupRow l) async {
    final f = File(l.path);
    if (!f.existsSync()) {
      tampilkanPesan(context, 'File backup tidak ditemukan', galat: true);
      return;
    }
    final r = await SharePlus.instance.share(
      ShareParams(
        files: [XFile(f.path, mimeType: 'application/octet-stream')],
        text:
            'Backup BeresIn Laundry ${formatTanggalWaktu(DateTime.fromMillisecondsSinceEpoch(l.dibuatPada))}',
      ),
    );
    if (r.status != ShareResultStatus.dismissed) {
      await ref.read(backupRepositoryProvider).tandaiDibagikan(l.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final log = ref.watch(logBackupProvider).value ?? const <LogBackupRow>[];
    final ingat = ref.watch(pengingatBackupProvider).value ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Backup & pulihkan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Backup otomatis dibuat setiap hari saat aplikasi pertama dibuka. '
            '7 backup terakhir disimpan di folder Documents/BeresIn, jadi '
            'tetap ada walau aplikasi di-uninstall.\n\nAgar aman bila HP '
            'hilang atau rusak, bagikan backup ke Google Drive atau WhatsApp '
            'Anda sendiri.',
          ),
          if (ingat)
            Card(
              key: const ValueKey('backup.pengingat'),
              color: t.colorScheme.errorContainer,
              child: const ListTile(
                leading: Icon(Icons.cloud_off_outlined),
                title: Text(
                  'Sudah lebih dari 7 hari belum ada backup di luar HP',
                ),
                subtitle: Text('Tekan ikon bagikan pada backup terbaru.'),
              ),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const ValueKey('backup.buat'),
            onPressed: _proses ? null : _buat,
            icon: _proses
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.backup_outlined),
            label: const Text('Backup sekarang'),
          ),
          const SizedBox(height: 16),
          Text('Backup tersimpan', style: t.textTheme.titleSmall),
          if (log.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('Belum ada backup.'),
            ),
          for (final l in log)
            ListTile(
              key: ValueKey('backup.item_${l.id}'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(
                formatTanggalWaktu(
                  DateTime.fromMillisecondsSinceEpoch(l.dibuatPada),
                ),
              ),
              subtitle: Text(
                '${(l.ukuran / 1024).ceil()} KB'
                '${l.dibagikanPada == null ? '' : ' · sudah dibagikan'}',
              ),
              trailing: IconButton(
                key: ValueKey('backup.bagikan_${l.id}'),
                tooltip: 'Bagikan',
                icon: const Icon(Icons.share),
                onPressed: () => _bagikan(l),
              ),
            ),
          const Divider(height: 32),
          OutlinedButton.icon(
            key: const ValueKey('backup.pulihkan'),
            onPressed: () => context.push('/pulihkan'),
            icon: const Icon(Icons.restore),
            label: const Text('Pulihkan dari file backup'),
          ),
        ],
      ),
    );
  }
}

/// US-1203 Pulihkan data (juga dari layar Buat PIN di HP baru, KP2).
/// ID: `pulihkan.pilih`, `pulihkan.info`, `pulihkan.konfirmasi`,
/// `pulihkan.galat`.
class PulihkanPage extends ConsumerStatefulWidget {
  const PulihkanPage({super.key});

  @override
  ConsumerState<PulihkanPage> createState() => _PulihkanPageState();
}

class _PulihkanPageState extends ConsumerState<PulihkanPage> {
  IsiBackup? _isi;
  String? _galat;
  bool _proses = false;
  bool _selesai = false;

  Future<void> _pilih() async {
    setState(() => _galat = null);
    final f = await ref.read(layananBerkasProvider).pilihBerkas();
    if (f == null || !mounted) return;
    final pin = await mintaPin(
      context,
      kunci: 'pin_pulihkan',
      judul: 'PIN backup',
      keterangan:
          'Masukkan PIN aplikasi yang berlaku saat backup ini dibuat. '
          'Setelah dipulihkan, PIN itu menjadi PIN aplikasi.',
    );
    if (pin == null || !mounted) return;
    setState(() => _proses = true);
    try {
      final isi = await ref.read(backupRepositoryProvider).baca(f, pin);
      if (mounted) setState(() => _isi = isi);
    } on GalatBackup catch (e) {
      if (mounted) setState(() => _galat = e.pesan);
    } catch (_) {
      if (mounted) setState(() => _galat = 'File tidak bisa dibaca.');
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  Future<void> _pulihkan() async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ganti data?'),
        content: const Text(
          'Data di HP ini akan diganti dengan isi backup. Order, pelanggan, '
          'dan pengaturan yang belum ada di backup akan hilang.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Batal'),
          ),
          FilledButton(
            key: const ValueKey('pulihkan.ya'),
            style: gayaTombolRingkas,
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Ganti data'),
          ),
        ],
      ),
    );
    if (ya != true || !mounted) return;
    setState(() => _proses = true);
    try {
      await ref.read(backupRepositoryProvider).siapkanPulihkan(_isi!);
      if (!mounted) return;
      setState(() => _selesai = true);
      // Database dibuka ulang dari awal oleh aplikasi.
      await ref.read(perangkatProvider).mulaiUlang();
    } catch (e) {
      if (mounted) setState(() => _galat = 'Gagal memulihkan: $e');
    } finally {
      if (mounted) setState(() => _proses = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final m = _isi?.manifest;
    return Scaffold(
      appBar: AppBar(title: const Text('Pulihkan data')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Pilih file backup BeresIn (.beresin) dari folder Documents/'
            'BeresIn, Google Drive, atau WhatsApp.',
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            key: const ValueKey('pulihkan.pilih'),
            onPressed: _proses || _selesai ? null : _pilih,
            icon: const Icon(Icons.folder_open),
            label: const Text('Pilih file backup'),
          ),
          if (_galat != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                _galat!,
                key: const ValueKey('pulihkan.galat'),
                style: TextStyle(color: t.colorScheme.error),
              ),
            ),
          if (m != null) ...[
            const SizedBox(height: 16),
            Card(
              key: const ValueKey('pulihkan.info'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Laundry: ${m.namaLaundry ?? '-'}\n'
                  'Dibuat: ${formatTanggalWaktu(m.dibuatPada)}\n'
                  'Versi aplikasi: ${m.versiAplikasi}',
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              key: const ValueKey('pulihkan.konfirmasi'),
              onPressed: _proses || _selesai ? null : _pulihkan,
              child: const Text('Pulihkan data ini'),
            ),
          ],
          if (_selesai)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text(
                'Data siap dipulihkan. Bila aplikasi tidak terbuka ulang '
                'sendiri, tutup lalu buka kembali BeresIn.',
                key: ValueKey('pulihkan.selesai'),
              ),
            ),
        ],
      ),
    );
  }
}
