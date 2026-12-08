import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/pelanggan_repository.dart';
import '../../data/repository/pengaturan_repository.dart';
import '../../data/repository/pesanan_repository.dart';
import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../umum/widget_umum.dart';

/// Hasil pencarian pelanggan (US-401 KP2): nama, no. HP, jumlah order,
/// tanda piutang.
class PelangganTile extends StatelessWidget {
  const PelangganTile({super.key, required this.data, this.onTap});

  final PelangganRingkas data;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final p = data.pelanggan;
    final t = Theme.of(context);
    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        child: Text(p.nama.isEmpty ? '?' : p.nama[0].toUpperCase()),
      ),
      title: Text(p.nama),
      subtitle: Text(
        [p.noHp ?? 'Tanpa no. HP', '${data.jumlahOrder} order'].join(' · '),
      ),
      trailing: data.piutangRp > 0
          ? Chip(
              label: Text('Piutang ${formatRupiah(data.piutangRp)}'),
              labelStyle: TextStyle(color: t.colorScheme.onErrorContainer),
              backgroundColor: t.colorScheme.errorContainer,
              side: BorderSide.none,
              visualDensity: VisualDensity.compact,
            )
          : null,
    );
  }
}

/// Form pelanggan (US-402 KP1). Mengembalikan id pelanggan yang dipilih:
/// pelanggan baru, atau pelanggan lama bila owner memilihnya saat no. HP
/// sama (US-402 KP2).
Future<String?> dialogPelanggan(
  BuildContext context,
  WidgetRef ref, {
  PelangganRow? pelanggan,
  String awalan = '',
}) {
  final angka = RegExp(r'^[0-9+\s-]+$').hasMatch(awalan.trim());
  final nama = TextEditingController(
    text: pelanggan?.nama ?? (angka ? '' : awalan.trim()),
  );
  final noHp = TextEditingController(
    text: pelanggan?.noHp ?? (angka ? awalan.trim() : ''),
  );
  final alamat = TextEditingController(text: pelanggan?.alamat ?? '');
  final catatan = TextEditingController(text: pelanggan?.catatan ?? '');
  final form = GlobalKey<FormState>();

  return showDialog<String>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(pelanggan == null ? 'Pelanggan baru' : 'Ubah pelanggan'),
      content: Form(
        key: form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                key: const ValueKey('pelanggan.nama'),
                controller: nama,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: PelangganRepository.validasiNama,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('pelanggan.no_hp'),
                controller: noHp,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'No. HP / WhatsApp (disarankan)',
                  helperText: '10–13 digit, boleh dikosongkan',
                ),
                validator: AturanPengaturan.validasiNoHp,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('pelanggan.alamat'),
                controller: alamat,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('pelanggan.catatan'),
                controller: catatan,
                decoration: const InputDecoration(labelText: 'Catatan'),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(d),
          child: const Text('Batal'),
        ),
        FilledButton(
          style: gayaTombolRingkas,
          key: const ValueKey('pelanggan.simpan'),
          onPressed: () async {
            if (!form.currentState!.validate()) return;
            final repo = ref.read(pelangganRepositoryProvider);
            Future<String> simpan({bool izinkan = false}) => repo.simpan(
              id: pelanggan?.id,
              nama: nama.text,
              noHp: noHp.text,
              alamat: alamat.text,
              catatan: catatan.text,
              izinkanNoHpSama: izinkan,
            );
            try {
              final id = await simpan();
              if (d.mounted) Navigator.pop(d, id);
            } on GalatNoHpSama catch (e) {
              if (!d.mounted) return;
              final pilihan = await showDialog<String>(
                context: d,
                builder: (c) => AlertDialog(
                  title: const Text('No. HP sudah terdaftar'),
                  content: Text(
                    'No. HP ini milik pelanggan "${e.pelanggan.nama}". '
                    'Pakai pelanggan tersebut?',
                  ),
                  actions: [
                    TextButton(
                      key: const ValueKey('pelanggan.tetap_baru'),
                      onPressed: () => Navigator.pop(c, 'baru'),
                      child: const Text('Tetap simpan baru'),
                    ),
                    FilledButton(
                      style: gayaTombolRingkas,
                      key: const ValueKey('pelanggan.pakai_lama'),
                      onPressed: () => Navigator.pop(c, 'lama'),
                      child: const Text('Pakai pelanggan lama'),
                    ),
                  ],
                ),
              );
              if (!d.mounted) return;
              if (pilihan == 'lama') {
                Navigator.pop(d, e.pelanggan.id);
              } else if (pilihan == 'baru') {
                final ok = await jalankanAksi(d, () async {
                  final id = await simpan(izinkan: true);
                  if (d.mounted) Navigator.pop(d, id);
                });
                if (!ok) return;
              }
            } on GalatValidasi catch (e) {
              if (d.mounted) tampilkanPesan(d, e.pesan, galat: true);
            }
          },
          child: const Text('Simpan'),
        ),
      ],
    ),
  );
}

/// SCR-17 daftar pelanggan (US-401).
class PelangganListPage extends ConsumerStatefulWidget {
  const PelangganListPage({super.key});

  @override
  ConsumerState<PelangganListPage> createState() => _PelangganListPageState();
}

class _PelangganListPageState extends ConsumerState<PelangganListPage> {
  String _kueri = '';

  @override
  Widget build(BuildContext context) {
    final hasil = ref.watch(_cariPelangganProvider(_kueri));
    return Scaffold(
      appBar: AppBar(title: const Text('Pelanggan')),
      floatingActionButton: FloatingActionButton.extended(
        key: const ValueKey('pelanggan.tambah'),
        onPressed: () async {
          final id = await dialogPelanggan(context, ref, awalan: _kueri);
          if (id != null && context.mounted) {
            context.go('/lainnya/pelanggan/$id');
          }
        },
        icon: const Icon(Icons.person_add_alt),
        label: const Text('Pelanggan'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              key: const ValueKey('pelanggan.cari'),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari nama atau no. HP',
              ),
              onChanged: (v) => setState(() => _kueri = v),
            ),
          ),
          Expanded(
            child: hasil.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (daftar) => daftar.isEmpty
                  ? LayarKosong(
                      ikon: Icons.people_outline,
                      judul: _kueri.isEmpty
                          ? 'Belum ada pelanggan'
                          : 'Tidak ditemukan',
                      keterangan:
                          'Pelanggan juga bisa ditambah langsung dari Order '
                          'Baru.',
                    )
                  : ListView(
                      padding: const EdgeInsets.only(bottom: 88),
                      children: [
                        for (final p in daftar)
                          PelangganTile(
                            key: ValueKey('pelanggan.item_${p.pelanggan.id}'),
                            data: p,
                            onTap: () => context.go(
                              '/lainnya/pelanggan/${p.pelanggan.id}',
                            ),
                          ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

final _cariPelangganProvider = StreamProvider.autoDispose
    .family<List<PelangganRingkas>, String>(
      (ref, kueri) => ref.watch(pelangganRepositoryProvider).pantauCari(kueri),
    );

final pelangganDetailProvider = StreamProvider.autoDispose
    .family<PelangganDetail?, String>(
      (ref, id) => ref.watch(pelangganRepositoryProvider).pantauDetail(id),
    );

/// Detail pelanggan (US-403): daftar order, total belanja, piutang.
class PelangganDetailPage extends ConsumerWidget {
  const PelangganDetailPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(pelangganDetailProvider(id));
    final d = data.value;
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(d?.pelanggan.nama ?? 'Pelanggan'),
        actions: [
          if (d != null)
            IconButton(
              key: const ValueKey('pelanggan.ubah'),
              tooltip: 'Ubah',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () =>
                  dialogPelanggan(context, ref, pelanggan: d.pelanggan),
            ),
        ],
      ),
      body: d == null
          ? Center(
              child: data.isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Pelanggan tidak ditemukan'),
            )
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ListTile(
                  leading: const Icon(Icons.phone_outlined),
                  title: Text(d.pelanggan.noHp ?? 'Tanpa no. HP'),
                ),
                if (d.pelanggan.alamat != null)
                  ListTile(
                    leading: const Icon(Icons.place_outlined),
                    title: Text(d.pelanggan.alamat!),
                  ),
                if (d.pelanggan.catatan != null)
                  ListTile(
                    leading: const Icon(Icons.notes_outlined),
                    title: Text(d.pelanggan.catatan!),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _Angka(
                        'Order',
                        '${d.order.where((o) => o.pesanan.dibatalkanPada == null).length}',
                      ),
                      _Angka('Total belanja', formatRupiah(d.totalBelanjaRp)),
                      _Angka(
                        'Piutang',
                        formatRupiah(d.piutangRp),
                        warna: d.piutangRp > 0 ? t.colorScheme.error : null,
                      ),
                    ],
                  ),
                ),
                const JudulBagian('Riwayat order'),
                if (d.order.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('Belum ada order'),
                  ),
                for (final o in d.order)
                  ListTile(
                    key: ValueKey('pelanggan.order_${o.pesanan.id}'),
                    title: Text(o.pesanan.noNota),
                    subtitle: Text(
                      '${formatTanggal(DateTime.fromMillisecondsSinceEpoch(o.pesanan.dibuatPada))}'
                      ' · ${StatusPesanan.label(o.pesanan.status)}',
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(formatRupiah(o.pesanan.totalRp)),
                        if (o.sisaRp > 0 && o.pesanan.dibatalkanPada == null)
                          Text(
                            'sisa ${formatRupiah(o.sisaRp)}',
                            style: TextStyle(color: t.colorScheme.error),
                          ),
                      ],
                    ),
                    onTap: () => context.push('/pesanan/${o.pesanan.id}'),
                  ),
              ],
            ),
    );
  }
}

class _Angka extends StatelessWidget {
  const _Angka(this.label, this.nilai, {this.warna});
  final String label;
  final String nilai;
  final Color? warna;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.labelMedium),
            const SizedBox(height: 4),
            FittedBox(
              child: Text(
                nilai,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: warna),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
