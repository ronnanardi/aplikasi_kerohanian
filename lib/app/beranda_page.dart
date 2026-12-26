import 'package:material_ui/material_ui.dart';
import '../features/islam/jenazah_page.dart';
import '../features/islam/kiblat_page.dart';
import '../features/islam/sholat_page.dart';
import '../features/islam/zakat_page.dart';
import '../features/kristen/persembahan_page.dart';
import '../features/kristen/renungan_page.dart';
import '../shared/pages/ayat_page.dart';
import '../shared/pages/baca_page.dart';
import '../shared/pages/doa_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key, required this.agama, required this.onGanti});
  final String agama;
  final VoidCallback onGanti;

  @override
  Widget build(BuildContext context) {
    final menu = <(String, IconData, Widget)>[
      ('Ayat Harian', Icons.wb_sunny, AyatPage(agama: agama)),
      ('Doa', Icons.favorite, DoaPage(agama: agama)),
      if (agama == 'Islam') ...[
        (
          'Al-Qur\'an',
          Icons.menu_book,
          const BacaPage(
            judul: 'Al-Qur\'an',
            path: 'assets/data/islam/quran.json',
          ),
        ),
        ('Jadwal Sholat', Icons.schedule, const SholatPage()),
        ('Kiblat', Icons.explore, const KiblatPage()),
        ('Zakat', Icons.calculate, const ZakatPage()),
        ('Sholat Jenazah', Icons.list_alt, const JenazahPage()),
      ] else ...[
        (
          'Alkitab',
          Icons.menu_book,
          const BacaPage(
            judul: 'Alkitab',
            path: 'assets/data/kristen/alkitab.json',
          ),
        ),
        ('Renungan', Icons.auto_stories, const RenunganPage()),
        ('Persembahan', Icons.volunteer_activism, const PersembahanPage()),
      ],
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Beranda $agama'),
        actions: [
          IconButton(
            tooltip: 'Ganti agama',
            icon: const Icon(Icons.swap_horiz),
            onPressed: onGanti,
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(12),
        childAspectRatio: 1.3,
        children: [
          for (final (nama, ikon, halaman) in menu)
            Card(
              child: InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => halaman),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(ikon, size: 40),
                    const SizedBox(height: 8),
                    Text(nama),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            agama == 'Islam'
                ? 'Sumber: Kemenag RI via EQuran.id'
                : 'Alkitab: AYT © YLSA',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}