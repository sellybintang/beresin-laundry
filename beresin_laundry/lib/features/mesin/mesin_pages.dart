import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/antrian_repository.dart';
import '../master/master_pages.dart' show warnaDariHex;
import '../umum/widget_umum.dart';

DateTime? _waktu(int? ms) =>
    ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);

/// Tab Mesin — versi dasar papan mesin (SCR-12/13, P-18): kartu per mesin
/// dengan siklus berjalan, antrian, tombol **Mulai**/**Selesai**, dan status
/// mesin. Timer hitung mundur, notifikasi, dan atur antrian manual menyusul
/// di Sprint 4.
///
/// ID elemen: `mesin_papan.kartu_<id>`, `mesin_papan.mulai_<id>`,
/// `mesin_papan.selesai_<id>`, `mesin_papan.menu_<id>`,
/// `mesin_papan.status_<status>`, `mesin_papan.kapasitas`.
class PapanMesinPage extends ConsumerWidget {
  const PapanMesinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final papan = ref.watch(papanMesinProvider);
    final warna = {
      for (final k
          in ref.watch(kelasProvider).value ?? const <KelasKecepatanRow>[])
        k.id: k.warna,
    };
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mesin & antrian'),
        actions: [
          IconButton(
            key: const ValueKey('mesin_papan.kapasitas'),
            tooltip: 'Kapasitas 7 hari',
            icon: const Icon(Icons.calendar_view_week_outlined),
            onPressed: () => context.push('/kapasitas'),
          ),
        ],
      ),
      body: papan.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (p) {
          if (p.kartu.isEmpty) {
            return LayarKosong(
              ikon: Icons.local_laundry_service_outlined,
              judul: 'Belum ada mesin',
              keterangan: 'Tambahkan mesin cuci di Lainnya › Master › Mesin.',
              aksi: OutlinedButton(
                onPressed: () => context.go('/lainnya/master/mesin'),
                child: const Text('Buka master mesin'),
              ),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
            children: [
              if (p.berisiko > 0)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: KotakPeringatan(
                    '${p.berisiko} order Berisiko Terlambat: estimasi terkini '
                    'melewati estimasi di nota.',
                    key: const ValueKey('mesin_papan.berisiko'),
                  ),
                ),
              for (final k in p.kartu) _KartuMesinView(kartu: k, warna: warna),
              if (p.belumTerjadwal.isNotEmpty) ...[
                const JudulBagian('Belum mendapat jadwal'),
                const KotakPeringatan(
                  'Tidak ada mesin aktif yang bisa memuat, atau antrian '
                  'melewati batas horizon. Aktifkan mesin atau ubah '
                  'pengaturan antrian.',
                ),
                for (final o in p.belumTerjadwal)
                  ListTile(
                    key: ValueKey('mesin_papan.belum_${o.id}'),
                    title: Text('${o.noNota} · ${o.namaPelangganSnapshot}'),
                    subtitle: Text(
                      '${o.kelasNamaSnapshot} · ${formatBerat(o.beratMesinG)}',
                    ),
                    onTap: () => context.push('/pesanan/${o.id}'),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _KartuMesinView extends ConsumerWidget {
  const _KartuMesinView({required this.kartu, required this.warna});

  final KartuMesin kartu;
  final Map<String, String?> warna;

  static const _tampilAntrian = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Theme.of(context);
    final m = kartu.mesin;
    final repo = ref.read(antrianRepositoryProvider);
    final berjalan = kartu.berjalan;
    final berikut = kartu.rencana.isEmpty ? null : kartu.rencana.first;
    final sekarang = ref.watch(clockProvider).now();

    final String keadaan;
    final Color warnaKeadaan;
    if (!kartu.aktif) {
      keadaan = StatusMesin.label(m.status);
      warnaKeadaan = t.colorScheme.error;
    } else if (berjalan != null) {
      final akhir = kartu.selesaiBerjalan!;
      keadaan = akhir.isAfter(sekarang)
          ? 'Berjalan · selesai ± ${formatJam(akhir)}'
          : 'Sudah selesai ${formatJam(akhir)} · keluarkan cucian';
      warnaKeadaan = akhir.isAfter(sekarang)
          ? t.colorScheme.primary
          : const Color(0xFFE65100);
    } else {
      keadaan = 'Kosong';
      warnaKeadaan = t.colorScheme.outline;
    }

    return Card(
      key: ValueKey('mesin_papan.kartu_${m.id}'),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.nama, style: t.textTheme.titleMedium),
                      Text(
                        '${formatBerat(m.kapasitasG)} · '
                        '${m.durasiSiklusMenit} menit',
                        style: t.textTheme.bodySmall,
                      ),
                      Text(
                        keadaan,
                        key: ValueKey('mesin_papan.keadaan_${m.id}'),
                        style: TextStyle(
                          color: warnaKeadaan,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  key: ValueKey('mesin_papan.menu_${m.id}'),
                  tooltip: 'Status mesin',
                  onSelected: (s) => _ubahStatus(context, repo, s),
                  itemBuilder: (_) => [
                    for (final s in [
                      StatusMesin.aktif,
                      StatusMesin.rusak,
                      StatusMesin.perawatan,
                    ])
                      CheckedPopupMenuItem(
                        key: ValueKey('mesin_papan.status_$s'),
                        value: s,
                        checked: m.status == s,
                        child: Text(StatusMesin.label(s)),
                      ),
                  ],
                ),
              ],
            ),
            if (berjalan != null) ...[
              const SizedBox(height: 4),
              _BarisSiklus(
                tampil: berjalan,
                warna: warnaDariHex(warna[berjalan.pesanan.kelasId]),
                keterangan: 'mulai ${formatJam(berjalan.mulai!)}',
              ),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  key: ValueKey('mesin_papan.selesai_${m.id}'),
                  style: gayaTombolRingkas,
                  icon: const Icon(Icons.check),
                  label: const Text('Selesai'),
                  onPressed: () => jalankanAksi(
                    context,
                    () => repo.selesaiSiklus(berjalan.siklus.id),
                    pesanBerhasil: '${m.nama} selesai',
                  ),
                ),
              ),
            ],
            if (kartu.rencana.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Antrian', style: t.textTheme.labelLarge),
              for (final s in kartu.rencana.take(_tampilAntrian))
                _BarisSiklus(
                  tampil: s,
                  warna: warnaDariHex(warna[s.pesanan.kelasId]),
                  keterangan: s.mulai == null
                      ? ''
                      : formatWaktuRingkas(s.mulai!),
                ),
              if (kartu.rencana.length > _tampilAntrian)
                Text(
                  '+${kartu.rencana.length - _tampilAntrian} siklus lagi',
                  style: t.textTheme.bodySmall,
                ),
            ] else if (kartu.aktif && berjalan == null)
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text('Tidak ada antrian'),
              ),
            if (kartu.aktif && berjalan == null && berikut != null)
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton.icon(
                  key: ValueKey('mesin_papan.mulai_${m.id}'),
                  style: gayaTombolRingkas,
                  icon: const Icon(Icons.play_arrow),
                  label: Text('Mulai ${berikut.pesanan.noNota}'),
                  onPressed: () => jalankanAksi(
                    context,
                    () => repo.mulaiSiklus(berikut.siklus.id),
                    pesanBerhasil: '${m.nama} mulai',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _ubahStatus(
    BuildContext context,
    AntrianRepository repo,
    String status,
  ) async {
    final m = kartu.mesin;
    if (status == m.status) return;
    if (status != StatusMesin.aktif && kartu.berjalan != null) {
      final ya = await showDialog<bool>(
        context: context,
        builder: (d) => AlertDialog(
          title: Text('${m.nama} ${StatusMesin.label(status)}?'),
          content: const Text(
            'Siklus yang sedang berjalan akan dibatalkan dan cucian kembali '
            'ke antrian paling depan.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, false),
              child: const Text('Kembali'),
            ),
            FilledButton(
              key: const ValueKey('mesin_papan.status_konfirmasi'),
              style: gayaTombolRingkas,
              onPressed: () => Navigator.pop(d, true),
              child: const Text('Ya, ubah'),
            ),
          ],
        ),
      );
      if (ya != true) return;
    }
    if (!context.mounted) return;
    await jalankanAksi(
      context,
      () => repo.ubahStatusMesin(m.id, status),
      pesanBerhasil: '${m.nama}: ${StatusMesin.label(status)}',
    );
  }
}

class _BarisSiklus extends StatelessWidget {
  const _BarisSiklus({
    required this.tampil,
    required this.warna,
    required this.keterangan,
  });

  final SiklusTampil tampil;
  final Color? warna;
  final String keterangan;

  @override
  Widget build(BuildContext context) {
    final o = tampil.pesanan;
    return ListTile(
      key: ValueKey('mesin_papan.siklus_${tampil.siklus.id}'),
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: CircleAvatar(
        radius: 14,
        backgroundColor: warna ?? Theme.of(context).colorScheme.secondary,
        foregroundColor: Colors.white,
        child: Text(
          o.kelasNamaSnapshot.isEmpty ? '?' : o.kelasNamaSnapshot[0],
          style: const TextStyle(fontSize: 12),
        ),
      ),
      title: Text('${o.noNota} · ${o.namaPelangganSnapshot}'),
      subtitle: Text(
        '${formatBerat(tampil.siklus.beratG)} · ${o.kelasNamaSnapshot}'
        '${o.berisikoTerlambat ? ' · Berisiko Terlambat' : ''}',
      ),
      trailing: Text(keterangan),
      onTap: () => context.push('/pesanan/${o.id}'),
    );
  }
}

// --------------------------------------------------------------- kapasitas

/// US-613: kapasitas mulai hari ini, [jumlahHari] hari.
final kapasitasProvider = StreamProvider.autoDispose
    .family<List<KapasitasHari>, int>((ref, jumlahHari) {
      final sekarang = ref.watch(clockProvider).now();
      return ref
          .watch(antrianRepositoryProvider)
          .pantauKapasitas(sekarang, jumlahHari);
    });

/// US-613 KP1: kartu "Kapasitas hari ini: X dari Y siklus" (Beranda).
class KartuKapasitasHariIni extends ConsumerWidget {
  const KartuKapasitasHariIni({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = ref.watch(kapasitasProvider(1)).value;
    final hari = k == null || k.isEmpty ? null : k.first;
    final judul = hari == null
        ? 'Kapasitas hari ini'
        : hari.libur
        ? 'Hari ini libur / tidak ada mesin aktif'
        : 'Kapasitas hari ini: ${hari.terpakai} dari ${hari.kuota} siklus';
    return Card(
      child: ListTile(
        key: const ValueKey('beranda.kapasitas'),
        leading: const Icon(Icons.local_laundry_service_outlined),
        title: Text(judul),
        subtitle: hari == null || hari.libur
            ? const Text('Lihat kapasitas 7 hari')
            : Padding(
                padding: const EdgeInsets.only(top: 6),
                child: LinearProgressIndicator(
                  value: hari.kuota == 0
                      ? 0
                      : (hari.terpakai / hari.kuota).clamp(0, 1).toDouble(),
                ),
              ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/kapasitas'),
      ),
    );
  }
}

/// SCR-14 / US-613 KP2: kapasitas 7 hari ke depan (bar per hari).
class KapasitasPage extends ConsumerWidget {
  const KapasitasPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(kapasitasProvider(7));
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Kapasitas 7 hari')),
      body: data.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (hari) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'Siklus terpakai (rencana, berjalan, selesai) dibanding kuota '
              'mesin aktif sesuai jam operasional dan aturan jam tutup.',
              style: t.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            for (final (i, k) in hari.indexed)
              Padding(
                key: ValueKey('kapasitas.hari_$i'),
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            i == 0 ? 'Hari ini' : formatTanggal(k.tanggal),
                            style: t.textTheme.titleSmall,
                          ),
                        ),
                        Text(
                          k.libur
                              ? 'Libur'
                              : '${k.terpakai} / ${k.kuota} siklus',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    LinearProgressIndicator(
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(5),
                      value: k.kuota == 0
                          ? 0
                          : (k.terpakai / k.kuota).clamp(0, 1).toDouble(),
                      color: k.kuota > 0 && k.terpakai >= k.kuota
                          ? t.colorScheme.error
                          : null,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Daftar siklus satu order (detail order).
final siklusOrderProvider = StreamProvider.autoDispose
    .family<List<SiklusRow>, String>(
      (ref, id) => ref.watch(antrianRepositoryProvider).pantauSiklusOrder(id),
    );

/// Bagian "Siklus cuci" di detail order.
class DaftarSiklusOrder extends ConsumerWidget {
  const DaftarSiklusOrder({super.key, required this.pesananId});
  final String pesananId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final siklus = ref.watch(siklusOrderProvider(pesananId)).value ?? const [];
    final mesin = {
      for (final m in ref.watch(mesinSemuaProvider).value ?? const <MesinRow>[])
        m.id: m.nama,
    };
    if (siklus.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const JudulBagian('Siklus cuci'),
        for (final s in siklus)
          ListTile(
            key: ValueKey('detail_order.siklus_${s.id}'),
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: Icon(switch (s.status) {
              'berjalan' => Icons.autorenew,
              'selesai' => Icons.check_circle_outline,
              _ => Icons.schedule,
            }),
            title: Text(
              '${mesin[s.mesinId] ?? '?'} · ${formatBerat(s.beratG)}',
            ),
            subtitle: Text(switch (s.status) {
              'berjalan' =>
                'Berjalan sejak ${formatJam(_waktu(s.mulaiAktualPada)!)}',
              'selesai' =>
                'Selesai ${formatWaktuRingkas(_waktu(s.selesaiAktualPada)!)}',
              _ =>
                'Rencana ${formatWaktuRingkas(_waktu(s.mulaiRencanaPada)!)}'
                    '–${formatJam(_waktu(s.selesaiRencanaPada)!)}',
            }),
          ),
      ],
    );
  }
}

/// SPEC 5.1: antrian dihitung ulang saat aplikasi dibuka / kembali ke depan
/// dan setiap 5 menit selama aplikasi terbuka (siklus yang terlambat dimulai
/// atau diselesaikan).
class PenjagaAntrian extends ConsumerStatefulWidget {
  const PenjagaAntrian({super.key, required this.child});
  final Widget child;

  static const selang = Duration(minutes: 5);

  @override
  ConsumerState<PenjagaAntrian> createState() => _PenjagaAntrianState();
}

class _PenjagaAntrianState extends ConsumerState<PenjagaAntrian>
    with WidgetsBindingObserver {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _hitung();
    _timer = Timer.periodic(PenjagaAntrian.selang, (_) => _hitung());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _hitung();
  }

  Future<void> _hitung() async {
    try {
      await ref.read(antrianRepositoryProvider).jadwalUlang();
    } on Object catch (e) {
      debugPrint('Hitung ulang antrian gagal: $e');
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
