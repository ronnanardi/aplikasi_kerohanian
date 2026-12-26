import 'dart:math';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

double sudutKiblat(double lat, double lng) {
  const rad = pi / 180;
  final dLng = (39.8262 - lng) * rad;
  final y = sin(dLng);
  final x = cos(lat * rad) * tan(21.4225 * rad) - sin(lat * rad) * cos(dLng);
  return (atan2(y, x) / rad + 360) % 360;
}

class KiblatPage extends StatefulWidget {
  const KiblatPage({super.key});
  @override
  State<KiblatPage> createState() => _KiblatPageState();
}

class _KiblatPageState extends State<KiblatPage> {
  late final Future<double> kiblat = hitung();
  final kompas = FlutterCompass.events;
  bool sudahPas = false;

  Future<double> hitung() async {
    try {
      var izin = await Geolocator.checkPermission();
      if (izin == LocationPermission.denied) {
        izin = await Geolocator.requestPermission();
      }
      final p = await Geolocator.getCurrentPosition();
      return sudutKiblat(p.latitude, p.longitude);
    } catch (_) {
      return sudutKiblat(-7.4478, 112.7183); // lokasi cadangan
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arah Kiblat')),
      body: FutureBuilder<double>(
        future: kiblat,
        builder: (context, snap) {
          final k = snap.data;
          if (k == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return StreamBuilder<CompassEvent>(
            stream: kompas,
            builder: (context, event) {
              final arah = event.data?.heading;
              if (arah == null) {
                return Center(
                  child: Text(
                    'Kompas tidak tersedia.\nKiblat: ${k.toStringAsFixed(1)}° dari utara',
                    textAlign: TextAlign.center,
                  ),
                );
              }
              final selisih = ((k - arah + 540) % 360 - 180).abs();
              final pas = selisih <= 2;
              if (pas && !sudahPas) HapticFeedback.vibrate();
              sudahPas = pas;
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Transform.rotate(
                      angle: (k - arah) * pi / 180,
                      child: Icon(
                        Icons.navigation,
                        size: 200,
                        color: pas ? Colors.green : Colors.grey,
                      ),
                    ),
                    Text('Kiblat ${k.toStringAsFixed(1)}°'),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}