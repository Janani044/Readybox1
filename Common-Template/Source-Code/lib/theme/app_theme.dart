import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const navy = Color(0xFF0B1F3A);
  static const navyLight = Color(0xFF122B4E);
  static const teal = Color(0xFF0D9488);
  static const tealLight = Color(0xFF14B8A6);
  static const white = Color(0xFFFFFFFF);
  static const surfaceLight = Color(0xFFF4F7FA);
  static const seed = teal;

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: navy,
          secondary: teal,
          surface: white,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: surfaceLight,
        cardTheme: const CardThemeData(
          elevation: 0,
          color: white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: tealLight,
          secondary: teal,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0A1628),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
        ),
      );
}
