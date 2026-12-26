import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'shared/pages/doa_page.dart';
// import 'shared/pages/ayat_page.dart';
// import 'features/islam/zakat_page.dart';
// import 'features/kristen/persembahan_page.dart';
// import 'shared/pages/baca_page.dart';
// import 'features/islam/sholat_page.dart';
// import 'features/islam/kiblat_page.dart';
// import 'features/islam/jenazah_page.dart';
// import 'features/kristen/renungan_page.dart';

import 'app/beranda_page.dart';
import 'app/pilih_agama_page.dart';
import 'app/theme.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.prefs});
  final SharedPreferences prefs;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late String? agama = widget.prefs.getString('agama');

  void pilih(String? nilai) {
    setState(() => agama = nilai);
    if (nilai == null) {
      widget.prefs.remove('agama');
    } else {
      widget.prefs.setString('agama', nilai);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: tema(agama),
      home: agama == null
          ? PilihAgamaPage(onPilih: pilih)
          : BerandaPage(agama: agama!, onGanti: () => pilih(null)),
    );
  }
}