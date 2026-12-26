import 'package:material_ui/material_ui.dart';

class JenazahPage extends StatefulWidget {
  const JenazahPage({super.key});
  @override
  State<JenazahPage> createState() => _JenazahPageState();
}

class _JenazahPageState extends State<JenazahPage> {
  bool wanita = false;

  @override
  Widget build(BuildContext context) {
    final ha = wanita ? 'هَا' : 'هُ';
    final langkah = [
      (
        'Niat (makmum)',
        'أُصَلِّي عَلَى ${wanita ? 'هٰذِهِ الْمَيِّتَةِ' : 'هٰذَا الْمَيِّتِ'} أَرْبَعَ تَكْبِيرَاتٍ فَرْضَ الْكِفَايَةِ مَأْمُومًا لِلّٰهِ تَعَالَى'
      ),
      ('Takbir 1: baca Al-Fatihah', null),
      ('Takbir 2: shalawat', 'اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ'),
      (
        'Takbir 3: doa jenazah',
        'اللَّهُمَّ اغْفِرْ لَ$ha وَارْحَمْ$ha وَعَافِ${wanita ? 'هَا' : 'هِ'} وَاعْفُ عَنْ$ha'
      ),
      (
        'Takbir 4',
        'اللَّهُمَّ لَا تَحْرِمْنَا أَجْرَ$ha وَلَا تَفْتِنَّا بَعْدَ$ha وَاغْفِرْ لَنَا وَلَ$ha'
      ),
      ('Salam ke kanan dan kiri', null),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Sholat Jenazah')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: Text(wanita ? 'Jenazah perempuan' : 'Jenazah laki-laki'),
            value: wanita,
            onChanged: (v) => setState(() => wanita = v),
          ),
          Text('Imam berdiri sejajar ${wanita ? 'pinggang' : 'kepala'} jenazah.'),
          for (final (judul, arab) in langkah) ...[
            const SizedBox(height: 24),
            Text(judul),
            if (arab != null)
              Text(
                arab,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 26,
                  height: 2,
                ),
              ),
          ],
        ],
      ),
    );
  }
}