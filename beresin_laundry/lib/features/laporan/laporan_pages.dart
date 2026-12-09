import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/repository/pembayaran_repository.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/laporan/laporan.dart';
import '../ambil/ambil_pages.dart' show piutangProvider;
import '../pengeluaran/pengeluaran_pages.dart';

final ringkasanLaporanProvider = StreamProvider.autoDispose
    .family<RingkasanLaporan, Periode>(
      (ref, p) => ref.watch(laporanRepositoryProvider).pantauRingkasan(p),
    );

/// Tab Laporan (US-1002..1004): Omzet & Uang Masuk (RB-15), pengeluaran
/// per kategori, laba, piutang.
class LaporanPage extends ConsumerStatefulWidget {
  const LaporanPage({super.key});

  @override
  ConsumerState<LaporanPage> createState() => _LaporanPageState();
}

class _LaporanPageState extends ConsumerState<LaporanPage> {
  var _jenis = JenisPeriode.hariIni;
  Periode? _bebas;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final sekarang = ref.watch(clockProvider).now();
    final periode = periodeDari(_jenis, sekarang, _bebas);
    final r = ref.watch(ringkasanLaporanProvider(periode)).value;
    final piutang = ref.watch(piutangProvider).value ?? const <Piutang>[];

    Widget angka(String kunci, String label, int rp, {String? ket}) => ListTile(
      title: Text(label),
      subtitle: ket == null ? null : Text(ket),
      trailing: Text(
        formatRupiah(rp),
        key: ValueKey('laporan.$kunci'),
        style: t.textTheme.titleMedium?.copyWith(
          color: rp < 0 ? t.colorScheme.error : null,
        ),
      ),
    );

    Widget judul(String s) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Text(s, style: t.textTheme.titleSmall),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Laporan')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: PilihPeriode(
              kunci: 'laporan',
              jenis: _jenis,
              periode: periode,
              onBerubah: (j, b) => setState(() {
                _jenis = j;
                _bebas = b ?? _bebas;
              }),
            ),
          ),
          if (r == null)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            judul('Pemasukan'),
            Card(
              child: Column(
                children: [
                  angka(
                    'omzet',
                    'Omzet',
                    r.omzetRp,
                    ket: '${r.jumlahOrder} order · ${formatBerat(r.beratG)}',
                  ),
                  angka(
                    'uang_masuk',
                    'Uang Masuk',
                    r.uangMasukRp,
                    ket: 'Pembayaran yang diterima',
                  ),
                  for (final e in r.uangMasukPerMetode.entries)
                    ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.only(
                        left: 32,
                        right: 16,
                      ),
                      title: Text(MetodeBayar.dariKode(e.key).label),
                      trailing: Text(
                        formatRupiah(e.value),
                        key: ValueKey('laporan.metode_${e.key}'),
                      ),
                    ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Omzet = nilai order yang dibuat pada periode ini. Uang Masuk '
                '= uang yang benar-benar diterima pada periode ini.',
              ),
            ),
            judul('Pengeluaran'),
            Card(
              child: Column(
                children: [
                  angka('pengeluaran', 'Total pengeluaran', r.pengeluaranRp),
                  for (final e in r.pengeluaranPerKategori.entries)
                    ListTile(
                      dense: true,
                      contentPadding: const EdgeInsets.only(
                        left: 32,
                        right: 16,
                      ),
                      title: Text(e.key),
                      trailing: Text(formatRupiah(e.value)),
                    ),
                  ListTile(
                    key: const ValueKey('laporan.buka_pengeluaran'),
                    leading: const Icon(Icons.edit_note),
                    title: const Text('Catat / lihat pengeluaran'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/pengeluaran'),
                  ),
                ],
              ),
            ),
            judul('Laba rugi'),
            Card(
              child: angka(
                'laba',
                'Laba',
                r.labaRp,
                ket: 'Uang Masuk − Pengeluaran',
              ),
            ),
          ],
          judul('Piutang (semua periode)'),
          _BagianPiutang(piutang),
        ],
      ),
    );
  }
}

/// US-1004: total piutang, per pelanggan & per order, umur.
class _BagianPiutang extends StatelessWidget {
  const _BagianPiutang(this.daftar);
  final List<Piutang> daftar;

  @override
  Widget build(BuildContext context) {
    final total = daftar.fold<int>(0, (a, p) => a + p.sisaRp);
    final perPelanggan = <String, ({int sisa, int order, int umur})>{};
    for (final p in daftar) {
      final o = p.pesanan;
      final nama = o.noHpSnapshot == null
          ? o.namaPelangganSnapshot
          : '${o.namaPelangganSnapshot} (${o.noHpSnapshot})';
      final a = perPelanggan[nama];
      perPelanggan[nama] = (
        sisa: (a?.sisa ?? 0) + p.sisaRp,
        order: (a?.order ?? 0) + 1,
        umur: a == null || p.umurHari > a.umur ? p.umurHari : a.umur,
      );
    }
    final urut = perPelanggan.entries.toList()
      ..sort((a, b) => b.value.sisa.compareTo(a.value.sisa));
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('Total piutang'),
            subtitle: Text('${daftar.length} order belum lunas'),
            trailing: Text(
              formatRupiah(total),
              key: const ValueKey('laporan.piutang_total'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final e in urut.take(10))
            ListTile(
              dense: true,
              contentPadding: const EdgeInsets.only(left: 32, right: 16),
              title: Text(e.key),
              subtitle: Text(
                '${e.value.order} order · tertua ${e.value.umur} hari',
              ),
              trailing: Text(formatRupiah(e.value.sisa)),
            ),
          ListTile(
            key: const ValueKey('laporan.buka_piutang'),
            leading: const Icon(Icons.list_alt),
            title: const Text('Rincian per order'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/piutang'),
          ),
        ],
      ),
    );
  }
}
