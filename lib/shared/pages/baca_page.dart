import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class BacaPage extends StatefulWidget {
  const BacaPage({super.key, required this.judul, required this.path});
  final String judul, path;

  @override
  State<BacaPage> createState() => _BacaPageState();
}

class _BacaPageState extends State<BacaPage> {
  late final Future<List<dynamic>> data = rootBundle
      .loadString(widget.path)
      .then((s) => jsonDecode(s) as List<dynamic>);
  String cari = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.judul)),
      body: FutureBuilder<List<dynamic>>(
        future: data,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!
              .where((e) => e['nama'].toLowerCase().contains(cari))
              .toList();
          return Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Cari',
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (v) => setState(() => cari = v.toLowerCase()),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, i) => ListTile(
                    title: Text(list[i]['nama']),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => IsiPage(bab: list[i]),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class IsiPage extends StatelessWidget {
  const IsiPage({super.key, required this.bab});
  final Map<String, dynamic> bab;

  @override
  Widget build(BuildContext context) {
    final ayat = bab['ayat'] as List;
    return Scaffold(
      appBar: AppBar(title: Text(bab['nama'])),
      body: ListView.builder(
        itemCount: ayat.length,
        itemBuilder: (context, i) => ListTile(
          leading: Text('${ayat[i]['no']}'),
          title: ayat[i]['arab'] == null
              ? Text(ayat[i]['arti'])
              : Text(
                  ayat[i]['arab'],
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 28,
                    height: 2,
                  ),
                ),
          subtitle: ayat[i]['arab'] == null ? null : Text(ayat[i]['arti']),
        ),
      ),
    );
  }
}