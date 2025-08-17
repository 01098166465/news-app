import 'package:flutter/material.dart';

class ThemingProvider with ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  bool isDark = false;
  void changeTheme(ThemeMode theme) {
    isDark = theme == ThemeMode.dark;
    notifyListeners();
  }
}
