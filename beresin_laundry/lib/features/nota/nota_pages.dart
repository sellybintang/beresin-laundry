import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/providers.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/nota_repository.dart';
import '../../domain/nota/isi_nota.dart';
import '../../platform/printer_bluetooth.dart';
import '../umum/widget_umum.dart';

/// Menjalankan [aksi] cetak; bila printer gagal, tanya Coba lagi / Nanti
/// (USERFLOW F02, US-1101 KP3). `true` bila tercetak.
Future<bool> cetakDenganCobaLagi(
  BuildContext context,
  Future<void> Function() aksi,
) async {
  while (true) {
    try {
      await aksi();
      return true;
    } on GalatPrinter catch (e) {
      if (!context.mounted) return false;
      final lagi = await showDialog<bool>(
        context: context,
        builder: (d) => AlertDialog(
          title: const Text('Belum tercetak'),
          content: Text(
            '${e.pesan}\n\nOrder tetap tersimpan. Nota bisa dicetak ulang '
            'dari detail order.',
          ),
          actions: [
            TextButton(
              key: const ValueKey('cetak.nanti'),
              onPressed: () => Navigator.pop(d, false),
              child: const Text('Nanti'),
            ),
            FilledButton(
              style: gayaTombolRingkas,
              key: const ValueKey('cetak.coba_lagi'),
              onPressed: () => Navigator.pop(d, true),
              child: const Text('Coba lagi'),
            ),
          ],
        ),
      );
      if (lagi != true) return false;
    }
  }
}

/// US-1103 KP1: jumlah kantong diinput saat cetak label. `null` = lewati.
Future<int?> mintaJumlahKantong(BuildContext context) {
  final c = TextEditingController(text: '1');
  final form = GlobalKey<FormState>();
  return showDialog<int>(
    context: context,
    builder: (d) => AlertDialog(
      title: const Text('Cetak label cucian'),
      content: Form(
        key: form,
        child: TextFormField(
          key: const ValueKey('label.jumlah'),
          controller: c,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Jumlah kantong'),
          validator: (v) => LabelCucian.validasiJumlah(int.tryParse(v ?? '')),
        ),
      ),
      actions: [
        TextButton(
          key: const ValueKey('label.lewati'),
          onPressed: () => Navigator.pop(d),
          child: const Text('Lewati'),
        ),
        FilledButton(
          style: gayaTombolRingkas,
          key: const ValueKey('label.cetak'),
          onPressed: () {
            if (form.currentState!.validate()) {
              Navigator.pop(d, int.parse(c.text));
            }
          },
          child: const Text('Cetak'),
        ),
      ],
    ),
  );
}

/// USERFLOW F02 sesudah Simpan: nota terima lalu label (bila ada printer).
Future<void> alurCetakOrderBaru(
  BuildContext context,
  WidgetRef ref,
  String pesananId,
) async {
  final nota = ref.read(notaRepositoryProvider);
  if (await nota.printerTersimpan() == null || !context.mounted) return;
  await cetakDenganCobaLagi(
    context,
    () => nota.cetak(JenisNota.terima, pesananId),
  );
  if (!context.mounted) return;
  final n = await mintaJumlahKantong(context);
  if (n == null || !context.mounted) return;
  await cetakDenganCobaLagi(
    context,
    () => nota.cetak(JenisNota.labelCucian, pesananId, jumlahKantong: n),
  );
}

/// Tampilan nota di layar (sama dengan hasil cetak) untuk dilihat,
/// dicetak ulang (US-1105), atau dibagikan sebagai gambar (P-26).
class TampilanNota extends ConsumerWidget {
  const TampilanNota({super.key, required this.baris, required this.lebarMm});

  final List<BarisCetak> baris;
  final int lebarMm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logo = ref.watch(pengaturanProvider).value?.logoPath;
    final kolom = LebarKertas.kolom(lebarMm);
    const ukuran = 13.0;
    // Lebar huruf monospace ≈ 0,6 × ukuran.
    final lebar = kolom * ukuran * 0.6 + 24;
    TextStyle gaya(BarisCetak b) => TextStyle(
      fontFamily: 'monospace',
      fontFamilyFallback: const ['RobotoMono', 'Courier'],
      fontSize: b.besar ? ukuran * 2 : ukuran,
      height: 1.25,
      fontWeight: b.tebal ? FontWeight.bold : FontWeight.normal,
      color: Colors.black,
    );
    return Container(
      width: lebar,
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final b in baris)
            if (b.logo)
              if (logo != null && File(logo).existsSync())
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Image.file(File(logo), height: 64),
                )
              else
                const SizedBox.shrink()
            else
              Text(
                b.teks,
                textAlign: b.rata == RataNota.tengah
                    ? TextAlign.center
                    : TextAlign.left,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: gaya(b),
              ),
        ],
      ),
    );
  }
}

/// SCR-10 ⋮ → Nota & cetak ulang.
class NotaPage extends ConsumerStatefulWidget {
  const NotaPage({super.key, required this.id});
  final String id;

  @override
  ConsumerState<NotaPage> createState() => _NotaPageState();
}

class _NotaPageState extends ConsumerState<NotaPage> {
  final _bingkai = GlobalKey();
  var _jenis = JenisNota.terima;
  final _kantong = 1;
  Future<List<BarisNota>>? _isi;
  var _sibuk = false;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  void _muat() => _isi = ref
      .read(notaRepositoryProvider)
      .isi(_jenis, widget.id, jumlahKantong: _kantong, cetakUlang: true);

  Future<void> _cetak() async {
    var n = _kantong;
    if (_jenis == JenisNota.labelCucian) {
      final j = await mintaJumlahKantong(context);
      if (j == null || !mounted) return;
      n = j;
    }
    setState(() => _sibuk = true);
    final ok = await cetakDenganCobaLagi(
      context,
      () => ref
          .read(notaRepositoryProvider)
          .cetak(_jenis, widget.id, jumlahKantong: n, cetakUlang: true),
    );
    if (!mounted) return;
    setState(() => _sibuk = false);
    if (ok) tampilkanPesan(context, '${_jenis.label} dicetak ulang');
  }

  /// P-26: gambar nota dibagikan lewat menu Bagikan HP (tanpa internet di
  /// aplikasi; owner memilih WhatsApp, dll.).
  Future<void> _bagikan(PesananRow o) async {
    setState(() => _sibuk = true);
    try {
      final r =
          _bingkai.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final img = await r.toImage(pixelRatio: 2.5);
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      img.dispose();
      final dir = await getTemporaryDirectory();
      final f = File(p.join(dir.path, '${o.noNota}.png'));
      await f.writeAsBytes(png!.buffer.asUint8List());
      await ref
          .read(notaRepositoryProvider)
          .catat(widget.id, '${_jenis.label} dibagikan sebagai gambar');
      await SharePlus.instance.share(
        ShareParams(files: [XFile(f.path, mimeType: 'image/png')]),
      );
    } catch (e) {
      if (mounted) tampilkanPesan(context, 'Gagal membagikan: $e', galat: true);
    } finally {
      if (mounted) setState(() => _sibuk = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(detailPesananNotaProvider(widget.id)).value;
    final lebarMm = ref.watch(printerProvider).value?.lebarMm ?? 58;
    final adaPrinter = ref.watch(printerProvider).value != null;
    return Scaffold(
      appBar: AppBar(title: Text(detail?.noNota ?? 'Nota')),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SegmentedButton<JenisNota>(
                    key: const ValueKey('nota.jenis'),
                    showSelectedIcon: false,
                    segments: [
                      const ButtonSegment(
                        value: JenisNota.terima,
                        label: Text('Nota terima'),
                      ),
                      const ButtonSegment(
                        value: JenisNota.labelCucian,
                        label: Text('Label'),
                      ),
                      if (detail.diambilPada != null)
                        const ButtonSegment(
                          value: JenisNota.pengambilan,
                          label: Text('Pengambilan'),
                        ),
                    ],
                    selected: {_jenis},
                    onSelectionChanged: (s) => setState(() {
                      _jenis = s.first;
                      _muat();
                    }),
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.grey.shade300,
                    width: double.infinity,
                    child: FutureBuilder<List<BarisNota>>(
                      future: _isi,
                      builder: (c, s) {
                        if (s.hasError) {
                          return Center(child: Text('${s.error}'));
                        }
                        if (!s.hasData) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        return SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: RepaintBoundary(
                                key: _bingkai,
                                child: TampilanNota(
                                  key: const ValueKey('nota.pratinjau'),
                                  baris: TataNota.baris(
                                    s.data!,
                                    LebarKertas.kolom(lebarMm),
                                  ),
                                  lebarMm: lebarMm,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            key: const ValueKey('nota.bagikan'),
                            icon: const Icon(Icons.share_outlined),
                            label: const Text('Bagikan'),
                            onPressed: _sibuk ? null : () => _bagikan(detail),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            key: const ValueKey('nota.cetak'),
                            icon: const Icon(Icons.print_outlined),
                            label: const Text('Cetak ulang'),
                            onPressed: _sibuk || !adaPrinter ? null : _cetak,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!adaPrinter)
                  const Padding(
                    padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: Text(
                      'Belum ada printer. Sambungkan di Lainnya › Printer.',
                    ),
                  ),
              ],
            ),
    );
  }
}

final detailPesananNotaProvider = StreamProvider.autoDispose
    .family<PesananRow?, String>((ref, id) {
      final db = ref.watch(databaseProvider);
      return (db.select(
        db.pesanan,
      )..where((x) => x.id.equals(id))).watchSingleOrNull();
    });
