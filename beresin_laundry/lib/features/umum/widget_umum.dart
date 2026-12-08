import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/repository/pengaturan_repository.dart';

/// Tombol isi-sendiri untuk dialog & baris tombol. Tema bawaan membuat
/// FilledButton selebar layar, yang tidak bisa dipakai di dalam baris.
final gayaTombolRingkas = FilledButton.styleFrom(
  minimumSize: const Size(96, 48),
);

/// Pesan singkat di bawah layar (USERFLOW prinsip navigasi).
void tampilkanPesan(BuildContext context, String pesan, {bool galat = false}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      content: Text(pesan),
      backgroundColor: galat ? Theme.of(context).colorScheme.error : null,
    ),
  );
}

/// Menjalankan [aksi]; menampilkan pesan galat validasi bila gagal.
/// Mengembalikan `true` bila berhasil.
Future<bool> jalankanAksi(
  BuildContext context,
  Future<void> Function() aksi, {
  String? pesanBerhasil,
}) async {
  try {
    await aksi();
    if (context.mounted && pesanBerhasil != null) {
      tampilkanPesan(context, pesanBerhasil);
    }
    return true;
  } on GalatValidasi catch (e) {
    if (context.mounted) tampilkanPesan(context, e.pesan, galat: true);
    return false;
  }
}

/// Keadaan kosong: penjelasan + aksi opsional (USERFLOW 4).
class LayarKosong extends StatelessWidget {
  const LayarKosong({
    super.key,
    required this.ikon,
    required this.judul,
    required this.keterangan,
    this.aksi,
  });

  final IconData ikon;
  final String judul;
  final String keterangan;
  final Widget? aksi;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 64, color: t.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              judul,
              style: t.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(keterangan, textAlign: TextAlign.center),
            if (aksi != null) ...[const SizedBox(height: 24), aksi!],
          ],
        ),
      ),
    );
  }
}

/// Kolom isian bilangan bulat positif.
class KolomAngka extends StatelessWidget {
  const KolomAngka({
    super.key,
    required this.controller,
    required this.label,
    this.akhiran,
    this.awalan,
    this.validator,
    this.bantuan,
    this.desimal = false,
  });

  final TextEditingController controller;
  final String label;
  final String? akhiran;
  final String? awalan;
  final String? bantuan;
  final String? Function(String?)? validator;
  final bool desimal;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.numberWithOptions(decimal: desimal),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          RegExp(desimal ? r'[0-9,.]' : r'[0-9.]'),
        ),
      ],
      decoration: InputDecoration(
        labelText: label,
        suffixText: akhiran,
        prefixText: awalan,
        helperText: bantuan,
        helperMaxLines: 3,
      ),
      validator: validator,
    );
  }
}

/// Judul bagian dalam daftar pengaturan.
class JudulBagian extends StatelessWidget {
  const JudulBagian(this.teks, {super.key});
  final String teks;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
    child: Text(
      teks,
      style: Theme.of(context).textTheme.titleSmall
          ?.copyWith(color: Theme.of(context).colorScheme.primary),
    ),
  );
}

/// Kotak peringatan kuning (USERFLOW 4: kuning = peringatan).
class KotakPeringatan extends StatelessWidget {
  const KotakPeringatan(this.teks, {super.key});
  final String teks;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: const Color(0xFFFFF8E1),
      border: Border.all(color: const Color(0xFFF9A825)),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.warning_amber_rounded, color: Color(0xFFE65100)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(teks, style: const TextStyle(color: Color(0xFF4E342E))),
        ),
      ],
    ),
  );
}
