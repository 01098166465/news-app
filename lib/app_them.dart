import 'package:flutter/material.dart';

class AppTheme {
  static const Color black = Color(0xFF171717);
  static const Color white = Color(0xFFFFFFFF);
  static const Color gray = Color(0xFFA0A0A0);
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,

    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: black),
      backgroundColor: white,
      centerTitle: true,
      titleTextStyle: TextStyle(color: black),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: black,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: black,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: black,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: black,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(
        color: gray,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: black,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: black),
      backgroundColor: black,
      centerTitle: true,
      titleTextStyle: TextStyle(color: black),
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(
        color: white,
        fontSize: 24,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        color: white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: white,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: gray,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
