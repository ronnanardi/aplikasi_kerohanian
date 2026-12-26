import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/angka.dart';

Future<void> simpanRiwayat(String kunci, String ket, int nominal) async {
  final p = await SharedPreferences.getInstance();
  final list = p.getStringList(kunci) ?? [];
  final tanggal = DateTime.now().toIso8601String().substring(0, 10);
  list.insert(
    0,
    jsonEncode({'tanggal': tanggal, 'ket': ket, 'nominal': nominal}),
  );
  await p.setStringList(kunci, list);
}

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key, required this.kunci});
  final String kunci;

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  SharedPreferences? prefs;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => prefs = p);
    });
  }

  @override
  Widget build(BuildContext context) {
    final list = prefs?.getStringList(widget.kunci) ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: list.isEmpty
          ? const Center(child: Text('Belum ada catatan'))
          : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, i) {
                final r = jsonDecode(list[i]);
                return ListTile(
                  title: Text(rupiah(r['nominal'])),
                  subtitle: Text('${r['ket']} • ${r['tanggal']}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      list.removeAt(i);
                      await prefs!.setStringList(widget.kunci, list);
                      if (mounted) setState(() {});
                    },
                  ),
                );
              },
            ),
    );
  }
}