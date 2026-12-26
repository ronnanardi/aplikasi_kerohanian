import 'package:adhan/adhan.dart';
import 'package:material_ui/material_ui.dart';
import '../../shared/services/lokasi.dart';

class SholatPage extends StatelessWidget {
  const SholatPage({super.key});

  String jam(DateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jadwal Sholat')),
      body: FutureBuilder(
        future: ambilLokasi(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final (lat, lng, dariGps) = snap.data!;
          final params = CalculationMethod.singapore.getParameters();
          params.madhab = Madhab.shafi;
          final p = PrayerTimes.today(Coordinates(lat, lng), params);
          return ListView(
            children: [
              ListTile(
                title: Text(dariGps ? 'Lokasi GPS' : 'GPS gagal, pakai Sidoarjo'),
                subtitle: Text(
                  '${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}',
                ),
              ),
              for (final (nama, waktu) in [
                ('Subuh', p.fajr),
                ('Terbit', p.sunrise),
                ('Dzuhur', p.dhuhr),
                ('Ashar', p.asr),
                ('Maghrib', p.maghrib),
                ('Isya', p.isha),
              ])
                ListTile(title: Text(nama), trailing: Text(jam(waktu))),
            ],
          );
        },
      ),
    );
  }
}