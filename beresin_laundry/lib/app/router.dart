import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/db/app_database.dart';
import '../domain/harga/harga_order.dart';
import '../features/ambil/ambil_pages.dart';
import '../features/master/master_pages.dart';
import '../features/mesin/mesin_pages.dart';
import '../features/nota/nota_pages.dart';
import '../features/order/order_editor_page.dart';
import '../features/order/order_pages.dart';
import '../features/pelanggan/pelanggan_pages.dart';
import '../features/pengaturan/notifikasi_page.dart';
import '../features/pengaturan/pengaturan_pages.dart';
import '../features/pin/buat_pin_page.dart';
import '../features/pin/masuk_pin_page.dart';
import '../features/printer/printer_page.dart';
import '../features/setup/wizard_page.dart';
import '../features/shell/shell_page.dart';
import 'kunci_aplikasi.dart';
import 'providers.dart';

class Rute {
  const Rute._();
  static const muat = '/muat';
  static const buatPin = '/pin/buat';
  static const masukPin = '/pin';
  static const setup = '/setup';
  static const beranda = '/beranda';
  static const orderBaru = '/order-baru';

  static const gerbang = {muat, buatPin, masukPin, setup};
}

/// Gerbang aplikasi (USERFLOW peta navigasi, F01):
/// data belum termuat → buat PIN → masuk PIN → wizard → aplikasi.
///
/// Aktivasi lisensi (SCR-01) akan ditambahkan di depan gerbang ini di
/// Sprint 6.
String? tujuanGerbang(PengaturanRow? p, {required bool terkunci}) {
  if (p == null) return Rute.muat;
  if (p.pinHash == null) return Rute.buatPin;
  if (terkunci) return Rute.masukPin;
  if (!p.setupSelesai) return Rute.setup;
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final segarkan = ValueNotifier<int>(0);
  ref.listen(pengaturanProvider, (_, _) => segarkan.value++);
  ref.listen(kunciAplikasiProvider, (_, _) => segarkan.value++);

  final router = GoRouter(
    initialLocation: Rute.beranda,
    refreshListenable: segarkan,
    redirect: (context, state) {
      final lokasi = state.matchedLocation;
      final tujuan = tujuanGerbang(
        ref.read(pengaturanProvider).value,
        terkunci: ref.read(kunciAplikasiProvider),
      );
      if (tujuan != null) return lokasi == tujuan ? null : tujuan;
      if (Rute.gerbang.contains(lokasi)) return Rute.beranda;
      return null;
    },
    routes: [
      GoRoute(
        path: Rute.muat,
        builder: (_, _) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(path: Rute.buatPin, builder: (_, _) => const BuatPinPage()),
      GoRoute(path: Rute.masukPin, builder: (_, _) => const MasukPinPage()),
      GoRoute(path: Rute.setup, builder: (_, _) => const WizardPage()),
      // Layar penuh di atas tab (bisa dibuka dari mana saja).
      GoRoute(path: Rute.orderBaru, builder: (_, _) => const OrderEditorPage()),
      GoRoute(path: '/kapasitas', builder: (_, _) => const KapasitasPage()),
      GoRoute(
        path: '/pesanan/:id',
        builder: (_, s) => DetailOrderPage(id: s.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'ubah',
            builder: (_, s) =>
                OrderEditorPage(pesananId: s.pathParameters['id']),
          ),
          GoRoute(
            path: 'ambil',
            builder: (_, s) => AmbilPage(id: s.pathParameters['id']!),
          ),
          GoRoute(
            path: 'nota',
            builder: (_, s) => NotaPage(id: s.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/belum-diambil',
        builder: (_, _) => const BelumDiambilPage(),
      ),
      GoRoute(path: '/piutang', builder: (_, _) => const PiutangPage()),
      GoRoute(path: '/printer', builder: (_, _) => const PrinterPage()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => ShellPage(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Rute.beranda,
                builder: (_, _) => const BerandaPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/mesin',
                builder: (_, _) => const PapanMesinPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/order',
                builder: (_, _) => const DaftarOrderPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/laporan',
                builder: (_, _) => const SegeraHadirPage(
                  judul: 'Laporan',
                  ikon: Icons.bar_chart_outlined,
                  keterangan:
                      'Laporan keuangan & operasional dibangun di Sprint 6.',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/lainnya',
                builder: (_, _) => const LainnyaPage(),
                routes: [
                  GoRoute(
                    path: 'pelanggan',
                    builder: (_, _) => const PelangganListPage(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        builder: (_, s) =>
                            PelangganDetailPage(id: s.pathParameters['id']!),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'master',
                    builder: (_, _) => const MasterPage(),
                    routes: [
                      GoRoute(
                        path: 'layanan',
                        builder: (_, _) => const LayananListPage(),
                        routes: [
                          GoRoute(
                            path: ':id',
                            builder: (_, s) {
                              final id = s.pathParameters['id']!;
                              return switch (id) {
                                'baru-kiloan' => const LayananFormPage(
                                  tipeBaru: TipeLayanan.kiloan,
                                ),
                                'baru-satuan' => const LayananFormPage(
                                  tipeBaru: TipeLayanan.satuan,
                                ),
                                _ => LayananFormPage(id: id),
                              };
                            },
                          ),
                        ],
                      ),
                      GoRoute(
                        path: 'kelas',
                        builder: (_, _) => const KelasListPage(),
                        routes: [
                          GoRoute(
                            path: ':id',
                            builder: (_, s) {
                              final id = s.pathParameters['id']!;
                              return KelasFormPage(
                                id: id == 'baru' ? null : id,
                              );
                            },
                          ),
                        ],
                      ),
                      GoRoute(
                        path: 'mesin',
                        builder: (_, _) => const MesinListPage(),
                      ),
                      GoRoute(
                        path: 'satuan',
                        builder: (_, _) => const SatuanPage(),
                      ),
                      GoRoute(
                        path: 'kategori',
                        builder: (_, _) => const KategoriPengeluaranPage(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'pengaturan',
                    builder: (_, _) => const PengaturanPage(),
                    routes: [
                      GoRoute(
                        path: 'profil',
                        builder: (_, _) => const ProfilUsahaPage(),
                      ),
                      GoRoute(
                        path: 'jam',
                        builder: (_, _) => const JamOperasionalPage(),
                      ),
                      GoRoute(
                        path: 'antrian',
                        builder: (_, _) => const AntrianPage(),
                      ),
                      GoRoute(
                        path: 'pengambilan',
                        builder: (_, _) => const PengambilanPage(),
                      ),
                      GoRoute(
                        path: 'notifikasi',
                        builder: (_, _) => const NotifikasiPage(),
                      ),
                      GoRoute(
                        path: 'ganti-pin',
                        builder: (_, _) =>
                            const BuatPinPage(mode: ModePin.ganti),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    segarkan.dispose();
  });
  return router;
});
