import 'package:material_ui/material_ui.dart';
import '../../shared/pages/riwayat_page.dart';
import '../../shared/widgets/angka.dart';

class ZakatPage extends StatefulWidget {
  const ZakatPage({super.key});
  @override
  State<ZakatPage> createState() => _ZakatPageState();
}

class _ZakatPageState extends State<ZakatPage> {
  String jenis = 'Penghasilan';
  final nilai = TextEditingController();
  final untung = TextEditingController();
  final piutang = TextEditingController();
  final utang = TextEditingController();
  final harga = TextEditingController();

  void ubah() => setState(() {});

  @override
  void dispose() {
    for (final c in [nilai, untung, piutang, utang, harga]) {
      c.dispose();
    }
    super.dispose();
  }

  int? nominal() {
    final n = angka(nilai), h = angka(harga);
    if (h == 0) return null;

    if (jenis == 'Perdagangan') {
      final total = n + angka(untung) + angka(piutang) - angka(utang);
      return total >= 85 * h ? (total * 25 + 999) ~/ 1000 : 0;
    }
    if (n == 0) return null;
    if (jenis == 'Fitrah') return (n * h * 5 + 1) ~/ 2;

    final wajib = switch (jenis) {
      'Penghasilan' => n * 12 >= 85 * h,
      'Maal' => n >= 85 * h,
      'Emas' => n >= 85,
      _ => n >= 595, // perak
    };
    if (!wajib) return 0;
    final total = (jenis == 'Emas' || jenis == 'Perak') ? n * h : n;
    return (total * 25 + 999) ~/ 1000;
  }

  @override
  Widget build(BuildContext context) {
    final z = nominal();
    final labelNilai = switch (jenis) {
      'Penghasilan' => 'Penghasilan per bulan',
      'Maal' => 'Harta bersih (sudah 1 tahun)',
      'Emas' => 'Berat emas (gram)',
      'Perak' => 'Berat perak (gram)',
      'Perdagangan' => 'Modal lancar',
      _ => 'Jumlah jiwa',
    };
    final labelHarga = switch (jenis) {
      'Fitrah' => 'Harga beras per kg',
      'Perak' => 'Harga perak per gram',
      _ => 'Harga emas per gram',
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Zakat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const RiwayatPage(kunci: 'riwayat_zakat'),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButton<String>(
            value: jenis,
            isExpanded: true,
            items: [
              for (final j in [
                'Penghasilan',
                'Maal',
                'Emas',
                'Perak',
                'Perdagangan',
                'Fitrah',
              ])
                DropdownMenuItem(value: j, child: Text(j)),
            ],
            onChanged: (v) {
              for (final c in [nilai, untung, piutang, utang, harga]) {
                c.clear();
              }
              setState(() => jenis = v!);
            },
          ),
          inputAngka(nilai, labelNilai, ubah),
          if (jenis == 'Perdagangan') ...[
            inputAngka(untung, 'Keuntungan', ubah),
            inputAngka(piutang, 'Piutang lancar', ubah),
            inputAngka(utang, 'Utang jatuh tempo', ubah),
          ],
          inputAngka(harga, labelHarga, ubah),
          const SizedBox(height: 24),
          Text(
            z == null
                ? 'Lengkapi data'
                : z == 0
                    ? 'Belum mencapai nisab'
                    : 'Zakat: ${rupiah(z)}',
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: z == null || z == 0
                ? null
                : () async {
                    await simpanRiwayat('riwayat_zakat', jenis, z);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Tersimpan')),
                    );
                  },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}