import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../domain/kalender/aturan_jam_tutup.dart';
import '../../domain/kalender/jam_buka.dart';
import '../../domain/nota/format_nota.dart';
import '../../domain/nota/isi_nota.dart';
import '../../domain/pengaturan/aturan_pengaturan.dart';
import '../../platform/logo.dart';
import '../umum/widget_umum.dart';
import 'editor_jam_operasional.dart';

/// SCR-20 Pengaturan (menu). USERFLOW F15.
class PengaturanPage extends ConsumerWidget {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(pengaturanProvider).value;
    final aturan = AturanJamTutup.dariKode(p?.aturanJamTutup ?? 'toleransi');
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        children: [
          ListTile(
            key: const ValueKey('pengaturan.profil'),
            leading: const Icon(Icons.storefront_outlined),
            title: const Text('Profil usaha & nota'),
            subtitle: Text(p?.namaLaundry ?? ''),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/profil'),
          ),
          ListTile(
            key: const ValueKey('pengaturan.jam'),
            leading: const Icon(Icons.schedule_outlined),
            title: const Text('Jam operasional & hari libur'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/jam'),
          ),
          ListTile(
            key: const ValueKey('pengaturan.antrian'),
            leading: const Icon(Icons.view_timeline_outlined),
            title: const Text('Antrian'),
            subtitle: Text(
              '${_namaAturan(aturan, p?.toleransiMenit ?? 30)} · horizon ${p?.horizonAntrianHari ?? 60} hari',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/antrian'),
          ),
          ListTile(
            key: const ValueKey('pengaturan.pengambilan'),
            leading: const Icon(Icons.inventory_2_outlined),
            title: const Text('Penanda cucian tidak diambil'),
            subtitle: Text(
              'Belum Diambil ${p?.batasBelumDiambilHari ?? 7} hari · '
              'Perlu Tindak Lanjut ${p?.batasTindakLanjutHari ?? 30} hari',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/pengambilan'),
          ),
          ListTile(
            key: const ValueKey('pengaturan.notifikasi'),
            leading: const Icon(Icons.notifications_active_outlined),
            title: const Text('Notifikasi & penghemat baterai'),
            subtitle: const Text('Agar notifikasi mesin selesai tidak telat'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/notifikasi'),
          ),
          ListTile(
            key: const ValueKey('pengaturan.ganti_pin'),
            leading: const Icon(Icons.password_outlined),
            title: const Text('Ganti PIN'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/lainnya/pengaturan/ganti-pin'),
          ),
        ],
      ),
    );
  }
}

String _namaAturan(AturanJamTutup a, int toleransi) => switch (a) {
  AturanJamTutup.harusSelesai => 'Harus selesai sebelum tutup',
  AturanJamTutup.toleransi => 'Boleh lewat maks. $toleransi menit',
  AturanJamTutup.bebas => 'Bebas',
};

/// Kerangka halaman form pengaturan dengan tombol Simpan di bawah.
class _HalamanForm extends StatelessWidget {
  const _HalamanForm({
    required this.judul,
    required this.isi,
    required this.onSimpan,
  });

  final String judul;
  final List<Widget> isi;
  final Future<void> Function() onSimpan;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(judul)),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(padding: const EdgeInsets.all(16), children: isi),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: FilledButton(
              key: const ValueKey('pengaturan.simpan'),
              onPressed: onSimpan,
              child: const Text('Simpan'),
            ),
          ),
        ],
      ),
    ),
  );
}

// --------------------------------------------------------- US-203 profil

class ProfilUsahaPage extends ConsumerStatefulWidget {
  const ProfilUsahaPage({super.key});

  @override
  ConsumerState<ProfilUsahaPage> createState() => _ProfilUsahaPageState();
}

class _ProfilUsahaPageState extends ConsumerState<ProfilUsahaPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _nama, _alamat, _noHp, _catatan, _prefix;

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
    _prefix = TextEditingController(text: p.prefixNota);
    _prefix.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    for (final c in [_nama, _alamat, _noHp, _catatan, _prefix]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _simpan() async {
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
            prefixNota: _prefix.text,
          ),
      pesanBerhasil: 'Profil disimpan. Berlaku untuk nota berikutnya.',
    );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final contoh = FormatNota.validasiPrefix(_prefix.text) == null
        ? FormatNota.bentuk(_prefix.text, ref.read(clockProvider).now(), 1)
        : '-';
    return _HalamanForm(
      judul: 'Profil usaha & nota',
      onSimpan: _simpan,
      isi: [
        Form(
          key: _form,
          child: Column(
            children: [
              TextFormField(
                key: const ValueKey('profil.nama_laundry'),
                controller: _nama,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(labelText: 'Nama laundry *'),
                validator: AturanPengaturan.validasiNamaLaundry,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('profil.alamat'),
                controller: _alamat,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Alamat'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('profil.no_hp'),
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
                key: const ValueKey('profil.catatan_kaki'),
                controller: _catatan,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan kaki nota (syarat & ketentuan)',
                ),
              ),
              const JudulBagian('Nomor nota'),
              TextFormField(
                key: const ValueKey('profil.prefix_nota'),
                controller: _prefix,
                textCapitalization: TextCapitalization.characters,
                maxLength: FormatNota.panjangPrefixMaks,
                decoration: InputDecoration(
                  labelText: 'Awalan nomor nota',
                  helperText: 'Contoh nota pertama hari ini: $contoh',
                ),
                validator: (v) => FormatNota.validasiPrefix(v ?? ''),
              ),
              const JudulBagian('Logo di kepala nota'),
              const _PilihLogo(),
            ],
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------ US-204 jam & hari libur

class JamOperasionalPage extends ConsumerStatefulWidget {
  const JamOperasionalPage({super.key});

  @override
  ConsumerState<JamOperasionalPage> createState() => _JamOperasionalPageState();
}

class _JamOperasionalPageState extends ConsumerState<JamOperasionalPage> {
  Map<int, JamBuka>? _jam;

  @override
  Widget build(BuildContext context) {
    final jam = _jam ?? ref.watch(jamOperasionalProvider).value;
    if (jam == null || jam.length < 7) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return _HalamanForm(
      judul: 'Jam operasional',
      onSimpan: () async {
        await jalankanAksi(
          context,
          () =>
              ref.read(pengaturanRepositoryProvider).simpanJamOperasional(jam),
          pesanBerhasil: 'Jam operasional disimpan',
        );
      },
      isi: [
        const Text(
          'Perubahan jam buka ikut mengubah perhitungan antrian. '
          'Estimasi yang sudah tercetak di nota tidak berubah.',
        ),
        const SizedBox(height: 8),
        EditorJamOperasional(
          nilai: jam,
          onBerubah: (j) => setState(() => _jam = j),
        ),
        const JudulBagian('Hari libur khusus'),
        const Text(
          'Tanggal tutup di luar jadwal mingguan, mis. Idul Fitri. Langsung tersimpan.',
        ),
        const SizedBox(height: 8),
        const DaftarHariLibur(),
      ],
    );
  }
}

// ------------------------------------------- US-205 aturan jam tutup

class AntrianPage extends ConsumerStatefulWidget {
  const AntrianPage({super.key});

  @override
  ConsumerState<AntrianPage> createState() => _AntrianPageState();
}

class _AntrianPageState extends ConsumerState<AntrianPage> {
  final _form = GlobalKey<FormState>();
  late AturanJamTutup _aturan;
  late final TextEditingController _toleransi, _horizon;

  @override
  void initState() {
    super.initState();
    final p = ref.read(pengaturanProvider).requireValue;
    _aturan = AturanJamTutup.dariKode(p.aturanJamTutup);
    _toleransi = TextEditingController(text: '${p.toleransiMenit}');
    _horizon = TextEditingController(text: '${p.horizonAntrianHari}');
  }

  @override
  void dispose() {
    _toleransi.dispose();
    _horizon.dispose();
    super.dispose();
  }

  Future<void> _simpan() async {
    if (!_form.currentState!.validate()) return;
    final ok = await jalankanAksi(
      context,
      () => ref
          .read(pengaturanRepositoryProvider)
          .simpanAturanAntrian(
            aturan: PengaturanJamTutup(
              aturan: _aturan,
              toleransiMenit:
                  int.tryParse(_toleransi.text) ??
                  PengaturanJamTutup.toleransiBawaan,
            ),
            horizonHari: int.parse(_horizon.text),
          ),
      pesanBerhasil: 'Pengaturan antrian disimpan',
    );
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    Widget pilihan(AturanJamTutup a, String judul, String ket) =>
        RadioListTile<AturanJamTutup>(
          key: ValueKey('antrian.aturan_${a.kode}'),
          value: a,
          title: Text(judul),
          subtitle: Text(ket),
          contentPadding: EdgeInsets.zero,
        );

    return _HalamanForm(
      judul: 'Antrian',
      onSimpan: _simpan,
      isi: [
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const JudulBagian('Siklus mesin menjelang jam tutup'),
              RadioGroup<AturanJamTutup>(
                groupValue: _aturan,
                onChanged: (a) => setState(() => _aturan = a ?? _aturan),
                child: Column(
                  children: [
                    pilihan(
                      AturanJamTutup.harusSelesai,
                      'Harus selesai sebelum tutup',
                      'Paling aman. Kapasitas sore berkurang.',
                    ),
                    pilihan(
                      AturanJamTutup.toleransi,
                      'Boleh lewat jam tutup',
                      'Siklus boleh dimulai bila selesai paling lambat X menit setelah tutup.',
                    ),
                    pilihan(
                      AturanJamTutup.bebas,
                      'Bebas',
                      'Siklus boleh dimulai kapan saja selama masih jam buka.',
                    ),
                  ],
                ),
              ),
              if (_aturan == AturanJamTutup.toleransi)
                Padding(
                  padding: const EdgeInsets.only(left: 16, top: 8),
                  child: KolomAngka(
                    key: const ValueKey('antrian.toleransi'),
                    controller: _toleransi,
                    label: 'Maksimal lewat jam tutup',
                    akhiran: 'menit',
                    validator: (v) => AturanPengaturan.validasiToleransi(
                      int.tryParse(v ?? ''),
                    ),
                  ),
                ),
              if (_aturan == AturanJamTutup.bebas) ...[
                const SizedBox(height: 8),
                const KotakPeringatan(
                  'Risiko: cucian basah bisa tertinggal semalaman di mesin '
                  'dan berbau apek. Pastikan ada yang mengeluarkan cucian setelah jam tutup.',
                ),
              ],
              const JudulBagian('Horizon antrian'),
              KolomAngka(
                key: const ValueKey('antrian.horizon'),
                controller: _horizon,
                label: 'Batas antrian ke depan',
                akhiran: 'hari',
                bantuan:
                    'Bila antrian melewati batas ini, Order Baru menampilkan peringatan. '
                    'Rentang ${AturanPengaturan.horizonMin}–${AturanPengaturan.horizonMaks} hari.',
                validator: (v) =>
                    AturanPengaturan.validasiHorizon(int.tryParse(v ?? '')),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------- US-206 batas tidak diambil

class PengambilanPage extends ConsumerStatefulWidget {
  const PengambilanPage({super.key});

  @override
  ConsumerState<PengambilanPage> createState() => _PengambilanPageState();
}

class _PengambilanPageState extends ConsumerState<PengambilanPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _belum, _tindak;

  @override
  void initState() {
    super.initState();
    final PengaturanRow p = ref.read(pengaturanProvider).requireValue;
    _belum = TextEditingController(text: '${p.batasBelumDiambilHari}');
    _tindak = TextEditingController(text: '${p.batasTindakLanjutHari}');
  }

  @override
  void dispose() {
    _belum.dispose();
    _tindak.dispose();
    super.dispose();
  }

  String? _validasiGabungan(String? _) =>
      AturanPengaturan.validasiBatasTidakDiambil(
        belumDiambil: int.tryParse(_belum.text),
        tindakLanjut: int.tryParse(_tindak.text),
      );

  @override
  Widget build(BuildContext context) => _HalamanForm(
    judul: 'Penanda tidak diambil',
    onSimpan: () async {
      if (!_form.currentState!.validate()) return;
      final ok = await jalankanAksi(
        context,
        () => ref
            .read(pengaturanRepositoryProvider)
            .simpanBatasTidakDiambil(
              belumDiambilHari: int.parse(_belum.text),
              tindakLanjutHari: int.parse(_tindak.text),
            ),
        pesanBerhasil: 'Batas disimpan',
      );
      if (ok && context.mounted) context.pop();
    },
    isi: [
      const Text(
        'Dihitung dari estimasi selesai. Cucian Siap Diambil yang melewati batas '
        'akan ditandai agar mudah ditindaklanjuti.',
      ),
      const SizedBox(height: 16),
      Form(
        key: _form,
        child: Column(
          children: [
            KolomAngka(
              key: const ValueKey('pengambilan.belum_diambil'),
              controller: _belum,
              label: 'Tandai "Belum Diambil" setelah',
              akhiran: 'hari',
              validator: _validasiGabungan,
            ),
            const SizedBox(height: 12),
            KolomAngka(
              key: const ValueKey('pengambilan.tindak_lanjut'),
              controller: _tindak,
              label: 'Tandai "Perlu Tindak Lanjut" setelah',
              akhiran: 'hari',
              validator: _validasiGabungan,
            ),
          ],
        ),
      ),
    ],
  );
}

/// Ringkasan jam buka hari ini untuk Beranda.
String ringkasJamHariIni(Map<int, JamBuka>? jam, DateTime sekarang) {
  final j = jam?[sekarang.weekday];
  if (j == null) return '';
  if (j.tutup) return 'Hari ini tutup';
  return 'Buka hari ini ${formatMenitHari(j.bukaMenit)}–${formatMenitHari(j.tutupMenit)}';
}

/// US-203 KP1: logo usaha (opsional) dicetak di kepala nota. ID:
/// `profil.logo_pilih`, `profil.logo_hapus`.
class _PilihLogo extends ConsumerWidget {
  const _PilihLogo();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = ref.watch(pengaturanProvider).value?.logoPath;
    final ada = path != null && File(path).existsSync();
    return Row(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ada
              ? Image.file(File(path), fit: BoxFit.contain)
              : const Icon(Icons.image_outlined),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Wrap(
            spacing: 8,
            children: [
              OutlinedButton(
                key: const ValueKey('profil.logo_pilih'),
                onPressed: () async {
                  final baru = await LogoUsaha.pilihDanSimpan();
                  if (baru == null) return;
                  await ref.read(pengaturanRepositoryProvider).simpanLogo(baru);
                  await LogoUsaha.hapusFile(path);
                },
                child: Text(ada ? 'Ganti logo' : 'Pilih logo'),
              ),
              if (path != null)
                TextButton(
                  key: const ValueKey('profil.logo_hapus'),
                  onPressed: () async {
                    await ref
                        .read(pengaturanRepositoryProvider)
                        .simpanLogo(null);
                    await LogoUsaha.hapusFile(path);
                  },
                  child: const Text('Hapus'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
