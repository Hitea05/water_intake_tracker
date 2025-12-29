import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeData get currentTheme {
    return _isDarkMode ? dark : light;
  }

  ThemeData dark = ThemeData(
    brightness: .dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue.shade900,
      brightness: .dark,
    ),
  );

  ThemeData light = ThemeData(
    brightness: .light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.lightBlue,
      brightness: .light,
    ),
  );
}
