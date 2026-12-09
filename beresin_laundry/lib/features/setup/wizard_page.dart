import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/repository/master_repository.dart';
import '../../domain/kalender/jam_buka.dart';
import '../../domain/nota/isi_nota.dart';
import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../master/dialog_master.dart';
import '../pengaturan/editor_jam_operasional.dart';
import '../pengaturan/notifikasi_page.dart';
import '../umum/widget_umum.dart';

/// SCR-03 Setup awal (US-202, USERFLOW F01):
/// 1 Profil usaha → 2 Jam operasional → 3 Mesin cuci → 4 Layanan & harga
/// → Ringkasan.
///
/// - Profil (nama wajib) dan minimal 1 mesin tidak bisa dilewati (KP2).
/// - Langkah tersimpan, sehingga wizard lanjut dari langkah terakhir bila
///   aplikasi ditutup.
class WizardPage extends ConsumerWidget {
  const WizardPage({super.key});

  static const jumlahLangkah = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(pengaturanProvider).value;
    if (p == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final langkah = p.langkahSetup.clamp(0, jumlahLangkah);

    Future<void> keLangkah(int i) =>
        ref.read(pengaturanRepositoryProvider).simpanLangkahSetup(i);

    final judul = switch (langkah) {
      0 => 'Profil usaha',
      1 => 'Jam operasional',
      2 => 'Mesin cuci',
      3 => 'Layanan & harga',
      _ => 'Siap dipakai',
    };

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: langkah == 0
            ? null
            : IconButton(
                key: const ValueKey('wizard.kembali'),
                tooltip: 'Kembali',
                icon: const Icon(Icons.arrow_back),
                onPressed: () => keLangkah(langkah - 1),
              ),
        title: Text(
          langkah < jumlahLangkah
              ? 'Setup ${langkah + 1}/$jumlahLangkah · $judul'
              : judul,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: (langkah + 1) / (jumlahLangkah + 1),
          ),
        ),
      ),
      body: SafeArea(
        child: switch (langkah) {
          0 => _LangkahProfil(onLanjut: () => keLangkah(1)),
          1 => _LangkahJam(onLanjut: () => keLangkah(2)),
          2 => _LangkahMesin(onLanjut: () => keLangkah(3)),
          3 => _LangkahLayanan(onLanjut: () => keLangkah(4)),
          _ => const _Ringkasan(),
        },
      ),
    );
  }
}

/// Kerangka satu langkah: isi bergulir + tombol utama di bawah.
class _KerangkaLangkah extends StatelessWidget {
  const _KerangkaLangkah({
    required this.pengantar,
    required this.isi,
    required this.tombolUtama,
    this.tombolLewati,
  });

  final String pengantar;
  final Widget isi;
  final Widget tombolUtama;
  final Widget? tombolLewati;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [Text(pengantar), const SizedBox(height: 16), isi],
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          children: [
            tombolUtama,
            if (tombolLewati != null) ...[
              const SizedBox(height: 4),
              tombolLewati!,
            ],
          ],
        ),
      ),
    ],
  );
}

// --------------------------------------------------------------- 1/4 profil

class _LangkahProfil extends ConsumerStatefulWidget {
  const _LangkahProfil({required this.onLanjut});
  final Future<void> Function() onLanjut;

  @override
  ConsumerState<_LangkahProfil> createState() => _LangkahProfilState();
}

class _LangkahProfilState extends ConsumerState<_LangkahProfil> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _nama, _alamat, _noHp, _catatan;

  @override
  void initState() {
    super.initState();
    final p = ref.read(pengaturanProvider).requireValue;
    _nama = TextEditingController(text: p.namaLaundry);
    _alamat = TextEditingController(text: p.alamat ?? '');
    _noHp = TextEditingController(text: p.noHp ?? '');
    _catatan = TextEditingController(
      text: SyaratNota.berlaku(p.catatanKakiNota, p.batasTindakLanjutHari),
    );
  }

  @override
  void dispose() {
    for (final c in [_nama, _alamat, _noHp, _catatan]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _lanjut() async {
    if (!_form.currentState!.validate()) return;
    final ok = await jalankanAksi(
      context,
      () => ref
          .read(pengaturanRepositoryProvider)
          .simpanProfil(
            namaLaundry: _nama.text,
            alamat: _alamat.text,
            noHp: _noHp.text,
            catatanKakiNota: _catatan.text,
          ),
    );
    if (ok) await widget.onLanjut();
  }

  @override
  Widget build(BuildContext context) => _KerangkaLangkah(
    pengantar:
        'Data ini tampil di kepala nota. Hanya nama laundry yang wajib; '
        'sisanya bisa dilengkapi nanti di Pengaturan.',
    isi: Form(
      key: _form,
      child: Column(
        children: [
          TextFormField(
            key: const ValueKey('wizard.nama_laundry'),
            controller: _nama,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Nama laundry *'),
            validator: AturanPengaturan.validasiNamaLaundry,
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const ValueKey('wizard.alamat'),
            controller: _alamat,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 2,
            decoration: const InputDecoration(labelText: 'Alamat'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const ValueKey('wizard.no_hp'),
            controller: _noHp,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'No. HP / WhatsApp',
              helperText: '10–13 digit, contoh 0812 3456 7890',
            ),
            validator: AturanPengaturan.validasiNoHp,
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const ValueKey('wizard.catatan_kaki'),
            controller: _catatan,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Catatan kaki nota (syarat & ketentuan)',
              helperText:
                  'Sudah terisi teks bawaan; boleh diubah atau dikosongkan',
              helperMaxLines: 2,
            ),
          ),
        ],
      ),
    ),
    tombolUtama: FilledButton(
      key: const ValueKey('wizard.lanjut'),
      onPressed: _lanjut,
      child: const Text('Lanjut'),
    ),
  );
}

// ------------------------------------------------------------ 2/4 jam buka

class _LangkahJam extends ConsumerStatefulWidget {
  const _LangkahJam({required this.onLanjut});
  final Future<void> Function() onLanjut;

  @override
  ConsumerState<_LangkahJam> createState() => _LangkahJamState();
}

class _LangkahJamState extends ConsumerState<_LangkahJam> {
  Map<int, JamBuka>? _jam;

  @override
  Widget build(BuildContext context) {
    final tersimpan = ref.watch(jamOperasionalProvider).value;
    final jam = _jam ?? tersimpan;
    if (jam == null || jam.length < 7) {
      return const Center(child: CircularProgressIndicator());
    }
    return _KerangkaLangkah(
      pengantar:
          'Jam buka dipakai untuk menghitung antrian mesin dan estimasi '
          'selesai di nota. Ketuk jam untuk mengubah; matikan sakelar untuk hari tutup.',
      isi: EditorJamOperasional(
        nilai: jam,
        onBerubah: (j) => setState(() => _jam = j),
      ),
      tombolUtama: FilledButton(
        key: const ValueKey('wizard.lanjut'),
        onPressed: () async {
          final ok = await jalankanAksi(
            context,
            () => ref
                .read(pengaturanRepositoryProvider)
                .simpanJamOperasional(jam),
          );
          if (ok) await widget.onLanjut();
        },
        child: const Text('Lanjut'),
      ),
      tombolLewati: TextButton(
        key: const ValueKey('wizard.lewati'),
        onPressed: widget.onLanjut,
        child: const Text('Lewati, pakai 08.00–20.00 setiap hari'),
      ),
    );
  }
}

// --------------------------------------------------------------- 3/4 mesin

class _LangkahMesin extends ConsumerWidget {
  const _LangkahMesin({required this.onLanjut});
  final Future<void> Function() onLanjut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mesin = ref.watch(mesinProvider).value ?? const [];
    return _KerangkaLangkah(
      pengantar:
          'Masukkan semua mesin cuci yang dipakai. Kapasitas dan durasi '
          'siklus menentukan antrian. Minimal 1 mesin.',
      isi: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final m in mesin)
            Card(
              child: ListTile(
                key: ValueKey('wizard.mesin_${m.urutan}'),
                leading: const Icon(Icons.local_laundry_service_outlined),
                title: Text(m.nama),
                subtitle: Text(
                  '${formatBerat(m.kapasitasG)} · ${m.durasiSiklusMenit} menit/siklus',
                ),
                onTap: () => dialogMesin(context, ref, mesin: m),
                trailing: IconButton(
                  tooltip: 'Hapus',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () =>
                      ref.read(masterRepositoryProvider).hapusMesin(m.id),
                ),
              ),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const ValueKey('wizard.tambah_mesin'),
            icon: const Icon(Icons.add),
            label: const Text('Tambah mesin cuci'),
            onPressed: () => dialogMesin(context, ref),
          ),
        ],
      ),
      tombolUtama: FilledButton(
        key: const ValueKey('wizard.lanjut'),
        onPressed: mesin.isEmpty ? null : onLanjut,
        child: Text(mesin.isEmpty ? 'Tambahkan minimal 1 mesin' : 'Lanjut'),
      ),
    );
  }
}

// ------------------------------------------------------------- 4/4 layanan

class _LangkahLayanan extends ConsumerWidget {
  const _LangkahLayanan({required this.onLanjut});
  final Future<void> Function() onLanjut;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final layanan = ref.watch(layananProvider).value ?? const [];
    final kiloan = layanan.where((l) => l.layanan.tipe == 'kiloan');
    final satuan = layanan.where((l) => l.layanan.tipe == 'satuan');

    Widget baris(LayananDenganSatuan item) => Card(
      child: ListTile(
        key: ValueKey('wizard.layanan_${item.layanan.id}'),
        title: Text(item.layanan.nama),
        subtitle: Text(ringkasanLayanan(item)),
        onTap: () => dialogHarga(context, ref, item),
        trailing: Switch(
          value: !item.layanan.nonaktif,
          onChanged: (aktif) => ref
              .read(masterRepositoryProvider)
              .aturLayananAktif(item.layanan.id, aktif: aktif),
        ),
      ),
    );

    return _KerangkaLangkah(
      pengantar:
          'Layanan bawaan sudah siap dipakai. Ketuk untuk mengubah harga; '
          'matikan sakelar untuk layanan yang tidak Anda sediakan. '
          'Detail lain (berat minimal, durasi, dll.) bisa diatur nanti di menu Master.',
      isi: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const JudulBagian('Kiloan'),
          ...kiloan.map(baris),
          const JudulBagian('Satuan'),
          ...satuan.map(baris),
        ],
      ),
      tombolUtama: FilledButton(
        key: const ValueKey('wizard.lanjut'),
        onPressed: onLanjut,
        child: const Text('Lanjut'),
      ),
    );
  }
}

// ----------------------------------------------------------------- ringkasan

class _Ringkasan extends ConsumerWidget {
  const _Ringkasan();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(pengaturanProvider).value;
    final jam = ref.watch(jamOperasionalProvider).value ?? const {};
    final mesin = ref.watch(mesinProvider).value ?? const [];
    final layanan = ref.watch(layananProvider).value ?? const [];
    final hariBuka = jam.values.where((j) => !j.tutup).length;
    final aktif = layanan.where((l) => !l.layanan.nonaktif).length;

    return _KerangkaLangkah(
      pengantar: 'Setup selesai. Semua bisa diubah kapan saja dari menu Lainnya → Pengaturan.',
      isi: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.storefront_outlined),
            title: Text(p?.namaLaundry ?? ''),
            subtitle: Text(p?.alamat ?? 'Alamat belum diisi'),
          ),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: Text('Buka $hariBuka hari seminggu'),
            subtitle: jam[1] == null || jam[1]!.tutup
                ? null
                : Text(
                    'Senin ${formatMenitHari(jam[1]!.bukaMenit)}–${formatMenitHari(jam[1]!.tutupMenit)}',
                  ),
          ),
          ListTile(
            leading: const Icon(Icons.local_laundry_service_outlined),
            title: Text('${mesin.length} mesin cuci'),
            subtitle: Text(mesin.map((m) => m.nama).join(', ')),
          ),
          ListTile(
            leading: const Icon(Icons.sell_outlined),
            title: Text('$aktif layanan aktif'),
          ),
          const Divider(),
          // Sprint 4 (US-611, P-22): izin notifikasi & penghemat baterai.
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: PanelNotifikasi(),
          ),
        ],
      ),
      tombolUtama: FilledButton(
        key: const ValueKey('wizard.selesai'),
        onPressed: () => jalankanAksi(
          context,
          () => ref.read(pengaturanRepositoryProvider).selesaikanSetup(),
        ),
        child: const Text('Mulai pakai BeresIn'),
      ),
    );
  }
}
