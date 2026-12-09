import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../core/format.dart';
import '../../domain/laporan/laporan.dart';
import '../ambil/ambil_pages.dart' show belumDiambilProvider;
import '../backup/backup_pages.dart' show pengingatBackupProvider;
import '../lisensi/lisensi_pages.dart' show PenjagaCatatanVersi;
import '../mesin/mesin_pages.dart';
import '../pengaturan/pengaturan_pages.dart';
import '../umum/widget_umum.dart';

/// Kerangka navigasi bawah 5 tab (PRD 3.1).
///
/// ID elemen: `nav.beranda`, `nav.mesin`, `nav.order`, `nav.laporan`,
/// `nav.lainnya`, `order_baru.fab`.
class ShellPage extends StatelessWidget {
  const ShellPage({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _tabLaporan = 3;
  static const _tabLainnya = 4;

  @override
  Widget build(BuildContext context) {
    // UF-04: tombol + Order Baru melayang di semua tab kecuali Laporan &
    // Pengaturan (Lainnya).
    final tampilFab =
        shell.currentIndex != _tabLaporan && shell.currentIndex != _tabLainnya;
    return PenjagaAntrian(
      child: PenjagaCatatanVersi(
        child: Scaffold(
          body: shell,
          floatingActionButton: tampilFab
              ? FloatingActionButton.extended(
                  key: const ValueKey('order_baru.fab'),
                  onPressed: () => context.push(Rute.orderBaru),
                  icon: const Icon(Icons.add),
                  label: const Text('Order Baru'),
                )
              : null,
          bottomNavigationBar: NavigationBar(
            selectedIndex: shell.currentIndex,
            onDestinationSelected: (i) =>
                shell.goBranch(i, initialLocation: i == shell.currentIndex),
            destinations: const [
              NavigationDestination(
                key: ValueKey('nav.beranda'),
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              NavigationDestination(
                key: ValueKey('nav.mesin'),
                icon: Icon(Icons.local_laundry_service_outlined),
                selectedIcon: Icon(Icons.local_laundry_service),
                label: 'Mesin',
              ),
              NavigationDestination(
                key: ValueKey('nav.order'),
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: 'Order',
              ),
              NavigationDestination(
                key: ValueKey('nav.laporan'),
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: 'Laporan',
              ),
              NavigationDestination(
                key: ValueKey('nav.lainnya'),
                icon: Icon(Icons.menu),
                label: 'Lainnya',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// SCR-04 Beranda + dashboard hari ini (US-1001). Kartu bisa diketuk untuk
/// membuka daftar terkait (KP2). ID: `beranda.kartu_<nama>`.
class BerandaPage extends ConsumerWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(pengaturanProvider).value;
    final sekarang = ref.watch(clockProvider).now();
    final jam = ref.watch(jamOperasionalProvider).value;
    final berisiko = ref.watch(papanMesinProvider).value?.berisiko ?? 0;
    final jumlahOrder = ref.watch(jumlahOrderHariIniProvider).value ?? 0;
    final belumDiambil = ref.watch(belumDiambilProvider).value?.length ?? 0;
    final r = ref.watch(ringkasanHariIniProvider).value;
    final siap = ref.watch(siapDiambilProvider).value ?? 0;
    final ingatBackup = ref.watch(pengingatBackupProvider).value ?? false;
    final t = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(p?.namaLaundry ?? 'BeresIn Laundry')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(formatTanggal(sekarang), style: t.textTheme.titleMedium),
          Text(
            ringkasJamHariIni(jam, sekarang),
            key: const ValueKey('beranda.jam_hari_ini'),
          ),
          const SizedBox(height: 16),
          if (ingatBackup)
            Card(
              color: t.colorScheme.errorContainer,
              child: ListTile(
                key: const ValueKey('beranda.pengingat_backup'),
                leading: const Icon(Icons.cloud_off_outlined),
                title: const Text('Backup belum dibagikan > 7 hari'),
                subtitle: const Text(
                  'Simpan backup ke Google Drive / WhatsApp',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/backup'),
              ),
            ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 2.1,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            children: [
              KartuAngka(
                kunci: 'order',
                label: 'Order masuk',
                nilai: '$jumlahOrder',
                onTap: () => context.go('/order'),
              ),
              KartuAngka(
                kunci: 'berat',
                label: 'Total berat',
                nilai: formatBerat(r?.beratG ?? 0),
                onTap: () => context.go('/order'),
              ),
              KartuAngka(
                kunci: 'omzet',
                label: 'Omzet',
                nilai: formatRupiah(r?.omzetRp ?? 0),
                onTap: () => context.go('/laporan'),
              ),
              KartuAngka(
                kunci: 'uang_masuk',
                label: 'Uang Masuk',
                nilai: formatRupiah(r?.uangMasukRp ?? 0),
                onTap: () => context.go('/laporan'),
              ),
              KartuAngka(
                kunci: 'pengeluaran',
                label: 'Pengeluaran',
                nilai: formatRupiah(r?.pengeluaranRp ?? 0),
                onTap: () => context.push('/pengeluaran'),
              ),
              KartuAngka(
                kunci: 'siap_diambil',
                label: 'Siap diambil',
                nilai: '$siap',
                onTap: () => context.go('/order'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const KartuKapasitasHariIni(),
          if (berisiko > 0)
            Card(
              child: ListTile(
                key: const ValueKey('beranda.berisiko'),
                leading: const Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xFFE65100),
                ),
                title: Text('$berisiko order Berisiko Terlambat'),
                subtitle: const Text('Lihat di tab Mesin'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.go('/mesin'),
              ),
            ),
          if (belumDiambil > 0)
            Card(
              child: ListTile(
                key: const ValueKey('beranda.belum_diambil'),
                leading: const Icon(
                  Icons.inventory_outlined,
                  color: Color(0xFFC62828),
                ),
                title: Text('$belumDiambil cucian belum diambil'),
                subtitle: const Text('Lewat batas hari, perlu dihubungi'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/belum-diambil'),
              ),
            ),
          Card(
            child: ListTile(
              key: const ValueKey('beranda.order_hari_ini'),
              leading: const Icon(Icons.receipt_long_outlined),
              title: Text('$jumlahOrder order hari ini'),
              subtitle: const Text('Lihat semua di tab Order'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go('/order'),
            ),
          ),
          if (jumlahOrder == 0) ...[
            const SizedBox(height: 32),
            LayarKosong(
              ikon: Icons.receipt_long_outlined,
              judul: 'Belum ada order hari ini',
              keterangan:
                  'Ringkasan omzet, uang masuk, dan cucian siap diambil akan '
                  'tampil di sini.',
              aksi: FilledButton.icon(
                key: const ValueKey('beranda.order_baru'),
                onPressed: () => context.push(Rute.orderBaru),
                icon: const Icon(Icons.add),
                label: const Text('Order Baru'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

final jumlahOrderHariIniProvider = StreamProvider.autoDispose<int>((ref) {
  final sekarang = ref.watch(clockProvider).now();
  return ref.watch(pesananRepositoryProvider).pantauJumlahHariIni(sekarang);
});

/// Tab yang fiturnya belum dibangun (sesuai jadwal sprint).
class SegeraHadirPage extends StatelessWidget {
  const SegeraHadirPage({
    super.key,
    required this.judul,
    required this.ikon,
    required this.keterangan,
  });

  final String judul;
  final IconData ikon;
  final String keterangan;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(judul)),
    body: LayarKosong(
      ikon: ikon,
      judul: 'Segera hadir',
      keterangan: keterangan,
    ),
  );
}

/// Menu Lainnya (PRD 3.1).
class LainnyaPage extends StatelessWidget {
  const LainnyaPage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget menu(
      String kunci,
      IconData ikon,
      String judul, {
      String? rute,
      String? info,
    }) => ListTile(
      key: ValueKey('lainnya.$kunci'),
      leading: Icon(ikon),
      title: Text(judul),
      subtitle: info == null
          ? null
          : Text(rute == null ? 'Hadir di $info' : info),
      enabled: rute != null,
      trailing: rute == null ? null : const Icon(Icons.chevron_right),
      onTap: rute == null
          ? null
          : () => rute.startsWith('/lainnya')
                ? context.go(rute)
                : context.push(rute),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Lainnya')),
      body: ListView(
        children: [
          menu(
            'pengaturan',
            Icons.settings_outlined,
            'Pengaturan',
            rute: '/lainnya/pengaturan',
          ),
          menu(
            'pelanggan',
            Icons.people_outline,
            'Pelanggan',
            rute: '/lainnya/pelanggan',
          ),
          menu(
            'master',
            Icons.tune,
            'Master data',
            info: 'Layanan & harga, kelas, mesin, satuan, kategori',
            rute: '/lainnya/master',
          ),
          menu(
            'pengeluaran',
            Icons.payments_outlined,
            'Pengeluaran',
            info: 'Belanja deterjen, listrik, gaji, dll.',
            rute: '/pengeluaran',
          ),
          menu(
            'printer',
            Icons.print_outlined,
            'Printer',
            info: 'Printer thermal Bluetooth 58/80 mm',
            rute: '/printer',
          ),
          menu(
            'piutang',
            Icons.account_balance_wallet_outlined,
            'Piutang',
            info: 'Order yang belum lunas',
            rute: '/piutang',
          ),
          menu(
            'belum_diambil',
            Icons.inventory_outlined,
            'Cucian belum diambil',
            info: 'Penanda H+7 / H+30 & tindak lanjut',
            rute: '/belum-diambil',
          ),
          menu(
            'backup',
            Icons.backup_outlined,
            'Backup & pulihkan',
            info: 'Backup harian, bagikan, pulihkan data',
            rute: '/backup',
          ),
          menu(
            'lisensi',
            Icons.verified_outlined,
            'Info lisensi',
            info: 'No. Lisensi, ID Perangkat, versi',
            rute: '/info-lisensi',
          ),
        ],
      ),
    );
  }
}

/// Ringkasan keuangan hari ini untuk dashboard (US-1001 KP1).
final ringkasanHariIniProvider = StreamProvider.autoDispose<RingkasanLaporan>((
  ref,
) {
  final sekarang = ref.watch(clockProvider).now();
  return ref
      .watch(laporanRepositoryProvider)
      .pantauRingkasan(Periode.hariIni(sekarang));
});

final siapDiambilProvider = StreamProvider.autoDispose<int>(
  (ref) => ref.watch(laporanRepositoryProvider).pantauSiapDiambil(),
);

/// Kartu angka dashboard; ID `beranda.kartu_<kunci>` & nilai
/// `beranda.nilai_<kunci>`.
class KartuAngka extends StatelessWidget {
  const KartuAngka({
    super.key,
    required this.kunci,
    required this.label,
    required this.nilai,
    this.onTap,
  });

  final String kunci;
  final String label;
  final String nilai;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        key: ValueKey('beranda.kartu_$kunci'),
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: t.textTheme.labelMedium),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  nilai,
                  key: ValueKey('beranda.nilai_$kunci'),
                  style: t.textTheme.titleLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
