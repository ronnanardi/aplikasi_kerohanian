import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

int angka(TextEditingController c) =>
    int.tryParse(c.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;

String titik(String s) =>
    s.replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), '.');

String rupiah(int n) => 'Rp ${titik(n.toString())}';

class PemisahRibuan extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue lama,
    TextEditingValue baru,
  ) {
    final teks = titik(baru.text.replaceAll(RegExp(r'[^0-9]'), ''));
    return TextEditingValue(
      text: teks,
      selection: TextSelection.collapsed(offset: teks.length),
    );
  }
}

Widget inputAngka(TextEditingController c, String label, VoidCallback ubah) =>
    TextField(
      controller: c,
      keyboardType: TextInputType.number,
      inputFormatters: [PemisahRibuan()],
      decoration: InputDecoration(labelText: label),
      onChanged: (_) => ubah(),
    );