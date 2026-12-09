import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/pengeluaran_repository.dart';
import '../../domain/laporan/laporan.dart';
import '../order/order_editor_page.dart' show mintaAlasan;
import '../umum/widget_umum.dart';

/// Pilihan periode bawaan (US-1002 KP1) + rentang bebas.
enum JenisPeriode {
  hariIni('Hari ini'),
  tujuhHari('7 hari'),
  bulanIni('Bulan ini'),
  bebas('Pilih tanggal');

  const JenisPeriode(this.label);
  final String label;
}

Periode periodeDari(JenisPeriode j, DateTime sekarang, Periode? bebas) =>
    switch (j) {
      JenisPeriode.hariIni => Periode.hariIni(sekarang),
      JenisPeriode.tujuhHari => Periode.tujuhHari(sekarang),
      JenisPeriode.bulanIni => Periode.bulanIni(sekarang),
      JenisPeriode.bebas => bebas ?? Periode.hariIni(sekarang),
    };

/// Baris chip periode; [kunci] = awalan ID elemen.
class PilihPeriode extends StatelessWidget {
  const PilihPeriode({
    super.key,
    required this.kunci,
    required this.jenis,
    required this.periode,
    required this.onBerubah,
  });

  final String kunci;
  final JenisPeriode jenis;
  final Periode periode;
  final void Function(JenisPeriode jenis, Periode? bebas) onBerubah;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final j in JenisPeriode.values)
              ChoiceChip(
                key: ValueKey('$kunci.periode_${j.name}'),
                label: Text(j.label),
                selected: jenis == j,
                onSelected: (_) async {
                  if (j != JenisPeriode.bebas) return onBerubah(j, null);
                  final r = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2026),
                    lastDate: DateTime.now().add(const Duration(days: 1)),
                    initialDateRange: DateTimeRange(
                      start: periode.dari,
                      end: periode.sampai,
                    ),
                  );
                  if (r != null) onBerubah(j, Periode(r.start, r.end));
                },
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            periode.dari == periode.sampai
                ? formatTanggal(periode.dari)
                : '${formatTanggal(periode.dari)} – ${formatTanggal(periode.sampai)}',
            key: ValueKey('$kunci.rentang'),
          ),
        ),
      ],
    );
  }
}

final _daftarPengeluaranProvider = StreamProvider.autoDispose
    .family<List<PengeluaranDenganKategori>, Periode>(
      (ref, p) => ref.watch(pengeluaranRepositoryProvider).pantau(p),
    );

/// US-901 Pengeluaran: daftar per periode, tambah, ubah, batal.
class PengeluaranPage extends ConsumerStatefulWidget {
  const PengeluaranPage({super.key});

  @override
  ConsumerState<PengeluaranPage> createState() => _PengeluaranPageState();
}

class _PengeluaranPageState extends ConsumerState<PengeluaranPage> {
  var _jenis = JenisPeriode.bulanIni;
  Periode? _bebas;

  @override
  Widget build(BuildContext context) {
    final sekarang = ref.watch(clockProvider).now();
    final periode = periodeDari(_jenis, sekarang, _bebas);
    final daftar = ref.watch(_daftarPengeluaranProvider(periode)).value;
    final total = (daftar ?? const [])
        .where((x) => x.pengeluaran.dibatalkanPada == null)
        .fold<int>(0, (a, x) => a + x.pengeluaran.nominalRp);
    return Scaffold(
      appBar: AppBar(title: const Text('Pengeluaran')),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('pengeluaran.tambah'),
        onPressed: () => bukaFormPengeluaran(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Catat'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          PilihPeriode(
            kunci: 'pengeluaran',
            jenis: _jenis,
            periode: periode,
            onBerubah: (j, b) => setState(() {
              _jenis = j;
              _bebas = b ?? _bebas;
            }),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              title: const Text('Total pengeluaran'),
              trailing: Text(
                formatRupiah(total),
                key: const ValueKey('pengeluaran.total'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
          if (daftar != null && daftar.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 32),
              child: LayarKosong(
                ikon: Icons.payments_outlined,
                judul: 'Belum ada pengeluaran',
                keterangan:
                    'Catat belanja deterjen, listrik, gaji, dll. agar laba '
                    'di Laporan akurat.',
              ),
            ),
          for (final x in daftar ?? const <PengeluaranDenganKategori>[])
            _BarisPengeluaran(x),
        ],
      ),
    );
  }
}

class _BarisPengeluaran extends ConsumerWidget {
  const _BarisPengeluaran(this.x);
  final PengeluaranDenganKategori x;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = x.pengeluaran;
    final batal = p.dibatalkanPada != null;
    final coret = batal
        ? const TextStyle(decoration: TextDecoration.lineThrough)
        : null;
    return ListTile(
      key: ValueKey('pengeluaran.item_${p.id}'),
      contentPadding: EdgeInsets.zero,
      title: Text(x.kategori, style: coret),
      subtitle: Text(
        [
          formatTanggal(DateTime.parse(p.tanggal)),
          if (p.catatan != null) p.catatan!,
          if (batal) 'DIBATALKAN: ${p.alasanBatal}',
        ].join(' · '),
      ),
      trailing: Text(formatRupiah(p.nominalRp), style: coret),
      onTap: batal ? null : () => bukaFormPengeluaran(context, ref, ada: p),
    );
  }
}

/// Form tambah/ubah pengeluaran (bottom sheet). ID elemen
/// `pengeluaran.tanggal/kategori/nominal/catatan/simpan/batalkan`.
Future<void> bukaFormPengeluaran(
  BuildContext context,
  WidgetRef ref, {
  PengeluaranRow? ada,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (_) => _FormPengeluaran(ada: ada),
);

class _FormPengeluaran extends ConsumerStatefulWidget {
  const _FormPengeluaran({this.ada});
  final PengeluaranRow? ada;

  @override
  ConsumerState<_FormPengeluaran> createState() => _FormPengeluaranState();
}

class _FormPengeluaranState extends ConsumerState<_FormPengeluaran> {
  late DateTime _tanggal;
  String? _kategoriId;
  late final TextEditingController _nominal;
  late final TextEditingController _catatan;
  String? _galat;

  @override
  void initState() {
    super.initState();
    final a = widget.ada;
    final s = ref.read(clockProvider).now();
    _tanggal = a == null
        ? DateTime(s.year, s.month, s.day)
        : DateTime.parse(a.tanggal);
    _kategoriId = a?.kategoriId;
    _nominal = TextEditingController(
      text: a == null ? '' : a.nominalRp.toString(),
    );
    _catatan = TextEditingController(text: a?.catatan ?? '');
  }

  @override
  void dispose() {
    _nominal.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    final nominal = parseRupiah(_nominal.text) ?? 0;
    final galat = PengeluaranRepository.validasi(
      nominalRp: nominal,
      kategoriId: _kategoriId,
    );
    if (galat != null) return setState(() => _galat = galat);
    await ref
        .read(pengeluaranRepositoryProvider)
        .simpan(
          id: widget.ada?.id,
          tanggal: _tanggal,
          kategoriId: _kategoriId!,
          nominalRp: nominal,
          catatan: _catatan.text,
        );
    if (!mounted) return;
    Navigator.of(context).pop();
    tampilkanPesan(context, 'Pengeluaran disimpan');
  }

  Future<void> _batalkan() async {
    final alasan = await mintaAlasan(
      context,
      judul: 'Batalkan pengeluaran?',
      kunci: 'batal_pengeluaran',
      contoh: 'mis. salah catat',
      tombol: 'Batalkan',
    );
    if (alasan == null) return;
    await ref
        .read(pengeluaranRepositoryProvider)
        .batalkan(widget.ada!.id, alasan);
    if (!mounted) return;
    Navigator.of(context).pop();
    tampilkanPesan(context, 'Pengeluaran dibatalkan');
  }

  @override
  Widget build(BuildContext context) {
    final kategori = (ref.watch(kategoriPengeluaranProvider).value ?? const [])
        .where((k) => !k.nonaktif || k.id == _kategoriId)
        .toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        16,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.ada == null ? 'Catat pengeluaran' : 'Ubah pengeluaran',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            ListTile(
              key: const ValueKey('pengeluaran.tanggal'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.event),
              title: Text(formatTanggal(_tanggal)),
              subtitle: const Text('Tanggal'),
              onTap: () async {
                final t = await showDatePicker(
                  context: context,
                  initialDate: _tanggal,
                  firstDate: DateTime(2026),
                  lastDate: ref
                      .read(clockProvider)
                      .now()
                      .add(const Duration(days: 1)),
                );
                if (t != null) setState(() => _tanggal = t);
              },
            ),
            DropdownButtonFormField<String>(
              key: const ValueKey('pengeluaran.kategori'),
              initialValue: _kategoriId,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: [
                for (final k in kategori)
                  DropdownMenuItem(value: k.id, child: Text(k.nama)),
              ],
              onChanged: (v) => setState(() => _kategoriId = v),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('pengeluaran.nominal'),
              controller: _nominal,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nominal',
                prefixText: 'Rp ',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('pengeluaran.catatan'),
              controller: _catatan,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
              ),
            ),
            if (_galat != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _galat!,
                  key: const ValueKey('pengeluaran.galat'),
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('pengeluaran.simpan'),
              onPressed: _simpan,
              child: const Text('Simpan'),
            ),
            if (widget.ada != null)
              TextButton(
                key: const ValueKey('pengeluaran.batalkan'),
                onPressed: _batalkan,
                child: const Text('Batalkan pengeluaran'),
              ),
          ],
        ),
      ),
    );
  }
}
