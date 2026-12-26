import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class DoaPage extends StatefulWidget {
  const DoaPage({super.key, required this.agama});
  final String agama;

  @override
  State<DoaPage> createState() => _DoaPageState();
}

class _DoaPageState extends State<DoaPage> {
  late final Future<List<dynamic>> data = muat();

  Future<List<dynamic>> muat() async {
    final path = 'assets/data/${widget.agama.toLowerCase()}/doa.json';
    return jsonDecode(await rootBundle.loadString(path)) as List<dynamic>;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doa')),
      body: FutureBuilder<List<dynamic>>(
        future: data,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            children: [
              for (final doa in snapshot.data!)
                ExpansionTile(
                  title: Text(doa['judul']),
                  childrenPadding: const EdgeInsets.all(16),
                  children: [
                    if (doa['arab'] != null)
                      Text(
                        doa['arab'],
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 28,
                          height: 2,
                        ),
                      ),
                    if (doa['latin'] != null) Text(doa['latin']),
                    Text(doa['arti']),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}