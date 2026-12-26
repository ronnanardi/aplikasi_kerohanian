import 'package:material_ui/material_ui.dart';
import '../../shared/pages/riwayat_page.dart';
import '../../shared/widgets/angka.dart';

class PersembahanPage extends StatefulWidget {
  const PersembahanPage({super.key});
  @override
  State<PersembahanPage> createState() => _PersembahanPageState();
}

class _PersembahanPageState extends State<PersembahanPage> {
  final gaji = TextEditingController();
  final persen = TextEditingController(text: '10');

  void ubah() => setState(() {});

  @override
  void dispose() {
    gaji.dispose();
    persen.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = (angka(gaji) * angka(persen) + 99) ~/ 100;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Persembahan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const RiwayatPage(kunci: 'riwayat_persembahan'),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          inputAngka(gaji, 'Penghasilan per bulan', ubah),
          inputAngka(persen, 'Persentase (%)', ubah),
          const SizedBox(height: 24),
          Text('Persembahan: ${rupiah(hasil)}'),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: hasil == 0
                ? null
                : () async {
                    await simpanRiwayat(
                      'riwayat_persembahan',
                      'Persembahan',
                      hasil,
                    );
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