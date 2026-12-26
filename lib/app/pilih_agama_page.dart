import 'package:material_ui/material_ui.dart';

class PilihAgamaPage extends StatelessWidget {
  const PilihAgamaPage({super.key, required this.onPilih});
  final ValueChanged<String> onPilih;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pilih Agama')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (nama, ikon) in [
              ('Islam', Icons.mosque),
              ('Kristen', Icons.church),
            ])
              Padding(
                padding: const EdgeInsets.all(8),
                child: FilledButton.icon(
                  onPressed: () => onPilih(nama),
                  icon: Icon(ikon),
                  label: Text(nama),
                ),
              ),
          ],
        ),
      ),
    );
  }
}