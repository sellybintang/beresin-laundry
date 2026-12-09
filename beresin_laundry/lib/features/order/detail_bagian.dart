import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/pesanan_repository.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../bayar/form_bayar.dart';
import '../umum/widget_umum.dart';
import 'order_editor_page.dart' show mintaAlasan;

final pembayaranOrderProvider = StreamProvider.autoDispose
    .family<List<PembayaranRow>, String>(
      (ref, id) => ref.watch(pembayaranRepositoryProvider).pantauPembayaran(id),
    );

final tindakLanjutOrderProvider = StreamProvider.autoDispose
    .family<List<TindakLanjutRow>, String>(
      (ref, id) => ref.watch(pesananRepositoryProvider).pantauTindakLanjut(id),
    );

DateTime _w(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

/// SCR-10 bagian Pembayaran (USERFLOW F07): daftar pembayaran, tambah
/// pembayaran (US-802), batalkan pembayaran dengan alasan (US-805).
/// ID: `detail_order.tambah_bayar`, `detail_order.bayar_<id>`.
class BagianPembayaran extends ConsumerWidget {
  const BagianPembayaran({super.key, required this.detail});
  final PesananDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = detail.pesanan;
    final bayar = ref.watch(pembayaranOrderProvider(o.id)).value ?? const [];
    final t = Theme.of(context);
    final aktif =
        o.status != StatusPesanan.dibatalkan &&
        o.status != StatusPesanan.selesai;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const JudulBagian('Pembayaran'),
        if (bayar.isEmpty)
          const Text('Belum ada pembayaran (bayar saat ambil).'),
        for (final b in bayar)
          ListTile(
            key: ValueKey('detail_order.bayar_${b.id}'),
            contentPadding: EdgeInsets.zero,
            dense: true,
            title: Text(
              '${JenisBayar.label(b.jenis)} · '
              '${MetodeBayar.dariKode(b.metode).label}',
              style: b.dibatalkanPada != null
                  ? const TextStyle(decoration: TextDecoration.lineThrough)
                  : null,
            ),
            subtitle: Text(
              [
                formatTanggalWaktu(_w(b.dibayarPada)),
                if ((b.kembalianRp ?? 0) > 0)
                  'Diterima ${formatRupiah(b.diterimaRp!)}, kembali '
                      '${formatRupiah(b.kembalianRp!)}',
                if (b.dibatalkanPada != null)
                  'DIBATALKAN: ${b.alasanBatal ?? ''}',
              ].join('\n'),
            ),
            trailing: Text(
              b.jenis == JenisBayar.pengembalian
                  ? '-${formatRupiah(b.nominalRp)}'
                  : formatRupiah(b.nominalRp),
              style: b.dibatalkanPada != null
                  ? TextStyle(color: t.disabledColor)
                  : null,
            ),
            onTap: b.dibatalkanPada != null || !aktif
                ? null
                : () => _batalkanBayar(context, ref, b),
          ),
        if (aktif && detail.sisaRp > 0)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              key: const ValueKey('detail_order.tambah_bayar'),
              icon: const Icon(Icons.add),
              label: const Text('Tambah pembayaran'),
              onPressed: () =>
                  dialogTambahBayar(context, ref, o, detail.sisaRp),
            ),
          ),
      ],
    );
  }

  Future<void> _batalkanBayar(
    BuildContext context,
    WidgetRef ref,
    PembayaranRow b,
  ) async {
    final alasan = await mintaAlasan(
      context,
      judul: 'Batalkan pembayaran ${formatRupiah(b.nominalRp)}?',
      kunci: 'batal_bayar',
      contoh: 'Mis. salah catat nominal',
      tombol: 'Batalkan pembayaran',
    );
    if (alasan == null || !context.mounted) return;
    await jalankanAksi(
      context,
      () => ref.read(pembayaranRepositoryProvider).batalkan(b.id, alasan),
      pesanBerhasil: 'Pembayaran dibatalkan (tetap tercatat di riwayat)',
    );
  }
}

/// US-704 KP3: daftar & catat tindak lanjut. ID:
/// `detail_order.tindak_lanjut`.
class BagianTindakLanjut extends ConsumerWidget {
  const BagianTindakLanjut({super.key, required this.pesanan});
  final PesananRow pesanan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftar =
        ref.watch(tindakLanjutOrderProvider(pesanan.id)).value ?? const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const JudulBagian('Tindak lanjut'),
        for (final x in daftar)
          ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: const Icon(Icons.event_note_outlined),
            title: Text(x.catatan ?? ''),
            subtitle: Text(
              [
                formatTanggalWaktu(_w(x.tanggalPada)),
                if (x.janjiAmbilTanggal != null)
                  'Janji ambil ${_tanggal(x.janjiAmbilTanggal!)}',
              ].join(' · '),
            ),
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            key: const ValueKey('detail_order.tindak_lanjut'),
            icon: const Icon(Icons.edit_note),
            label: const Text('Catat tindak lanjut'),
            onPressed: () => dialogTindakLanjut(context, ref, pesanan),
          ),
        ),
      ],
    );
  }

  static String _tanggal(String ymd) {
    final p = ymd.split('-').map(int.parse).toList();
    return formatTanggal(DateTime(p[0], p[1], p[2]));
  }
}

/// US-704 KP3 / USERFLOW F09: tanggal (otomatis), catatan, janji ambil.
Future<void> dialogTindakLanjut(
  BuildContext context,
  WidgetRef ref,
  PesananRow o,
) async {
  final c = TextEditingController();
  DateTime? janji;
  final form = GlobalKey<FormState>();
  final ok = await showDialog<bool>(
    context: context,
    builder: (d) => StatefulBuilder(
      builder: (d, setD) => AlertDialog(
        title: Text('Tindak lanjut ${o.noNota}'),
        content: Form(
          key: form,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('tindak_lanjut.catatan'),
                controller: c,
                autofocus: true,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Catatan',
                  hintText: 'Mis. sudah ditelepon, janji ambil Sabtu',
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Catatan wajib diisi' : null,
              ),
              const SizedBox(height: 8),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    janji == null
                        ? 'Janji ambil: -'
                        : 'Janji ambil: ${formatTanggal(janji!)}',
                  ),
                  TextButton(
                    key: const ValueKey('tindak_lanjut.janji'),
                    onPressed: () async {
                      final now = ref.read(clockProvider).now();
                      final t = await showDatePicker(
                        context: d,
                        initialDate: now,
                        firstDate: DateTime(now.year, now.month, now.day),
                        lastDate: now.add(const Duration(days: 90)),
                      );
                      if (t != null) setD(() => janji = t);
                    },
                    child: const Text('Pilih tanggal'),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('tindak_lanjut.simpan'),
            onPressed: () {
              if (form.currentState!.validate()) Navigator.pop(d, true);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    ),
  );
  if (ok != true || !context.mounted) return;
  await jalankanAksi(
    context,
    () => ref
        .read(pesananRepositoryProvider)
        .catatTindakLanjut(o.id, catatan: c.text, janjiAmbil: janji),
    pesanBerhasil: 'Tindak lanjut tercatat',
  );
}
