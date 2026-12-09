import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../app/router.dart';
import '../../core/format.dart';
import '../../data/db/app_database.dart';
import '../../data/repository/master_repository.dart';
import '../../data/repository/pelanggan_repository.dart';
import '../../data/repository/pengaturan_repository.dart';
import '../../data/repository/pesanan_repository.dart';
import '../../domain/bayar/aturan_bayar.dart';
import '../../domain/harga/harga_order.dart';
import '../../domain/order/aturan_order.dart';
import '../bayar/form_bayar.dart';
import '../master/master_pages.dart' show warnaDariHex;
import '../nota/nota_pages.dart';
import '../pelanggan/pelanggan_pages.dart';
import '../umum/widget_umum.dart';

final _cariProvider = StreamProvider.autoDispose
    .family<List<PelangganRingkas>, String>(
      (ref, q) =>
          ref.watch(pelangganRepositoryProvider).pantauCari(q, batas: 30),
    );

/// Order Baru (USERFLOW F02; SCR-05..08) dan Ubah Order (F08, US-505).
///
/// Langkah: 0 Pelanggan → 1 Kelas & layanan → 2 Kondisi → 3 Pratinjau.
/// Pembayaran (SCR-09) dan cetak nota menyusul di Sprint 5; antrian mesin
/// (no. antrian, estimasi antrian) di Sprint 3.
class OrderEditorPage extends ConsumerStatefulWidget {
  const OrderEditorPage({super.key, this.pesananId});

  /// Diisi untuk mode ubah.
  final String? pesananId;

  @override
  ConsumerState<OrderEditorPage> createState() => _OrderEditorPageState();
}

class _OrderEditorPageState extends ConsumerState<OrderEditorPage> {
  bool get _ubah => widget.pesananId != null;

  int _langkah = 0;
  String _kueri = '';

  String? _pelangganId;
  String _namaPelanggan = '';
  String? _noHp;

  KelasKecepatanRow? _kelas; // mode baru
  KelasOrder? _kelasTetap; // mode ubah (kelas tidak berubah)
  List<DraftItem> _item = [];
  Diskon _diskon = Diskon.tidakAda;
  final _potong = TextEditingController();
  final _catatan = TextEditingController();
  final Set<String> _kondisi = {};

  Future<Pratinjau>? _pratinjau;

  /// P-06 / US-607 KP3: estimasi manual (hanya memundurkan).
  DateTime? _estimasiManual;

  // Langkah pembayaran (SCR-09, US-801). `null` = belum dipilih.
  WaktuBayar? _waktuBayar;
  InputBayar? _inputBayar;
  int _versiPanel = 0;
  int _totalRp = 0;
  bool _menyimpan = false;
  bool _siap = false;

  @override
  void initState() {
    super.initState();
    if (_ubah) _muatUntukUbah();
  }

  @override
  void dispose() {
    _potong.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _muatUntukUbah() async {
    final d = await ref
        .read(pesananRepositoryProvider)
        .draftDariPesanan(widget.pesananId!);
    if (!mounted) return;
    setState(() {
      _pelangganId = d.pelangganId;
      _namaPelanggan = d.namaPelanggan;
      _noHp = d.noHp;
      _kelasTetap = d.kelas;
      _item = [...d.item];
      _diskon = d.diskon;
      _potong.text = d.jumlahPotong?.toString() ?? '';
      _catatan.text = d.catatanKondisi ?? '';
      _kondisi.addAll(d.kondisi);
      _langkah = 1;
      _siap = true;
    });
  }

  KelasOrder? get _kelasOrder =>
      _kelasTetap ?? (_kelas == null ? null : KelasOrder.dariRow(_kelas!));

  DraftOrder get _draft => DraftOrder(
    pelangganId: _pelangganId,
    namaPelanggan: _namaPelanggan,
    noHp: _noHp,
    kelas: _kelasOrder!,
    item: _item,
    diskon: _diskon,
    jumlahPotong: int.tryParse(_potong.text.trim()),
    kondisi: _kondisi.toList(),
    catatanKondisi: _catatan.text,
    estimasiManual: _ubah ? null : _estimasiManual,
  );

  int get _langkahAwal => _ubah ? 1 : 0;

  void _ke(int langkah) {
    FocusScope.of(context).unfocus();
    setState(() {
      _langkah = langkah;
      if (langkah == 3) {
        _pratinjau = ref
            .read(pesananRepositoryProvider)
            .pratinjau(_draft, pesananId: widget.pesananId);
      }
    });
  }

  void _pilihPelanggan({String? id, required String nama, String? noHp}) {
    _pelangganId = id;
    _namaPelanggan = nama;
    _noHp = noHp;
    _ke(1);
  }

  // ----------------------------------------------------------- langkah 0

  Widget _langkahPelanggan() {
    final hasil = ref.watch(_cariProvider(_kueri)).value ?? const [];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: TextField(
            key: const ValueKey('order_baru.cari_pelanggan'),
            autofocus: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Ketik nama atau no. HP',
            ),
            onChanged: (v) => setState(() => _kueri = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                key: const ValueKey('order_baru.pelanggan_baru'),
                icon: const Icon(Icons.person_add_alt),
                label: const Text('Pelanggan baru'),
                onPressed: () async {
                  final id = await dialogPelanggan(
                    context,
                    ref,
                    awalan: _kueri,
                  );
                  if (id == null || !mounted) return;
                  final p = await ref
                      .read(pelangganRepositoryProvider)
                      .ambil(id);
                  if (p != null) {
                    _pilihPelanggan(id: p.id, nama: p.nama, noHp: p.noHp);
                  }
                },
              ),
              TextButton.icon(
                key: const ValueKey('order_baru.nama_saja'),
                icon: const Icon(Icons.badge_outlined),
                label: const Text('Nama saja'),
                onPressed: _dialogNamaSaja,
              ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView(
            children: [
              for (final p in hasil)
                PelangganTile(
                  key: ValueKey('order_baru.pelanggan_${p.pelanggan.id}'),
                  data: p,
                  onTap: () => _pilihPelanggan(
                    id: p.pelanggan.id,
                    nama: p.pelanggan.nama,
                    noHp: p.pelanggan.noHp,
                  ),
                ),
              if (hasil.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    _kueri.isEmpty
                        ? 'Belum ada pelanggan. Ketuk "Pelanggan baru".'
                        : 'Tidak ditemukan. Ketuk "Pelanggan baru".',
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// P-10: order walk-in cukup dengan nama, tanpa no. HP.
  Future<void> _dialogNamaSaja() async {
    final c = TextEditingController(
      text: RegExp(r'\d').hasMatch(_kueri) ? '' : _kueri.trim(),
    );
    final nama = await showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: const Text('Nama pelanggan'),
        content: TextField(
          key: const ValueKey('order_baru.nama_walkin'),
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            helperText: 'Tidak disimpan ke daftar pelanggan',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('order_baru.nama_walkin_ok'),
            onPressed: () {
              final n = c.text.trim();
              if (PelangganRepository.validasiNama(n) == null) {
                Navigator.pop(d, n);
              }
            },
            child: const Text('Lanjut'),
          ),
        ],
      ),
    );
    if (nama != null && mounted) _pilihPelanggan(nama: nama);
  }

  // ----------------------------------------------------------- langkah 1

  List<KelasKecepatanRow> _kelasAktif() =>
      (ref.watch(kelasProvider).value ?? const [])
          .where((k) => !k.nonaktif)
          .toList();

  /// Ganti kelas: biaya & pasca-cuci setiap baris diambil ulang dari master.
  void _gantiKelas(KelasKecepatanRow k, List<LayananDetail> semua) {
    setState(() {
      _kelas = k;
      _item = [
        for (final i in _item)
          if (semua.where((l) => l.layanan.id == i.layananId).firstOrNull
              case final l?)
            DraftItem.dariLayanan(l, k, i.jumlah)
          else
            i,
      ];
    });
  }

  Widget _langkahLayanan() {
    final semua = ref.watch(layananDetailProvider).value ?? const [];
    final kelas = _kelasAktif();
    if (!_ubah && _kelas == null && kelas.isNotEmpty) {
      // UF-01: kelas dipilih dulu, bawaan = kelas paling lambat (Reguler).
      _kelas = kelas.last;
    }
    final total = _item.isEmpty
        ? null
        : HargaOrder.hitung([for (final i in _item) i.masukan]);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Pelanggan: $_namaPelanggan',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              if (_ubah)
                Text('Kelas: ${_kelasTetap?.nama ?? ''}')
              else
                Wrap(
                  spacing: 8,
                  children: [
                    for (final k in kelas)
                      ChoiceChip(
                        key: ValueKey('order_baru.kelas_${k.id}'),
                        label: Text(k.nama),
                        avatar: CircleAvatar(
                          backgroundColor: warnaDariHex(k.warna),
                          radius: 6,
                        ),
                        selected: _kelas?.id == k.id,
                        onSelected: (_) => _gantiKelas(k, semua),
                      ),
                  ],
                ),
              const JudulBagian('Layanan'),
              for (final (n, i) in _item.indexed)
                Card(
                  key: ValueKey('order_baru.baris_$n'),
                  child: ListTile(
                    title: Text(i.nama),
                    subtitle: Text(_ringkasBaris(i)),
                    onTap: () async {
                      final j = await _dialogJumlah(i);
                      if (j != null) {
                        setState(() => _item[n] = i.denganJumlah(j));
                      }
                    },
                    trailing: IconButton(
                      key: ValueKey('order_baru.hapus_$n'),
                      tooltip: 'Hapus',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => setState(() => _item.removeAt(n)),
                    ),
                  ),
                ),
              OutlinedButton.icon(
                key: const ValueKey('order_baru.tambah_layanan'),
                icon: const Icon(Icons.add),
                label: const Text('Tambah layanan'),
                onPressed: _kelasOrder == null
                    ? null
                    : () => _tambahLayanan(semua),
              ),
            ],
          ),
        ),
        _BarBawah(
          info: total == null ? null : 'Total ${formatRupiah(total.totalRp)}',
          tombol: FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('order_baru.lanjut'),
            onPressed: _item.isEmpty ? null : () => _ke(2),
            child: const Text('Lanjut'),
          ),
        ),
      ],
    );
  }

  String _ringkasBaris(DraftItem i) {
    final h = HargaOrder.hitungItem(i.masukan);
    final tagih = i.kiloan && h.jumlahTagih != i.jumlah
        ? ' (ditagih ${formatBerat(h.jumlahTagih)})'
        : '';
    final biaya = h.biayaKelasRp > 0
        ? ' + kelas ${formatRupiah(h.biayaKelasRp)}'
        : '';
    return '${i.labelJumlah}$tagih × ${formatRupiah(i.hargaRp)} = '
        '${formatRupiah(h.subtotalRp)}$biaya';
  }

  Future<void> _tambahLayanan(List<LayananDetail> semua) async {
    final aktif = semua.where((l) => !l.layanan.nonaktif).toList();
    final kelasRow =
        _kelas ??
        (ref.read(kelasProvider).value ?? const [])
            .where((k) => k.id == _kelasOrder!.id)
            .firstOrNull;
    final pilih = await showModalBottomSheet<LayananDetail>(
      context: context,
      isScrollControlled: true,
      builder: (c) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        builder: (_, scroll) => ListView(
          controller: scroll,
          children: [
            for (final tipe in ['kiloan', 'satuan']) ...[
              JudulBagian(tipe == 'kiloan' ? 'Kiloan' : 'Satuan'),
              for (final l in aktif.where((x) => x.layanan.tipe == tipe))
                ListTile(
                  key: ValueKey('order_baru.layanan_${l.layanan.id}'),
                  title: Text(l.layanan.nama),
                  subtitle: Text(
                    '${formatRupiah(l.layanan.hargaRp)}/${l.per}'
                    '${kelasRow == null ? '' : ' · ${_ringkasBiaya(l.biayaUntuk(kelasRow), l.per)}'}',
                  ),
                  onTap: () => Navigator.pop(c, l),
                ),
            ],
          ],
        ),
      ),
    );
    if (pilih == null || !mounted || kelasRow == null) return;
    final baru = DraftItem.dariLayanan(pilih, kelasRow, 0);
    final jumlah = await _dialogJumlah(baru);
    if (jumlah != null) setState(() => _item.add(baru.denganJumlah(jumlah)));
  }

  static String _ringkasBiaya(BiayaKelas b, String per) => b.nilai == 0
      ? 'tanpa biaya kelas'
      : b.jenis == JenisBiaya.persen
      ? 'kelas +${formatJumlahMilli(b.nilai * 10)}%'
      : 'kelas +${formatRupiah(b.nilai)}/$per';

  /// Isi berat (kg, 1 desimal — P-01) atau jumlah satuan.
  Future<int?> _dialogJumlah(DraftItem i) async {
    final c = TextEditingController(
      text: i.jumlah > 0 ? formatJumlahMilli(i.jumlah) : '',
    );
    final form = GlobalKey<FormState>();
    final kapasitas = i.pakaiMesin && !i.kiloan
        ? await ref.read(pesananRepositoryProvider).kapasitasTerbesarG()
        : null;
    if (!mounted) return null;
    return showDialog<int>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(i.nama),
        content: Form(
          key: form,
          child: TextFormField(
            key: const ValueKey('order_baru.jumlah'),
            controller: c,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: i.kiloan ? 'Berat' : 'Jumlah',
              suffixText: i.per,
              helperText: i.kiloan
                  ? 'Hasil timbang, 1 angka di belakang koma'
                  : (i.izinkanDesimal ? 'Boleh desimal, mis. 3,5' : null),
            ),
            validator: (v) {
              final m = parseDesimalMilli(v ?? '');
              final g = i.kiloan
                  ? AturanOrder.validasiBerat(m)
                  : AturanOrder.validasiJumlah(m, desimal: i.izinkanDesimal);
              if (g != null) return g;
              return AturanOrder.validasiBobotItem(
                namaItem: i.nama,
                bobotSetaraG: i.bobotSetaraG,
                kapasitasTerbesarG: kapasitas,
              );
            },
            onFieldSubmitted: (_) {
              if (form.currentState!.validate()) {
                Navigator.pop(d, parseDesimalMilli(c.text));
              }
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('order_baru.jumlah_ok'),
            onPressed: () {
              if (form.currentState!.validate()) {
                Navigator.pop(d, parseDesimalMilli(c.text));
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------- langkah 2

  Widget _langkahKondisi() => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            KolomAngka(
              key: const ValueKey('order_baru.jumlah_potong'),
              controller: _potong,
              label: 'Jumlah potong (opsional)',
              akhiran: 'potong',
            ),
            const JudulBagian('Kondisi cucian'),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final k in AturanOrder.pilihanKondisi)
                  FilterChip(
                    key: ValueKey('order_baru.kondisi_$k'),
                    label: Text(k),
                    selected: _kondisi.contains(k),
                    onSelected: (v) => setState(
                      () => v ? _kondisi.add(k) : _kondisi.remove(k),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              key: const ValueKey('order_baru.catatan_kondisi'),
              controller: _catatan,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                hintText: 'Mis. noda kopi di kemeja putih',
              ),
            ),
            const SizedBox(height: 8),
            const Text('Kondisi akan tercetak di nota terima.'),
          ],
        ),
      ),
      _BarBawah(
        tombolKedua: TextButton(
          key: const ValueKey('order_baru.lewati'),
          onPressed: () => _ke(3),
          child: const Text('Lewati'),
        ),
        tombol: FilledButton(
          style: gayaTombolRingkas,
          key: const ValueKey('order_baru.lanjut_kondisi'),
          onPressed: () => _ke(3),
          child: const Text('Lanjut'),
        ),
      ),
    ],
  );

  // ----------------------------------------------------------- langkah 3

  Widget _langkahPratinjau() => FutureBuilder<Pratinjau>(
    future: _pratinjau,
    builder: (context, snap) {
      if (snap.hasError) {
        final e = snap.error;
        return LayarKosong(
          ikon: Icons.error_outline,
          judul: 'Belum bisa disimpan',
          keterangan: e is GalatValidasi ? e.pesan : '$e',
          aksi: OutlinedButton(
            onPressed: () => _ke(1),
            child: const Text('Kembali'),
          ),
        );
      }
      final p = snap.data;
      if (p == null) return const Center(child: CircularProgressIndicator());
      final t = Theme.of(context);
      final h = p.harga;
      Widget baris(String a, String b, {Key? key, TextStyle? gaya}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Expanded(child: Text(a, style: gaya)),
            Text(b, key: key, style: gaya),
          ],
        ),
      );
      return Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(_namaPelanggan, style: t.textTheme.titleMedium),
                Text('Kelas ${_kelasOrder!.nama}'),
                const Divider(height: 24),
                for (final (n, i) in _item.indexed) ...[
                  baris(
                    '${i.nama} ${i.labelJumlah}',
                    formatRupiah(h.item[n].subtotalRp),
                  ),
                ],
                const Divider(height: 24),
                baris('Subtotal', formatRupiah(h.subtotalRp)),
                if (h.biayaKelasRp > 0)
                  baris(
                    'Biaya kelas ${_kelasOrder!.nama}',
                    formatRupiah(h.biayaKelasRp),
                  ),
                InkWell(
                  key: const ValueKey('order_baru.diskon'),
                  onTap: () => _dialogDiskon(h.sebelumDiskonRp),
                  child: baris(
                    _diskon.ada
                        ? 'Diskon${_diskon.persen ? ' ${formatJumlahMilli(_diskon.nilai * 10)}%' : ''} ✎'
                        : '+ Diskon',
                    _diskon.ada ? '-${formatRupiah(h.diskonRp)}' : '',
                    gaya: TextStyle(color: t.colorScheme.primary),
                  ),
                ),
                const Divider(height: 24),
                baris(
                  'Total',
                  formatRupiah(h.totalRp),
                  key: const ValueKey('order_baru.total'),
                  gaya: t.textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                _KartuAntrian(
                  p: p,
                  ubah: _ubah,
                  manual: _estimasiManual,
                  onUbahEstimasi: _ubah ? null : () => _pilihEstimasi(p),
                  onHapusManual: () => setState(() => _estimasiManual = null),
                ),
                if (p.pakaiMesin && !p.adaMesinAktif)
                  const KotakPeringatan(
                    'Tidak ada mesin aktif. Order tetap bisa disimpan dan '
                    'ditandai Berisiko Terlambat.',
                    key: ValueKey('order_baru.tanpa_mesin'),
                  )
                else if (p.antrian.tidakAdaMesin)
                  const KotakPeringatan(
                    'Tidak ada mesin aktif yang cukup besar untuk sebagian '
                    'cucian. Order tetap bisa disimpan dan ditandai Berisiko '
                    'Terlambat.',
                    key: ValueKey('order_baru.tanpa_mesin'),
                  ),
                if (p.antrian.melebihiHorizon)
                  KotakPeringatan(
                    'Antrian melebihi ${p.horizonHari} hari. Estimasi memakai '
                    'janji minimum kelas; order ditandai Berisiko Terlambat.',
                    key: const ValueKey('order_baru.melebihi_horizon'),
                  ),
                if (!_ubah && p.antrian.antrianPenuh) ...[
                  KotakPeringatan(
                    'Antrian penuh, estimasi mundur ke '
                    '${formatWaktuRingkas(p.estimasi)} (janji kelas '
                    '${_kelasOrder!.nama}: '
                    '${formatWaktuRingkas(p.antrian.estimasiJanji)}).',
                    key: const ValueKey('order_baru.antrian_penuh'),
                  ),
                  // US-607 KP2: Lanjut (= Simpan), Ganti kelas, Batal.
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        key: const ValueKey('order_baru.ganti_kelas'),
                        onPressed: () => _ke(1),
                        child: const Text('Ganti kelas'),
                      ),
                      TextButton(
                        key: const ValueKey('order_baru.batal'),
                        onPressed: () => context.pop(),
                        child: const Text('Batal'),
                      ),
                    ],
                  ),
                ],
                if (_kondisi.isNotEmpty || _catatan.text.trim().isNotEmpty)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.info_outline),
                    title: Text(
                      [
                        ..._kondisi,
                        if (_catatan.text.trim().isNotEmpty)
                          _catatan.text.trim(),
                      ].join(' · '),
                    ),
                  ),
              ],
            ),
          ),
          _BarBawah(
            tombol: _ubah
                ? FilledButton(
                    style: gayaTombolRingkas,
                    key: const ValueKey('order_baru.simpan'),
                    onPressed: _menyimpan ? null : _simpan,
                    child: const Text('Simpan perubahan'),
                  )
                : FilledButton(
                    style: gayaTombolRingkas,
                    key: const ValueKey('order_baru.lanjut_bayar'),
                    onPressed: () {
                      _totalRp = h.totalRp;
                      _ke(4);
                    },
                    child: Text(
                      p.antrian.antrianPenuh
                          ? 'Lanjut ke pembayaran'
                          : 'Pembayaran',
                    ),
                  ),
          ),
        ],
      );
    },
  );

  // ----------------------------------------------------------- langkah 4

  /// SCR-09 / US-801: Lunas · DP · Bayar saat ambil, Lunas Tunai Pas.
  PilihanBayar? get _pilihanBayar => switch (_waktuBayar) {
    null => null,
    WaktuBayar.saatAmbil => const PilihanBayar.saatAmbil(),
    WaktuBayar.lunas =>
      _inputBayar == null ? null : PilihanBayar.lunas(_inputBayar!),
    WaktuBayar.dp => _inputBayar == null ? null : PilihanBayar.dp(_inputBayar!),
  };

  Widget _langkahBayar() {
    final t = Theme.of(context);
    final pilihan = _pilihanBayar;
    final galat = pilihan?.validasi(_totalRp);
    final adaPrinter = ref.watch(printerProvider).value != null;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Total tagihan', style: t.textTheme.bodyMedium),
              Text(
                formatRupiah(_totalRp),
                key: const ValueKey('bayar.total'),
                style: t.textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              FilledButton.tonalIcon(
                key: const ValueKey('bayar.lunas_pas'),
                icon: const Icon(Icons.payments_outlined),
                label: const Text('Lunas Tunai Pas'),
                onPressed: () => setState(() {
                  _waktuBayar = WaktuBayar.lunas;
                  _inputBayar = PilihanBayar.lunasTunaiPas(_totalRp).bayar;
                  _versiPanel++;
                }),
              ),
              const SizedBox(height: 16),
              SegmentedButton<WaktuBayar>(
                key: const ValueKey('bayar.waktu'),
                showSelectedIcon: false,
                emptySelectionAllowed: true,
                segments: [
                  for (final w in WaktuBayar.values)
                    ButtonSegment(
                      value: w,
                      label: Text(
                        w.label,
                        key: ValueKey('bayar.waktu_${w.name}'),
                      ),
                    ),
                ],
                selected: {?_waktuBayar},
                onSelectionChanged: (s) => setState(() {
                  _waktuBayar = s.isEmpty ? null : s.first;
                  _inputBayar = null;
                  _versiPanel++;
                }),
              ),
              const SizedBox(height: 16),
              if (_waktuBayar == WaktuBayar.lunas ||
                  _waktuBayar == WaktuBayar.dp)
                PanelBayar(
                  key: ValueKey('panel_bayar_$_versiPanel'),
                  kunci: 'bayar',
                  tagihanRp: _totalRp,
                  nominalTetap: _waktuBayar == WaktuBayar.lunas,
                  labelNominal: 'Nominal DP',
                  onBerubah: (v) => setState(() => _inputBayar = v),
                )
              else if (_waktuBayar == WaktuBayar.saatAmbil)
                const Text(
                  'Seluruh tagihan dibayar saat cucian diambil (piutang).',
                )
              else
                const Text('Pilih cara bayar.'),
              if (galat != null && _inputBayar != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    galat,
                    key: const ValueKey('bayar.galat'),
                    style: TextStyle(color: t.colorScheme.error),
                  ),
                ),
            ],
          ),
        ),
        _BarBawah(
          tombol: FilledButton(
            style: gayaTombolRingkas,
            key: const ValueKey('order_baru.simpan'),
            onPressed: _menyimpan || pilihan == null || galat != null
                ? null
                : _simpan,
            child: Text(adaPrinter ? 'Simpan & Cetak' : 'Simpan order'),
          ),
        ),
      ],
    );
  }

  /// P-06: owner memilih tanggal & jam yang tidak lebih cepat dari estimasi
  /// sistem.
  Future<void> _pilihEstimasi(Pratinjau p) async {
    final sistem = p.estimasi;
    final awal = _estimasiManual ?? sistem;
    final tanggal = await showDatePicker(
      context: context,
      initialDate: awal,
      firstDate: DateTime(sistem.year, sistem.month, sistem.day),
      lastDate: sistem.add(const Duration(days: 90)),
      helpText: 'Estimasi selesai',
    );
    if (tanggal == null || !mounted) return;
    final jam = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(awal),
      helpText: 'Jam selesai',
    );
    if (jam == null || !mounted) return;
    final dipilih = DateTime(
      tanggal.year,
      tanggal.month,
      tanggal.day,
      jam.hour,
      jam.minute,
    );
    final g = AturanOrder.validasiEstimasiManual(dipilih, sistem);
    if (g != null) {
      tampilkanPesan(context, g, galat: true);
      return;
    }
    setState(() => _estimasiManual = dipilih == sistem ? null : dipilih);
  }

  Future<void> _dialogDiskon(int sebelumDiskon) async {
    var persen = _diskon.persen;
    final c = TextEditingController(
      text: !_diskon.ada
          ? ''
          : persen
          ? formatJumlahMilli(_diskon.nilai * 10)
          : formatRupiah(_diskon.nilai).replaceFirst('Rp ', ''),
    );
    final form = GlobalKey<FormState>();
    Diskon? baca() {
      if (c.text.trim().isEmpty) return Diskon.tidakAda;
      if (persen) {
        final m = parseDesimalMilli(c.text);
        if (m == null || m % 10 != 0) return null;
        return Diskon.persen(m ~/ 10);
      }
      final r = parseRupiah(c.text);
      return r == null ? null : Diskon.nominal(r);
    }

    final hasil = await showDialog<Diskon>(
      context: context,
      builder: (d) => StatefulBuilder(
        builder: (d, setD) => AlertDialog(
          title: const Text('Diskon'),
          content: Form(
            key: form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<bool>(
                  key: const ValueKey('order_baru.diskon_jenis'),
                  segments: const [
                    ButtonSegment(value: false, label: Text('Rp')),
                    ButtonSegment(value: true, label: Text('%')),
                  ],
                  selected: {persen},
                  onSelectionChanged: (s) => setD(() {
                    persen = s.first;
                    c.clear();
                  }),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  key: const ValueKey('order_baru.diskon_nilai'),
                  controller: c,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    prefixText: persen ? null : 'Rp ',
                    suffixText: persen ? '%' : null,
                    helperText:
                        'Dari ${formatRupiah(sebelumDiskon)} (sudah termasuk '
                        'biaya kelas)',
                  ),
                  validator: (_) {
                    final x = baca();
                    if (x == null) return 'Angka tidak valid';
                    return HargaOrder.validasiDiskon(x, sebelumDiskon);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(d, Diskon.tidakAda),
              child: const Text('Hapus diskon'),
            ),
            FilledButton(
              style: gayaTombolRingkas,
              key: const ValueKey('order_baru.diskon_ok'),
              onPressed: () {
                if (form.currentState!.validate()) Navigator.pop(d, baca());
              },
              child: const Text('OK'),
            ),
          ],
        ),
      ),
    );
    if (hasil != null && mounted) {
      _diskon = hasil;
      _ke(3);
    }
  }

  Future<void> _simpan() async {
    final repo = ref.read(pesananRepositoryProvider);
    final router = ref.read(routerProvider);
    final messenger = ScaffoldMessenger.of(context);
    if (_ubah) {
      final alasan = await mintaAlasan(
        context,
        judul: 'Alasan perubahan',
        kunci: 'order_ubah',
        contoh: 'Mis. salah timbang, tambah 1 bed cover',
      );
      if (alasan == null || !mounted) return;
      setState(() => _menyimpan = true);
      final ok = await jalankanAksi(
        context,
        () => repo.ubah(widget.pesananId!, _draft, alasan),
      );
      if (!mounted) return;
      setState(() => _menyimpan = false);
      if (ok) {
        context.pop();
        messenger.showSnackBar(
          const SnackBar(content: Text('Perubahan order tersimpan')),
        );
      }
      return;
    }
    setState(() => _menyimpan = true);
    try {
      final bayar = _pilihanBayar!;
      final o = await repo.buat(_draft, bayar: bayar);
      if (!mounted) return;
      // F02: cetak nota terima lalu label (bila printer tersambung).
      await alurCetakOrderBaru(context, ref, o.id);
      if (!mounted) return;
      context.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            'Order ${o.noNota} tersimpan'
            '${(bayar.bayar?.kembalianRp ?? 0) > 0 ? ' · kembalian ${formatRupiah(bayar.bayar!.kembalianRp)}' : ''}',
          ),
          // Hilang sendiri setelah 5 detik walau punya tombol LIHAT.
          persist: false,
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'LIHAT',
            onPressed: () => router.push('/pesanan/${o.id}'),
          ),
        ),
      );
    } on GalatValidasi catch (e) {
      if (mounted) {
        setState(() => _menyimpan = false);
        tampilkanPesan(context, e.pesan, galat: true);
      }
    }
  }

  // ------------------------------------------------------------------ UI

  static const _judul = [
    'Pilih pelanggan',
    'Kelas & layanan',
    'Kondisi cucian',
    'Pratinjau',
    'Pembayaran',
  ];

  @override
  Widget build(BuildContext context) {
    if (_ubah && !_siap) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final nomor = _langkah - _langkahAwal + 1;
    final jumlah = _ubah ? 3 : 5;
    return PopScope(
      canPop: _langkah == _langkahAwal,
      onPopInvokedWithResult: (sudah, _) {
        if (!sudah) _ke(_langkah - 1);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            '${_ubah ? 'Ubah order' : 'Order baru'} $nomor/$jumlah · '
            '${_judul[_langkah]}',
          ),
        ),
        body: SafeArea(
          child: switch (_langkah) {
            0 => _langkahPelanggan(),
            1 => _langkahLayanan(),
            2 => _langkahKondisi(),
            3 => _langkahPratinjau(),
            _ => _langkahBayar(),
          },
        ),
      ),
    );
  }
}

/// US-607 KP1: jumlah siklus, no. antrian, estimasi mulai cuci, estimasi
/// selesai (+ estimasi manual P-06).
class _KartuAntrian extends StatelessWidget {
  const _KartuAntrian({
    required this.p,
    required this.ubah,
    required this.manual,
    required this.onUbahEstimasi,
    required this.onHapusManual,
  });

  final Pratinjau p;
  final bool ubah;
  final DateTime? manual;
  final VoidCallback? onUbahEstimasi;
  final VoidCallback onHapusManual;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final a = p.antrian;
    final estimasi = manual ?? p.estimasi;
    Widget info(String label, String nilai, String kunci) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text(nilai, key: ValueKey('order_baru.$kunci')),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (p.pakaiMesin) ...[
              info(
                'Berat masuk mesin',
                formatBerat(p.beratMesinG),
                'berat_mesin',
              ),
              if (a.jumlahSiklusRencana > 0) ...[
                info(
                  'Jumlah siklus',
                  '${a.jumlahSiklusRencana}',
                  'jumlah_siklus',
                ),
                info(
                  'No. antrian',
                  a.noAntrian == null ? '-' : '${a.noAntrian}',
                  'no_antrian',
                ),
                if (a.mulaiCuci != null)
                  info(
                    'Estimasi mulai cuci',
                    formatWaktuRingkas(a.mulaiCuci!),
                    'mulai_cuci',
                  ),
              ] else if (a.sedangDicuci)
                info('Antrian', 'Sedang dicuci', 'no_antrian'),
            ] else
              Text(
                'Tidak masuk antrian mesin',
                key: const ValueKey('order_baru.tanpa_antrian'),
                style: t.textTheme.bodySmall,
              ),
            const Divider(height: 16),
            Text(
              ubah ? 'Estimasi terkini' : 'Estimasi selesai (di nota)',
              style: t.textTheme.labelLarge,
            ),
            Row(
              children: [
                Expanded(
                  child: Text(
                    formatWaktuRingkas(estimasi),
                    key: const ValueKey('order_baru.estimasi'),
                    style: t.textTheme.titleLarge,
                  ),
                ),
                if (onUbahEstimasi != null)
                  TextButton(
                    key: const ValueKey('order_baru.ubah_estimasi'),
                    onPressed: onUbahEstimasi,
                    child: const Text('Ubah'),
                  ),
              ],
            ),
            if (manual != null)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Diatur manual · estimasi sistem '
                      '${formatWaktuRingkas(p.estimasi)}',
                      style: t.textTheme.bodySmall,
                    ),
                  ),
                  TextButton(
                    key: const ValueKey('order_baru.hapus_manual'),
                    onPressed: onHapusManual,
                    child: const Text('Pakai sistem'),
                  ),
                ],
              )
            else if (ubah)
              Text(
                'Estimasi di nota tidak berubah (RB-09). Bila estimasi '
                'terkini lebih lambat, order ditandai Berisiko Terlambat.',
                style: t.textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}

class _BarBawah extends StatelessWidget {
  const _BarBawah({required this.tombol, this.tombolKedua, this.info});

  final Widget tombol;
  final Widget? tombolKedua;
  final String? info;

  @override
  Widget build(BuildContext context) => Material(
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          if (info != null)
            Expanded(
              child: Text(
                info!,
                key: const ValueKey('order_baru.total_berjalan'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
          else
            const Spacer(),
          if (tombolKedua != null) ...[tombolKedua!, const SizedBox(width: 8)],
          tombol,
        ],
      ),
    ),
  );
}

/// Dialog alasan wajib (US-505 ubah, US-506 batal). `null` bila dibatalkan.
Future<String?> mintaAlasan(
  BuildContext context, {
  required String judul,
  required String kunci,
  String? contoh,
  String tombol = 'Simpan',
}) {
  final c = TextEditingController();
  final form = GlobalKey<FormState>();
  return showDialog<String>(
    context: context,
    builder: (d) => AlertDialog(
      title: Text(judul),
      content: Form(
        key: form,
        child: TextFormField(
          key: ValueKey('$kunci.alasan'),
          controller: c,
          autofocus: true,
          maxLines: 2,
          decoration: InputDecoration(hintText: contoh),
          validator: AturanOrder.validasiAlasan,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(d),
          child: const Text('Kembali'),
        ),
        FilledButton(
          style: gayaTombolRingkas,
          key: ValueKey('$kunci.konfirmasi'),
          onPressed: () {
            if (form.currentState!.validate()) Navigator.pop(d, c.text.trim());
          },
          child: Text(tombol),
        ),
      ],
    ),
  );
}
