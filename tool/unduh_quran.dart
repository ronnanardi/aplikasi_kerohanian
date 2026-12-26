import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final client = HttpClient();
  final hasil = [];

  for (var i = 1; i <= 114; i++) {
    final req = await client.getUrl(
      Uri.parse('https://equran.id/api/v2/surat/$i'),
    );
    final res = await req.close();
    if (res.statusCode != 200) {
      throw Exception('Surat $i gagal: ${res.statusCode}');
    }
    final data = jsonDecode(await res.transform(utf8.decoder).join())['data'];
    hasil.add({
      'nama': data['namaLatin'],
      'ayat': [
        for (final a in data['ayat'])
          {
            'no': a['nomorAyat'],
            'arab': a['teksArab'],
            'arti': a['teksIndonesia'],
          },
      ],
    });
    print('$i/114');
    await Future.delayed(const Duration(milliseconds: 300));
  }

  await File('assets/data/islam/quran.json').writeAsString(jsonEncode(hasil));
  client.close();
}