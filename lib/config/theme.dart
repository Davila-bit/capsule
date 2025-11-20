import 'package:flutter/material.dart';

class CatppuccinMocha {
  static const Color rosewater = Color(0xFFF5E0DC);
  static const Color flamingo = Color(0xFFF2CDCD);
  static const Color pink = Color(0xFFF5C2E7);
  static const Color mauve = Color(0xFFCBA6F7);
  static const Color red = Color(0xFFF38BA8);
  static const Color maroon = Color(0xFFEBA0AC);
  static const Color peach = Color(0xFFFAB387);
  static const Color yellow = Color(0xFFF9E2AF);
  static const Color green = Color(0xFFA6E3A1);
  static const Color teal = Color(0xFF94E2D5);
  static const Color sky = Color(0xFF89DCEB);
  static const Color sapphire = Color(0xFF74C7EC);
  static const Color blue = Color(0xFF89B4FA);
  static const Color lavender = Color(0xFFB4BEFE);
  static const Color text = Color(0xFFCDD6F4);
  static const Color subtext1 = Color(0xFFBAC2DE);
  static const Color subtext0 = Color(0xFFA6ADC8);
  static const Color overlay2 = Color(0xFF9399B2);
  static const Color overlay1 = Color(0xFF7F849C);
  static const Color overlay0 = Color(0xFF6C7086);
  static const Color surface2 = Color(0xFF585B70);
  static const Color surface1 = Color(0xFF45475A);
  static const Color surface0 = Color(0xFF313244);
  static const Color base = Color(0xFF1E1E2E);
  static const Color mantle = Color(0xFF181825);
  static const Color crust = Color(0xFF11111B);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: CatppuccinMocha.base,
      colorScheme: ColorScheme.dark(
        primary: CatppuccinMocha.mauve,
        secondary: CatppuccinMocha.pink,
        surface: CatppuccinMocha.surface0,
        error: CatppuccinMocha.red,
        onPrimary: CatppuccinMocha.crust,
        onSecondary: CatppuccinMocha.crust,
        onSurface: CatppuccinMocha.text,
        onError: CatppuccinMocha.crust,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: CatppuccinMocha.mantle,
        foregroundColor: CatppuccinMocha.text,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: CatppuccinMocha.surface0,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: CatppuccinMocha.surface0,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: CatppuccinMocha.surface2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: CatppuccinMocha.surface2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: CatppuccinMocha.mauve, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: CatppuccinMocha.red),
        ),
        labelStyle: TextStyle(color: CatppuccinMocha.subtext1),
        hintStyle: TextStyle(color: CatppuccinMocha.overlay0),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: CatppuccinMocha.mauve,
          foregroundColor: CatppuccinMocha.crust,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: CatppuccinMocha.text),
        bodyMedium: TextStyle(color: CatppuccinMocha.text),
        bodySmall: TextStyle(color: CatppuccinMocha.subtext1),
        titleLarge: TextStyle(color: CatppuccinMocha.text),
        titleMedium: TextStyle(color: CatppuccinMocha.text),
        titleSmall: TextStyle(color: CatppuccinMocha.text),
      ),
      iconTheme: const IconThemeData(
        color: CatppuccinMocha.text,
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: CatppuccinMocha.mantle,
      ),
    );
  }
}
