import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class RenunganPage extends StatelessWidget {
  const RenunganPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Renungan')),
      body: FutureBuilder<String>(
        future: rootBundle.loadString('assets/data/kristen/renungan.json'),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('${snap.error}'));
          if (!snap.hasData) return const SizedBox();
          final list = jsonDecode(snap.data!) as List;
          return ListView(
            children: [
              for (final r in list)
                ExpansionTile(
                  title: Text(r['judul']),
                  subtitle: Text(r['sumber']),
                  childrenPadding: const EdgeInsets.all(16),
                  children: [Text(r['isi'])],
                ),
            ],
          );
        },
      ),
    );
  }
}