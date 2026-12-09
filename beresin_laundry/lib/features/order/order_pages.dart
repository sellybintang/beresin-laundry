import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/pesanan_repository.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/order/tenggat.dart';
import '../../domain/order/tidak_diambil.dart';
import '../bayar/form_bayar.dart';
import '../mesin/mesin_pages.dart';
import '../umum/widget_umum.dart';
import 'detail_bagian.dart';
import 'order_editor_page.dart';

/// Tab di daftar order (US-701 KP1). "Semua" ditambahkan agar pencarian
/// bisa lintas status.
enum TabOrder {
  semua('Semua', 'semua', null),
  antri('Antri', 'antri', {StatusPesanan.diterima, StatusPesanan.antri}),
  dicuci('Dicuci', 'dicuci', {StatusPesanan.dicuci}),
  diproses('Diproses', 'diproses', {StatusPesanan.diproses}),
  siap('Siap Diambil', 'siap', {StatusPesanan.siapDiambil}),
  selesai('Selesai', 'selesai', {StatusPesanan.selesai}),
  batal('Dibatalkan', 'batal', {StatusPesanan.dibatalkan});

  const TabOrder(this.label, this.kunci, this.status);
  final String label;
  final String kunci;
  final Set<String>? status;
}

final _daftarProvider = StreamProvider.autoDispose
    .family<List<OrderRingkas>, ({String q, TabOrder tab})>(
      (ref, a) => ref
          .watch(pesananRepositoryProvider)
          .pantauDaftarRingkas(a.q, status: a.tab.status),
    );

final pesananDetailProvider = StreamProvider.autoDispose
    .family<PesananDetail?, String>(
      (ref, id) => ref.watch(pesananRepositoryProvider).pantauDetail(id),
    );

DateTime _waktu(int ms) => DateTime.fromMillisecondsSinceEpoch(ms);

/// Tab Order (SCR-11, US-701): tab per status + pencarian no. nota, nama,
/// no. HP. ID elemen: `order.cari`, `order.tab_<kunci>`, `order.item_<id>`,
/// `order.siap_<id>`.
class DaftarOrderPage extends ConsumerStatefulWidget {
  const DaftarOrderPage({super.key});

  @override
  ConsumerState<DaftarOrderPage> createState() => _DaftarOrderPageState();
}

class _DaftarOrderPageState extends ConsumerState<DaftarOrderPage> {
  String _kueri = '';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: TabOrder.values.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Order'),
          actions: [
            IconButton(
              key: const ValueKey('order.belum_diambil'),
              tooltip: 'Cucian belum diambil',
              icon: const Icon(Icons.inventory_outlined),
              onPressed: () => context.push('/belum-diambil'),
            ),
            IconButton(
              key: const ValueKey('order.piutang'),
              tooltip: 'Piutang',
              icon: const Icon(Icons.account_balance_wallet_outlined),
              onPressed: () => context.push('/piutang'),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              for (final t in TabOrder.values)
                Tab(key: ValueKey('order.tab_${t.kunci}'), text: t.label),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: TextField(
                key: const ValueKey('order.cari'),
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Cari no. nota, nama, atau no. HP',
                ),
                onChanged: (v) => setState(() => _kueri = v),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  for (final t in TabOrder.values)
                    _DaftarTab(tab: t, kueri: _kueri),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DaftarTab extends ConsumerWidget {
  const _DaftarTab({required this.tab, required this.kueri});
  final TabOrder tab;
  final String kueri;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftar = ref.watch(_daftarProvider((q: kueri, tab: tab)));
    return daftar.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (d) => d.isEmpty
          ? LayarKosong(
              ikon: Icons.receipt_long_outlined,
              judul: kueri.isNotEmpty
                  ? 'Tidak ditemukan'
                  : tab == TabOrder.semua
                  ? 'Belum ada order'
                  : 'Tidak ada order ${tab.label}',
              keterangan: 'Ketuk + Order Baru untuk mencatat cucian.',
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: 88),
              children: [
                for (final o in d)
                  OrderTile(pesanan: o.pesanan, statusBayar: o.statusBayar),
              ],
            ),
    );
  }
}

/// US-702 KP1: tandai Siap Diambil dengan pilihan Batalkan selama 5 detik.
Future<void> tandaiSiapDiambil(
  BuildContext context,
  WidgetRef ref,
  PesananRow o,
) async {
  final repo = ref.read(pesananRepositoryProvider);
  final messenger = ScaffoldMessenger.of(context);
  final ok = await jalankanAksi(context, () => repo.tandaiSiapDiambil(o.id));
  if (!ok) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        key: const ValueKey('order.siap_pesan'),
        content: Text('${o.noNota} Siap Diambil'),
        duration: const Duration(seconds: 5),
        persist: false,
        action: SnackBarAction(
          key: const ValueKey('order.siap_batalkan'),
          label: 'Batalkan',
          onPressed: () => repo.batalkanSiapDiambil(o.id),
        ),
      ),
    );
}

class OrderTile extends ConsumerWidget {
  const OrderTile({super.key, required this.pesanan, this.statusBayar});
  final PesananRow pesanan;

  /// US-701 KP1: Lunas / DP / Belum bayar (tidak tampil untuk order batal).
  final StatusBayar? statusBayar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = pesanan;
    final batal = o.status == StatusPesanan.dibatalkan;
    final penanda = AturanTenggat.penanda(
      status: o.status,
      estimasiNota: _waktu(o.estimasiNotaPada),
      berisikoTerlambat: o.berisikoTerlambat,
      sekarang: ref.watch(clockProvider).now(),
    );
    final t = Theme.of(context);
    return ListTile(
      key: ValueKey('order.item_${o.id}'),
      title: Text(
        '${o.noNota} · ${o.namaPelangganSnapshot}',
        style: batal
            ? const TextStyle(decoration: TextDecoration.lineThrough)
            : null,
      ),
      subtitle: Text.rich(
        TextSpan(
          text:
              '${o.kelasNamaSnapshot} · ${StatusPesanan.label(o.status)} · '
              'estimasi ${formatWaktuRingkas(_waktu(o.estimasiNotaPada))}',
          children: [
            if (statusBayar != null && !batal)
              TextSpan(
                text: ' · ${statusBayar!.label}',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: statusBayar == StatusBayar.lunas
                      ? const Color(0xFF2E7D32)
                      : const Color(0xFF6D4C41),
                ),
              ),
            for (final p in penanda)
              TextSpan(
                text: ' · ${p.label}',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: p == PenandaTenggat.terlambat
                      ? t.colorScheme.error
                      : const Color(0xFFE65100),
                ),
              ),
          ],
        ),
      ),
      trailing: o.status == StatusPesanan.diproses
          ? FilledButton.tonal(
              key: ValueKey('order.siap_${o.id}'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(48, 40),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              onPressed: () => tandaiSiapDiambil(context, ref, o),
              child: const Text('Siap'),
            )
          : Text(formatRupiah(o.totalRp)),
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
    final p = ref.watch(pengaturanProvider).value;
    final penandaAmbil = p == null
        ? null
        : AturanTidakDiambil.penanda(
            siapDiambil: o.status == StatusPesanan.siapDiambil,
            estimasiNota: _waktu(o.estimasiNotaPada),
            sekarang: ref.watch(clockProvider).now(),
            batasBelum: p.batasBelumDiambilHari,
            batasTindakLanjut: p.batasTindakLanjutHari,
          );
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
          PopupMenuButton<String>(
            key: const ValueKey('detail_order.menu'),
            onSelected: (v) => switch (v) {
              'ubah' => context.push('/pesanan/${o.id}/ubah'),
              'nota' => context.push('/pesanan/${o.id}/nota'),
              'ambil' => context.push('/pesanan/${o.id}/ambil'),
              _ => _batalkan(context, ref, o, d.dibayarRp),
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                key: ValueKey('detail_order.nota'),
                value: 'nota',
                child: Text('Nota, cetak ulang & bagikan'),
              ),
              if (bisaUbah && o.status != StatusPesanan.siapDiambil)
                const PopupMenuItem(
                  key: ValueKey('detail_order.ambil_awal'),
                  value: 'ambil',
                  child: Text('Diambil sekarang'),
                ),
              if (bisaUbah) ...const [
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
              if (penandaAmbil != null)
                Chip(
                  key: const ValueKey('detail_order.penanda_ambil'),
                  label: Text(penandaAmbil.label),
                  backgroundColor: const Color(0xFFFFEBEE),
                ),
              for (final p in AturanTenggat.penanda(
                status: o.status,
                estimasiNota: _waktu(o.estimasiNotaPada),
                berisikoTerlambat: o.berisikoTerlambat,
                sekarang: ref.watch(clockProvider).now(),
              ))
                Chip(
                  key: ValueKey('detail_order.penanda_${p.name}'),
                  label: Text(p.label),
                  backgroundColor: p == PenandaTenggat.terlambat
                      ? const Color(0xFFFFEBEE)
                      : const Color(0xFFFFF8E1),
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
          if (o.status == StatusPesanan.siapDiambil)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FilledButton.icon(
                key: const ValueKey('detail_order.ambil'),
                icon: const Icon(Icons.shopping_bag_outlined),
                label: Text(
                  d.sisaRp > 0
                      ? 'Ambil & lunasi ${formatRupiah(d.sisaRp)}'
                      : 'Ambil',
                ),
                onPressed: () => context.push('/pesanan/${o.id}/ambil'),
              ),
            ),
          if (o.status == StatusPesanan.selesai && o.diambilPada != null)
            Text(
              'Diambil ${formatTanggalWaktu(_waktu(o.diambilPada!))}'
              '${o.namaPengambil == null ? '' : ' oleh ${o.namaPengambil}'}',
              key: const ValueKey('detail_order.diambil'),
            ),
          if (o.status == StatusPesanan.diproses)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: FilledButton.icon(
                key: const ValueKey('detail_order.siap'),
                icon: const Icon(Icons.inventory_2_outlined),
                label: const Text('Tandai Siap Diambil'),
                onPressed: () => tandaiSiapDiambil(context, ref, o),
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
          BagianPembayaran(detail: d),
          if (o.status == StatusPesanan.siapDiambil)
            BagianTindakLanjut(pesanan: o),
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
              subtitle: _keterangan(r) == null ? null : Text(_keterangan(r)!),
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
    'status' => 'Status berubah',
    'kunci_mesin' => 'Kunci mesin',
    'antrian_manual' => 'Antrian diatur',
    'bayar' => 'Pembayaran',
    'bayar_batal' => 'Pembayaran dibatalkan',
    'pengembalian' => 'Pengembalian dana',
    'diambil' => 'Diambil',
    'tindak_lanjut' => 'Tindak lanjut',
    'cetak' => 'Nota',
    _ => j,
  };

  /// US-703: isi baris riwayat (alasan, perubahan total, perubahan status,
  /// mesin & berat siklus).
  static String? _keterangan(RiwayatPesananRow r) {
    final baris = <String>[
      if (r.jenis == 'status' && r.sebelum != null && r.sesudah != null)
        '${StatusPesanan.label(r.sebelum!)} → ${StatusPesanan.label(r.sesudah!)}'
      else if (r.sesudah != null && !r.sesudah!.startsWith('{'))
        r.sesudah!,
      ?_ringkasBayar(r),
      if (r.alasan != null) 'Alasan: ${r.alasan}',
      ?_ringkasTotal(r),
    ];
    return baris.isEmpty ? null : baris.join('\n');
  }

  static String? _ringkasBayar(RiwayatPesananRow r) {
    if ((r.jenis != 'bayar' && r.jenis != 'pengembalian') ||
        r.sesudah == null) {
      return null;
    }
    final v = jsonDecode(r.sesudah!);
    if (v is! Map) return null;
    return '${JenisBayar.label('${v['jenis']}')} '
        '${MetodeBayar.dariKode('${v['metode']}').label} '
        '${formatRupiah(v['nominal'] as int? ?? 0)}';
  }

  static String? _ringkasTotal(RiwayatPesananRow r) {
    int? total(String? json) {
      if (json == null || !json.startsWith('{')) return null;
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
    int dibayarRp,
  ) async {
    if (dibayarRp > 0) {
      // P-23: catat uang yang dikembalikan (boleh Rp 0).
      final k = await dialogBatalDibayar(
        context,
        noNota: o.noNota,
        dibayarRp: dibayarRp,
      );
      if (k == null || !context.mounted) return;
      await jalankanAksi(
        context,
        () => ref
            .read(pesananRepositoryProvider)
            .batalkan(
              o.id,
              k.alasan,
              pengembalianRp: k.nominalRp,
              metodeKembali: k.metode,
            ),
        pesanBerhasil: 'Order ${o.noNota} dibatalkan',
      );
      return;
    }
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
