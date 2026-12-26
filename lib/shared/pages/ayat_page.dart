import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AyatPage extends StatefulWidget {
  const AyatPage({super.key, required this.agama});
  final String agama;

  @override
  State<AyatPage> createState() => _AyatPageState();
}

class _AyatPageState extends State<AyatPage> {
  late final Future<Map<String, dynamic>> data = muat();

  Future<Map<String, dynamic>> muat() async {
    final path = 'assets/data/${widget.agama.toLowerCase()}/ayat.json';
    final list = jsonDecode(await rootBundle.loadString(path)) as List;
    final now = DateTime.now();
    final hari = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(now.year))
        .inDays;
    return list[hari % list.length] as Map<String, dynamic>;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ayat Harian')),
      body: FutureBuilder<Map<String, dynamic>>(
        future: data,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Gagal memuat: ${snapshot.error}'));
          }
          final ayat = snapshot.data;
          if (ayat == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (ayat['arab'] != null)
                Text(
                  ayat['arab'],
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: 'Amiri',
                    fontSize: 32,
                    height: 2,
                  ),
                ),
              const SizedBox(height: 16),
              Text(ayat['arti']),
              const SizedBox(height: 8),
              Text(ayat['sumber']),
            ],
          );
        },
      ),
    );
  }
}