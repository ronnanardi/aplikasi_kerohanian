import 'dart:convert';
import 'dart:io';

List<List<String>> bacaCsv(String s, String pemisah) {
  final baris = <List<String>>[];
  var kolom = <String>[];
  final isi = StringBuffer();
  var kutip = false;
  for (var i = 0; i < s.length; i++) {
    final c = s[i];
    if (c == '"') {
      if (kutip && i + 1 < s.length && s[i + 1] == '"') {
        isi.write('"');
        i++;
      } else {
        kutip = !kutip;
      }
    } else if (!kutip && (c == pemisah || c == '\n')) {
      kolom.add(isi.toString().trim());
      isi.clear();
      if (c == '\n') {
        baris.add(kolom);
        kolom = [];
      }
    } else {
      isi.write(c);
    }
  }
  if (isi.isNotEmpty || kolom.isNotEmpty) {
    baris.add(kolom..add(isi.toString().trim()));
  }
  return baris;
}

const kitab = [
  'Kejadian', 'Keluaran', 'Imamat', 'Bilangan', 'Ulangan', 'Yosua',
  'Hakim-Hakim', 'Rut', '1 Samuel', '2 Samuel', '1 Raja-Raja', '2 Raja-Raja',
  '1 Tawarikh', '2 Tawarikh', 'Ezra', 'Nehemia', 'Ester', 'Ayub', 'Mazmur',
  'Amsal', 'Pengkhotbah', 'Kidung Agung', 'Yesaya', 'Yeremia', 'Ratapan',
  'Yehezkiel', 'Daniel', 'Hosea', 'Yoel', 'Amos', 'Obaja', 'Yunus', 'Mikha',
  'Nahum', 'Habakuk', 'Zefanya', 'Hagai', 'Zakharia', 'Maleakhi', 'Matius',
  'Markus', 'Lukas', 'Yohanes', 'Kisah Para Rasul', 'Roma', '1 Korintus',
  '2 Korintus', 'Galatia', 'Efesus', 'Filipi', 'Kolose', '1 Tesalonika',
  '2 Tesalonika', '1 Timotius', '2 Timotius', 'Titus', 'Filemon', 'Ibrani',
  'Yakobus', '1 Petrus', '2 Petrus', '1 Yohanes', '2 Yohanes', '3 Yohanes',
  'Yudas', 'Wahyu',
];

String bersihkan(String s) => s
    .replaceAll(RegExp(r'<[^>]*>'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

Future<void> main() async {
  final teks = (await File('tool/ayt.csv').readAsString())
      .replaceFirst('\uFEFF', '');
  final header = teks.split('\n').first;
  final pemisah = header.contains('\t')
      ? '\t'
      : header.contains(';')
          ? ';'
          : ',';
  final data = bacaCsv(teks, pemisah);
  final nama = data.first.map((e) => e.toLowerCase()).toList();
  int kol(String k) => nama.indexOf(k);

  final pasal = <String, List<Map<String, dynamic>>>{};
  for (final r in data.skip(1)) {
    if (r.length < nama.length) continue;
    final namaKitab = kitab[int.parse(r[kol('book')]) - 1];
    final kunci = '$namaKitab ${r[kol('chapter')]}';
    pasal.putIfAbsent(kunci, () => []).add({
      'no': int.parse(r[kol('verse')]),
      'arti': bersihkan(r[kol('text')]),
    });
  }

  final hasil = [
    for (final e in pasal.entries) {'nama': e.key, 'ayat': e.value},
  ];
  await File('assets/data/kristen/alkitab.json')
      .writeAsString(jsonEncode(hasil));
  stdout.writeln('${hasil.length} pasal'); // Alkitab lengkap: 1189
}