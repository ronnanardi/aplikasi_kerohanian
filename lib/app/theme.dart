import 'package:material_ui/material_ui.dart';

ThemeData tema(String? agama) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: agama == 'Kristen' ? Colors.indigo : Colors.teal,
      ),
    );