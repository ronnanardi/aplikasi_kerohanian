import 'package:geolocator/geolocator.dart';

Future<(double, double, bool)> ambilLokasi() async {
  try {
    var izin = await Geolocator.checkPermission();
    if (izin == LocationPermission.denied) {
      izin = await Geolocator.requestPermission();
    }
    final p = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        timeLimit: Duration(seconds: 10),
      ),
    );
    return (p.latitude, p.longitude, true);
  } catch (_) {
    return (-7.4478, 112.7183, false); // cadangan: Sidoarjo
  }
}