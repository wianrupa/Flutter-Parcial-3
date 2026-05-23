import 'package:flutter/material.dart';

const List<Color> _colorThemes = [
  Color(0xFF2E3440),
  Color(0xFF3B4252),
  Color(0xFF81A1C1),
  Color(0xFF8FBCBB),
  Color(0xFFD8DEE9),
  Colors.black,
  Color(0xFF757575),
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 2})
    : assert(
        selectedColor >= 0 && selectedColor < _colorThemes.length,
        'El color debe estar entre 0 y ${_colorThemes.length - 1}',
      );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _colorThemes[selectedColor],
      brightness: selectedColor == 0 || selectedColor == 1 || selectedColor == 6
          ? Brightness.dark
          : Brightness.light,
    );
  }
}
