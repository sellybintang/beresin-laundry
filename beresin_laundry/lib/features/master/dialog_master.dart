import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/master_repository.dart';
import '../umum/widget_umum.dart';

/// Dialog tambah/ubah mesin cuci (wizard 3/4; master lengkap di Sprint 3).
///
/// ID elemen: `mesin.nama`, `mesin.kapasitas`, `mesin.durasi`, `mesin.simpan`.
Future<void> dialogMesin(
  BuildContext context,
  WidgetRef ref, {
  MesinRow? mesin,
}) {
  final jumlah = ref.read(mesinProvider).value?.length ?? 0;
  final nama = TextEditingController(
    text: mesin?.nama ?? 'Mesin ${String.fromCharCode(65 + jumlah % 26)}',
  );
  final kapasitas = TextEditingController(
    text: mesin == null ? '' : formatJumlahMilli(mesin.kapasitasG),
  );
  final durasi = TextEditingController(
    text: mesin?.durasiSiklusMenit.toString() ?? '',
  );
  final form = GlobalKey<FormState>();

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(mesin == null ? 'Tambah mesin cuci' : 'Ubah mesin cuci'),
      content: Form(
        key: form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('mesin.nama'),
                controller: nama,
                decoration: const InputDecoration(
                  labelText: 'Nama / nomor mesin',
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              KolomAngka(
                key: const ValueKey('mesin.kapasitas'),
                controller: kapasitas,
                label: 'Kapasitas per siklus',
                akhiran: 'kg',
                desimal: true,
                bantuan: 'Berat cucian kering maksimal sekali cuci',
                validator: (v) {
                  final g = parseDesimalMilli(v ?? '');
                  if (g == null || g <= 0) return 'Isi lebih dari 0';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              KolomAngka(
                key: const ValueKey('mesin.durasi'),
                controller: durasi,
                label: 'Durasi satu siklus',
                akhiran: 'menit',
                bantuan: 'Dari mulai cuci sampai mesin bisa dikosongkan',
                validator: (v) {
                  final m = int.tryParse((v ?? '').replaceAll('.', ''));
                  if (m == null || m <= 0) return 'Isi lebih dari 0';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Batal'),
        ),
        FilledButton(
          key: const ValueKey('mesin.simpan'),
          style: FilledButton.styleFrom(minimumSize: const Size(96, 48)),
          onPressed: () async {
            if (!form.currentState!.validate()) return;
            final repo = ref.read(masterRepositoryProvider);
            final kapasitasG = parseDesimalMilli(kapasitas.text)!;
            final durasiMenit = int.parse(durasi.text.replaceAll('.', ''));
            final ok = await jalankanAksi(dialogContext, () {
              return mesin == null
                  ? repo.tambahMesin(
                      nama: nama.text,
                      kapasitasG: kapasitasG,
                      durasiMenit: durasiMenit,
                    )
                  : repo.ubahMesin(
                      id: mesin.id,
                      nama: nama.text,
                      kapasitasG: kapasitasG,
                      durasiMenit: durasiMenit,
                    );
            });
            if (ok && dialogContext.mounted) Navigator.pop(dialogContext);
          },
          child: const Text('Simpan'),
        ),
      ],
    ),
  );
}

/// Dialog ubah harga layanan (wizard 4/4; form layanan lengkap di Sprint 2).
///
/// ID elemen: `layanan.harga`, `layanan.simpan_harga`.
Future<void> dialogHarga(
  BuildContext context,
  WidgetRef ref,
  LayananDenganSatuan item,
) {
  final l = item.layanan;
  final harga = TextEditingController(
    text: formatRupiah(l.hargaRp).replaceFirst('Rp ', ''),
  );
  final form = GlobalKey<FormState>();
  final per = l.tipe == 'kiloan' ? 'kg' : (item.satuan ?? 'satuan');

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l.nama),
      content: Form(
        key: form,
        child: KolomAngka(
          key: const ValueKey('layanan.harga'),
          controller: harga,
          label: 'Harga per $per',
          awalan: 'Rp ',
          validator: (v) {
            final h = parseRupiah(v ?? '');
            if (h == null || h <= 0) return 'Harga harus lebih dari Rp 0';
            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext),
          child: const Text('Batal'),
        ),
        FilledButton(
          key: const ValueKey('layanan.simpan_harga'),
          style: FilledButton.styleFrom(minimumSize: const Size(96, 48)),
          onPressed: () async {
            if (!form.currentState!.validate()) return;
            final ok = await jalankanAksi(
              dialogContext,
              () => ref
                  .read(masterRepositoryProvider)
                  .ubahHargaLayanan(l.id, parseRupiah(harga.text)!),
            );
            if (ok && dialogContext.mounted) Navigator.pop(dialogContext);
          },
          child: const Text('Simpan'),
        ),
      ],
    ),
  );
}

/// Ringkasan satu layanan: `Rp 7.000/kg · min. 3 kg` (mengikuti wireframe).
String ringkasanLayanan(LayananDenganSatuan item) {
  final l = item.layanan;
  if (l.tipe == 'kiloan') {
    final min = l.beratMinimalG > 0
        ? ' · min. ${formatBerat(l.beratMinimalG)}'
        : '';
    final mesin = l.pakaiMesin ? '' : ' · tanpa mesin';
    return '${formatRupiah(l.hargaRp)}/kg$min$mesin';
  }
  final bobot = l.pakaiMesin && l.bobotSetaraG != null
      ? ' · setara ${formatBerat(l.bobotSetaraG!)}'
      : ' · tanpa mesin';
  return '${formatRupiah(l.hargaRp)}/${item.satuan ?? 'satuan'}$bobot';
}
