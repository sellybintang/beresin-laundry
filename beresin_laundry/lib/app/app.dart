import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'kunci_aplikasi.dart';
import 'router.dart';
import 'tema.dart';

class BeresinApp extends ConsumerStatefulWidget {
  const BeresinApp({super.key});

  @override
  ConsumerState<BeresinApp> createState() => _BeresinAppState();
}

class _BeresinAppState extends ConsumerState<BeresinApp> {
  late final AppLifecycleListener _siklusHidup;

  @override
  void initState() {
    super.initState();
    // US-201 KP2: kunci lagi bila di latar belakang > 5 menit.
    _siklusHidup = AppLifecycleListener(
      onHide: () =>
          ref.read(kunciAplikasiProvider.notifier).masukLatarBelakang(),
      onShow: () => ref.read(kunciAplikasiProvider.notifier).kembaliKeDepan(),
    );
  }

  @override
  void dispose() {
    _siklusHidup.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BeresIn Laundry',
      debugShowCheckedModeBanner: false,
      theme: TemaBeresin.terang(),
      routerConfig: ref.watch(routerProvider),
      locale: const Locale('id', 'ID'),
      supportedLocales: const [Locale('id', 'ID')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
    );
  }
}
