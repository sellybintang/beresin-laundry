import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../domain/kalender/jam_buka.dart';
import '../umum/widget_umum.dart';

/// Penyunting jam buka–tutup per hari (US-204 KP1). Dipakai wizard 2/4 dan
/// Pengaturan → Jam Operasional.
///
/// ID elemen: `jam.hari_N.buka_tutup`, `jam.hari_N.jam_buka`,
/// `jam.hari_N.jam_tutup`, `jam.samakan`.
class EditorJamOperasional extends StatelessWidget {
  const EditorJamOperasional({
    super.key,
    required this.nilai,
    required this.onBerubah,
  });

  final Map<int, JamBuka> nilai;
  final ValueChanged<Map<int, JamBuka>> onBerubah;

  void _ubah(int hari, JamBuka jam) => onBerubah({...nilai, hari: jam});

  Future<void> _pilihJam(
    BuildContext context,
    int hari, {
    required bool buka,
  }) async {
    final jam = nilai[hari]!;
    final menit = buka ? jam.bukaMenit : jam.tutupMenit;
    final hasil = await showTimePicker(
      context: context,
      helpText: buka
          ? 'Jam buka ${namaHariPanjang[hari - 1]}'
          : 'Jam tutup ${namaHariPanjang[hari - 1]}',
      initialTime: TimeOfDay(hour: (menit ~/ 60) % 24, minute: menit % 60),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (hasil == null || !context.mounted) return;
    final m = hasil.hour * 60 + hasil.minute;
    final baru = buka
        ? jam.copyWith(bukaMenit: m)
        : jam.copyWith(tutupMenit: m == 0 ? 1440 : m);
    final galat = baru.validasi();
    if (galat != null) {
      tampilkanPesan(context, galat, galat: true);
      return;
    }
    _ubah(hari, baru);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var hari = 1; hari <= 7; hari++) _barisHari(context, hari),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            key: const ValueKey('jam.samakan'),
            icon: const Icon(Icons.copy_all_outlined),
            label: const Text('Samakan semua hari dengan Senin'),
            onPressed: () {
              final senin = nilai[1]!;
              onBerubah({
                for (var h = 1; h <= 7; h++)
                  h: nilai[h]!.copyWith(
                    bukaMenit: senin.bukaMenit,
                    tutupMenit: senin.tutupMenit,
                  ),
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _barisHari(BuildContext context, int hari) {
    final jam = nilai[hari]!;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              child: Text(
                namaHariPanjang[hari - 1],
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(
              child: jam.tutup
                  ? const Text(
                      'Tutup',
                      style: TextStyle(fontStyle: FontStyle.italic),
                    )
                  : Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        TextButton(
                          key: ValueKey('jam.hari_$hari.jam_buka'),
                          onPressed: () => _pilihJam(context, hari, buka: true),
                          child: Text(
                            formatMenitHari(jam.bukaMenit),
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                        const Text('–'),
                        TextButton(
                          key: ValueKey('jam.hari_$hari.jam_tutup'),
                          onPressed: () =>
                              _pilihJam(context, hari, buka: false),
                          child: Text(
                            formatMenitHari(jam.tutupMenit),
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                      ],
                    ),
            ),
            Switch(
              key: ValueKey('jam.hari_$hari.buka_tutup'),
              value: !jam.tutup,
              onChanged: (buka) => _ubah(hari, jam.copyWith(tutup: !buka)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Daftar tanggal libur khusus (US-204 KP2).
///
/// ID elemen: `libur.tambah`, `libur.hapus_YYYY-MM-DD`.
class DaftarHariLibur extends ConsumerWidget {
  const DaftarHariLibur({super.key});

  Future<void> _tambah(BuildContext context, WidgetRef ref) async {
    final sekarang = ref.read(clockProvider).now();
    final tanggal = await showDatePicker(
      context: context,
      helpText: 'Pilih tanggal libur',
      firstDate: DateTime(sekarang.year, sekarang.month, sekarang.day),
      lastDate: DateTime(sekarang.year + 3, 12, 31),
    );
    if (tanggal == null || !context.mounted) return;
    final ket = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Libur ${formatTanggal(tanggal)}'),
        content: TextField(
          key: const ValueKey('libur.keterangan'),
          controller: ket,
          autofocus: true,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            labelText: 'Keterangan (mis. Idul Fitri)',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            key: const ValueKey('libur.simpan'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await jalankanAksi(
      context,
      () => ref
          .read(pengaturanRepositoryProvider)
          .tambahHariLibur(tanggal, ket.text),
      pesanBerhasil: 'Hari libur ditambahkan',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libur = ref.watch(hariLiburProvider).value ?? const [];
    final hariIni = kunciTanggal(ref.watch(clockProvider).now());
    final mendatang = libur
        .where((l) => l.tanggal.compareTo(hariIni) >= 0)
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (mendatang.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('Belum ada tanggal libur khusus.'),
          ),
        for (final l in mendatang)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event_busy_outlined),
            title: Text(formatTanggal(parseKunciTanggal(l.tanggal))),
            subtitle: l.keterangan.isEmpty ? null : Text(l.keterangan),
            trailing: IconButton(
              key: ValueKey('libur.hapus_${l.tanggal}'),
              tooltip: 'Hapus',
              icon: const Icon(Icons.delete_outline),
              onPressed: () => ref
                  .read(pengaturanRepositoryProvider)
                  .hapusHariLibur(l.tanggal),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            key: const ValueKey('libur.tambah'),
            icon: const Icon(Icons.add),
            label: const Text('Tambah tanggal libur'),
            onPressed: () => _tambah(context, ref),
          ),
        ),
      ],
    );
  }
}
