import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/pesanan_repository.dart';
import '../mesin/mesin_pages.dart';
import '../umum/widget_umum.dart';
import 'order_editor_page.dart';

final _daftarProvider = StreamProvider.autoDispose
    .family<List<PesananRow>, String>(
      (ref, q) => ref.watch(pesananRepositoryProvider).pantauDaftar(q),
    );

final pesananDetailProvider = StreamProvider.autoDispose
    .family<PesananDetail?, String>(
      (ref, id) => ref.watch(pesananRepositoryProvider).pantauDetail(id),
    );

DateTime _waktu(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

/// Tab Order (SCR-11) versi Sprint 2: order terbaru + pencarian.
/// Tab per status & cucian belum diambil menyusul di Sprint 4–5.
class DaftarOrderPage extends ConsumerStatefulWidget {
  const DaftarOrderPage({super.key});

  @override
  ConsumerState<DaftarOrderPage> createState() => _DaftarOrderPageState();
}

class _DaftarOrderPageState extends ConsumerState<DaftarOrderPage> {
  String _kueri = '';

  @override
  Widget build(BuildContext context) {
    final daftar = ref.watch(_daftarProvider(_kueri));
    return Scaffold(
      appBar: AppBar(title: const Text('Order')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              key: const ValueKey('order.cari'),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari no. nota atau nama pelanggan',
              ),
              onChanged: (v) => setState(() => _kueri = v),
            ),
          ),
          Expanded(
            child: daftar.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (d) => d.isEmpty
                  ? LayarKosong(
                      ikon: Icons.receipt_long_outlined,
                      judul: _kueri.isEmpty
                          ? 'Belum ada order'
                          : 'Tidak ditemukan',
                      keterangan: 'Ketuk + Order Baru untuk mencatat cucian.',
                    )
                  : ListView(
                      padding: const EdgeInsets.only(bottom: 88),
                      children: [for (final o in d) OrderTile(pesanan: o)],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.pesanan});
  final PesananRow pesanan;

  @override
  Widget build(BuildContext context) {
    final o = pesanan;
    final batal = o.status == StatusPesanan.dibatalkan;
    return ListTile(
      key: ValueKey('order.item_${o.id}'),
      title: Text(
        '${o.noNota} · ${o.namaPelangganSnapshot}',
        style: batal
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      subtitle: Text(
        '${o.kelasNamaSnapshot} · ${StatusPesanan.label(o.status)} · '
        'estimasi ${formatWaktuRingkas(_waktu(o.estimasiNotaPada))}'
        '${o.berisikoTerlambat && !batal ? ' · Berisiko Terlambat' : ''}',
      ),
      trailing: Text(formatRupiah(o.totalRp)),
      onTap: () => context.push('/pesanan/${o.id}'),
    );
  }
}

/// SCR-10 Detail order (Sprint 2: rincian, kondisi, riwayat, ubah, batal).
class DetailOrderPage extends ConsumerWidget {
  const DetailOrderPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(pesananDetailProvider(id));
    final d = data.value;
    if (d == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: data.isLoading
              ? const CircularProgressIndicator()
              : const Text('Order tidak ditemukan'),
        ),
      );
    }
    final o = d.pesanan;
    final t = Theme.of(context);
    final bisaUbah = StatusPesanan.bisaDiubah(o.status);
    Widget baris(String a, String b, {TextStyle? gaya, Key? key}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(a, style: gaya)),
          Text(b, key: key, style: gaya),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(o.noNota),
        actions: [
          if (bisaUbah)
            PopupMenuButton<String>(
              key: const ValueKey('detail_order.menu'),
              onSelected: (v) => v == 'ubah'
                  ? context.push('/pesanan/${o.id}/ubah')
                  : _batalkan(context, ref, o),
              itemBuilder: (_) => const [
                PopupMenuItem(
                  key: ValueKey('detail_order.ubah'),
                  value: 'ubah',
                  child: Text('Ubah order'),
                ),
                PopupMenuItem(
                  key: ValueKey('detail_order.batalkan'),
                  value: 'batal',
                  child: Text('Batalkan order'),
                ),
              ],
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            children: [
              Chip(
                key: const ValueKey('detail_order.status'),
                label: Text(StatusPesanan.label(o.status)),
              ),
              Chip(label: Text(o.kelasNamaSnapshot)),
              if (o.berisikoTerlambat && o.status != StatusPesanan.dibatalkan)
                const Chip(
                  label: Text('Berisiko Terlambat'),
                  backgroundColor: Color(0xFFFFF8E1),
                ),
            ],
          ),
          if (o.status == StatusPesanan.dibatalkan)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                'Dibatalkan: ${o.alasanBatal ?? ''}',
                style: TextStyle(color: t.colorScheme.error),
              ),
            ),
          const SizedBox(height: 8),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_outline),
            title: Text(o.namaPelangganSnapshot),
            subtitle: Text(o.noHpSnapshot ?? 'Tanpa no. HP'),
            onTap: o.pelangganId == null
                ? null
                : () => context.go('/lainnya/pelanggan/${o.pelangganId}'),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.schedule),
            title: Text('Diterima ${formatTanggalWaktu(_waktu(o.dibuatPada))}'),
            subtitle: Text(
              [
                'Estimasi selesai (nota) '
                    '${formatTanggalWaktu(_waktu(o.estimasiNotaPada))}'
                    '${o.estimasiManual ? ' · manual' : ''}',
                if (o.estimasiTerkiniPada != null &&
                    o.estimasiTerkiniPada != o.estimasiNotaPada &&
                    o.status != StatusPesanan.dibatalkan)
                  'Estimasi terkini '
                      '${formatTanggalWaktu(_waktu(o.estimasiTerkiniPada!))}',
              ].join('\n'),
              key: const ValueKey('detail_order.estimasi'),
            ),
          ),
          DaftarSiklusOrder(pesananId: o.id),
          const JudulBagian('Rincian'),
          for (final i in d.item) ...[
            baris(
              '${i.namaSnapshot} ${_jumlah(i)}',
              formatRupiah(i.subtotalRp),
            ),
          ],
          const Divider(),
          baris('Subtotal', formatRupiah(o.subtotalRp)),
          if (o.biayaKelasRp > 0)
            baris('Biaya kelas', formatRupiah(o.biayaKelasRp)),
          if (o.diskonRp > 0) baris('Diskon', '-${formatRupiah(o.diskonRp)}'),
          baris(
            'Total',
            formatRupiah(o.totalRp),
            key: const ValueKey('detail_order.total'),
            gaya: t.textTheme.titleMedium,
          ),
          if (o.status != StatusPesanan.dibatalkan) ...[
            baris('Sudah dibayar', formatRupiah(d.dibayarRp)),
            baris(
              'Sisa tagihan',
              formatRupiah(d.sisaRp),
              gaya: d.sisaRp > 0 ? TextStyle(color: t.colorScheme.error) : null,
            ),
          ],
          if (d.kondisi.isNotEmpty ||
              o.catatanKondisi != null ||
              o.jumlahPotong != null) ...[
            const JudulBagian('Kondisi cucian'),
            if (o.jumlahPotong != null) Text('${o.jumlahPotong} potong'),
            if (d.kondisi.isNotEmpty) Text(d.kondisi.join(' · ')),
            if (o.catatanKondisi != null) Text(o.catatanKondisi!),
          ],
          const JudulBagian('Riwayat'),
          for (final r in d.riwayat)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(
                '${_jenisRiwayat(r.jenis)} · '
                '${formatWaktuRingkas(_waktu(r.terjadiPada))}',
              ),
              subtitle: r.alasan == null && _ringkasTotal(r) == null
                  ? null
                  : Text(
                      [
                        if (r.alasan != null) 'Alasan: ${r.alasan}',
                        ?_ringkasTotal(r),
                      ].join('\n'),
                    ),
            ),
        ],
      ),
    );
  }

  static String _jumlah(ItemPesananRow i) => i.tipeSnapshot == 'kiloan'
      ? formatBerat(i.beratInputG ?? i.beratG ?? 0)
      : '${formatJumlahMilli(i.jumlahMilli ?? 0)} ${i.satuanSnapshot ?? ''}';

  static String _jenisRiwayat(String j) => switch (j) {
    'dibuat' => 'Order dibuat',
    'diubah' => 'Order diubah',
    'dibatalkan' => 'Order dibatalkan',
    'siklus_mulai' => 'Siklus dimulai',
    'siklus_selesai' => 'Siklus selesai',
    'siklus_batal' => 'Siklus dibatalkan',
    _ => j,
  };

  static String? _ringkasTotal(RiwayatPesananRow r) {
    int? total(String? json) {
      if (json == null) return null;
      final v = jsonDecode(json);
      return v is Map && v['total'] is int ? v['total'] as int : null;
    }

    final a = total(r.sebelum);
    final b = total(r.sesudah);
    if (a != null && b != null && a != b) {
      return 'Total ${formatRupiah(a)} → ${formatRupiah(b)}';
    }
    return null;
  }

  /// US-506 / F08: konfirmasi + alasan wajib.
  Future<void> _batalkan(
    BuildContext context,
    WidgetRef ref,
    PesananRow o,
  ) async {
    final alasan = await mintaAlasan(
      context,
      judul: 'Batalkan order ${o.noNota}?',
      kunci: 'batal_order',
      contoh: 'Alasan pembatalan',
      tombol: 'Batalkan order',
    );
    if (alasan == null || !context.mounted) return;
    await jalankanAksi(
      context,
      () => ref.read(pesananRepositoryProvider).batalkan(o.id, alasan),
      pesanBerhasil: 'Order ${o.noNota} dibatalkan',
    );
  }
}
