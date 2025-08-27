import 'package:flutter/material.dart';

class ThemingProvider with ChangeNotifier {
  ThemeMode themeMode = ThemeMode.dark;
  bool isDark = false;
  void changeTheme(ThemeMode theme) {
    isDark = theme == ThemeMode.dark;
    notifyListeners();
  }

  String languageCode = "ar";

  void changeLanguage(String language) {
    if (languageCode == language) return;
    languageCode = language;
    notifyListeners();
  }
}
