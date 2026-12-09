import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/repository/nota_repository.dart';
import '../../data/repository/pembayaran_repository.dart';
import '../../data/repository/pesanan_repository.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/order/tidak_diambil.dart';
import '../bayar/form_bayar.dart';
import '../nota/nota_pages.dart';
import '../order/detail_bagian.dart';
import '../order/order_pages.dart' show pesananDetailProvider;
import '../umum/widget_umum.dart';

DateTime _w(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

/// SCR-15 Pengambilan & pelunasan (US-803, US-804, USERFLOW F06).
/// ID: `ambil.pengambil_lain`, `ambil.nama`, `ambil.simpan`, panel `ambil.*`.
class AmbilPage extends ConsumerStatefulWidget {
  const AmbilPage({super.key, required this.id});
  final String id;

  @override
  ConsumerState<AmbilPage> createState() => _AmbilPageState();
}

class _AmbilPageState extends ConsumerState<AmbilPage> {
  final _nama = TextEditingController();
  var _diwakilkan = false;
  InputBayar? _pelunasan;
  var _menyimpan = false;

  @override
  void dispose() {
    _nama.dispose();
    super.dispose();
  }

  Future<void> _simpan(PesananDetail d) async {
    final o = d.pesanan;
    final belumSiap = o.status != StatusPesanan.siapDiambil;
    if (belumSiap) {
      // US-804: konfirmasi; siklus yang belum berjalan dihapus dari antrian.
      final ya = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: const Text('Cucian belum Siap Diambil'),
          content: Text(
            'Status sekarang ${StatusPesanan.label(o.status)}. Tetap '
            'serahkan? Siklus yang belum berjalan akan dihapus dari antrian.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: gayaTombolRingkas,
              key: const ValueKey('ambil.konfirmasi_belum_siap'),
              onPressed: () => Navigator.pop(c, true),
              child: const Text('Tetap serahkan'),
            ),
          ],
        ),
      );
      if (ya != true || !mounted) return;
    }
    setState(() => _menyimpan = true);
    final router = GoRouter.of(context);
    final ok = await jalankanAksi(
      context,
      () => ref
          .read(pesananRepositoryProvider)
          .ambil(
            o.id,
            namaPengambil: _diwakilkan ? _nama.text : null,
            pelunasan: d.sisaRp > 0 ? _pelunasan : null,
            belumSiapDisetujui: belumSiap,
          ),
      pesanBerhasil:
          '${o.noNota} diambil · Selesai'
          '${(_pelunasan?.kembalianRp ?? 0) > 0 && d.sisaRp > 0 ? ' · kembalian ${formatRupiah(_pelunasan!.kembalianRp)}' : ''}',
    );
    if (!mounted) return;
    setState(() => _menyimpan = false);
    if (!ok) return;
    // US-803 KP3: nota pengambilan otomatis (bisa dimatikan).
    final p = ref.read(pengaturanProvider).value;
    final nota = ref.read(notaRepositoryProvider);
    if ((p?.cetakOtomatisPengambilan ?? true) &&
        await nota.printerTersimpan() != null &&
        mounted) {
      await cetakDenganCobaLagi(
        context,
        () => nota.cetak(JenisNota.pengambilan, o.id),
      );
    }
    if (router.canPop()) router.pop();
  }

  @override
  Widget build(BuildContext context) {
    final d = ref.watch(pesananDetailProvider(widget.id)).value;
    if (d == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final o = d.pesanan;
    final t = Theme.of(context);
    final sisa = d.sisaRp;
    final galat = sisa > 0
        ? (_pelunasan == null
              ? 'Isi pelunasan'
              : AturanBayar.validasiLunas(_pelunasan!, sisa))
        : null;
    final namaKosong = _diwakilkan && _nama.text.trim().isEmpty;
    return Scaffold(
      appBar: AppBar(title: Text('Ambil ${o.noNota}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(o.namaPelangganSnapshot, style: t.textTheme.titleMedium),
          Text('${StatusPesanan.label(o.status)} · ${o.kelasNamaSnapshot}'),
          if (o.status != StatusPesanan.siapDiambil)
            const KotakPeringatan(
              'Cucian belum Siap Diambil. Pastikan cucian sudah siap sebelum '
              'diserahkan.',
              key: ValueKey('ambil.peringatan_belum_siap'),
            ),
          const Divider(height: 24),
          _Baris('Total', formatRupiah(o.totalRp)),
          _Baris('Sudah dibayar', formatRupiah(d.dibayarRp)),
          _Baris(
            'Sisa tagihan',
            formatRupiah(sisa),
            kunci: const ValueKey('ambil.sisa'),
            gaya: t.textTheme.titleLarge,
          ),
          if (sisa > 0) ...[
            const JudulBagian('Pelunasan'),
            PanelBayar(
              kunci: 'ambil',
              tagihanRp: sisa,
              nominalTetap: true,
              onBerubah: (v) => setState(() => _pelunasan = v),
            ),
          ] else
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Sudah LUNAS.'),
            ),
          const JudulBagian('Diambil oleh'),
          SwitchListTile(
            key: const ValueKey('ambil.pengambil_lain'),
            contentPadding: EdgeInsets.zero,
            title: const Text('Diwakilkan orang lain'),
            value: _diwakilkan,
            onChanged: (v) => setState(() => _diwakilkan = v),
          ),
          if (_diwakilkan)
            TextField(
              key: const ValueKey('ambil.nama'),
              controller: _nama,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Nama pengambil'),
              onChanged: (_) => setState(() {}),
            ),
          if (galat != null && _pelunasan != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(galat, style: TextStyle(color: t.colorScheme.error)),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton(
            key: const ValueKey('ambil.simpan'),
            onPressed: _menyimpan || galat != null || namaKosong
                ? null
                : () => _simpan(d),
            child: Text(
              sisa > 0
                  ? 'Lunasi ${formatRupiah(sisa)} & selesai'
                  : 'Selesaikan pengambilan',
            ),
          ),
        ),
      ),
    );
  }
}

class _Baris extends StatelessWidget {
  const _Baris(this.a, this.b, {this.kunci, this.gaya});
  final String a;
  final String b;
  final Key? kunci;
  final TextStyle? gaya;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Expanded(child: Text(a, style: gaya)),
        Text(b, key: kunci, style: gaya),
      ],
    ),
  );
}

final belumDiambilProvider = StreamProvider.autoDispose<List<BelumDiambil>>(
  (ref) => ref.watch(pesananRepositoryProvider).pantauBelumDiambil(),
);

/// SCR-16 Cucian belum diambil & tindak lanjut (US-704, USERFLOW F09).
/// ID: `belum_diambil.item_<id>`, `belum_diambil.telepon_<id>`,
/// `belum_diambil.catat_<id>`.
class BelumDiambilPage extends ConsumerWidget {
  const BelumDiambilPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(belumDiambilProvider);
    final p = ref.watch(pengaturanProvider).value;
    return Scaffold(
      appBar: AppBar(title: const Text('Cucian belum diambil')),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (d) {
          if (d.isEmpty) {
            return LayarKosong(
              ikon: Icons.inventory_outlined,
              judul: 'Tidak ada cucian yang terlambat diambil',
              keterangan:
                  'Cucian Siap Diambil ditandai Belum Diambil setelah '
                  'H+${p?.batasBelumDiambilHari ?? 7} dan Perlu Tindak Lanjut '
                  'setelah H+${p?.batasTindakLanjutHari ?? 30} dari estimasi '
                  'selesai.',
            );
          }
          final tl = [
            for (final x in d)
              if (x.penanda == PenandaAmbil.perluTindakLanjut) x,
          ];
          final belum = [
            for (final x in d)
              if (x.penanda == PenandaAmbil.belumDiambil) x,
          ];
          return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              if (tl.isNotEmpty) ...[
                _Judul(
                  'Perlu Tindak Lanjut (≥ H+${p?.batasTindakLanjutHari ?? 30})',
                ),
                for (final x in tl) _KartuBelumDiambil(x),
              ],
              if (belum.isNotEmpty) ...[
                _Judul('Belum Diambil (≥ H+${p?.batasBelumDiambilHari ?? 7})'),
                for (final x in belum) _KartuBelumDiambil(x),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Judul extends StatelessWidget {
  const _Judul(this.teks);
  final String teks;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
    child: Text(teks, style: Theme.of(context).textTheme.titleSmall),
  );
}

class _KartuBelumDiambil extends ConsumerWidget {
  const _KartuBelumDiambil(this.x);
  final BelumDiambil x;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = x.pesanan;
    final tl = x.tindakLanjutTerakhir;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              key: ValueKey('belum_diambil.item_${o.id}'),
              title: Text('${o.noNota} · ${o.namaPelangganSnapshot}'),
              subtitle: Text(
                [
                  'Lewat ${x.lewatHari} hari dari estimasi selesai',
                  x.sisaRp > 0
                      ? 'Sisa tagihan ${formatRupiah(x.sisaRp)}'
                      : 'Lunas',
                  if (o.noHpSnapshot != null) o.noHpSnapshot!,
                  if (tl != null)
                    'Tindak lanjut ${formatTanggal(_w(tl.tanggalPada))}: '
                        '${tl.catatan ?? ''}',
                ].join('\n'),
              ),
              onTap: () => context.push('/pesanan/${o.id}'),
            ),
            Wrap(
              spacing: 8,
              children: [
                const SizedBox(width: 8),
                if (o.noHpSnapshot != null)
                  OutlinedButton.icon(
                    key: ValueKey('belum_diambil.telepon_${o.id}'),
                    icon: const Icon(Icons.call_outlined),
                    label: const Text('Telepon'),
                    onPressed: () =>
                        ref.read(perangkatProvider).telepon(o.noHpSnapshot!),
                  ),
                OutlinedButton.icon(
                  key: ValueKey('belum_diambil.catat_${o.id}'),
                  icon: const Icon(Icons.edit_note),
                  label: const Text('Catat'),
                  onPressed: () => dialogTindakLanjut(context, ref, o),
                ),
                FilledButton.tonal(
                  key: ValueKey('belum_diambil.ambil_${o.id}'),
                  onPressed: () => context.push('/pesanan/${o.id}/ambil'),
                  child: const Text('Ambil'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

final piutangProvider = StreamProvider.autoDispose<List<Piutang>>(
  (ref) => ref.watch(pembayaranRepositoryProvider).pantauPiutang(),
);

/// US-802 KP2: daftar piutang (order belum lunas) dengan sisa & umur.
/// ID: `piutang.total`, `piutang.item_<id>`.
class PiutangPage extends ConsumerWidget {
  const PiutangPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(piutangProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Piutang')),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (d) {
          if (d.isEmpty) {
            return const LayarKosong(
              ikon: Icons.account_balance_wallet_outlined,
              judul: 'Tidak ada piutang',
              keterangan: 'Semua order yang berjalan sudah lunas.',
            );
          }
          final total = d.fold<int>(0, (a, x) => a + x.sisaRp);
          return ListView(
            children: [
              ListTile(
                title: const Text('Total piutang'),
                subtitle: Text('${d.length} order belum lunas'),
                trailing: Text(
                  formatRupiah(total),
                  key: const ValueKey('piutang.total'),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const Divider(height: 1),
              for (final x in d)
                ListTile(
                  key: ValueKey('piutang.item_${x.pesanan.id}'),
                  title: Text(
                    '${x.pesanan.noNota} · ${x.pesanan.namaPelangganSnapshot}',
                  ),
                  subtitle: Text(
                    '${StatusPesanan.label(x.pesanan.status)} · umur '
                    '${x.umurHari} hari · dibayar ${formatRupiah(x.dibayarRp)}',
                  ),
                  trailing: Text(formatRupiah(x.sisaRp)),
                  onTap: () => context.push('/pesanan/${x.pesanan.id}'),
                ),
            ],
          );
        },
      ),
    );
  }
}
