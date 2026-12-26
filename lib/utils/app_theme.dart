import 'package:material_ui/material_ui.dart';

class PaperoniColors {
  static const Color parchment = Color(0xFFF4EBD8);
  static const Color agedPaper = Color(0xFFE8D9BB);
  static const Color antiqueGold = Color(0xFFB58B58);
  static const Color walnutInk = Color(0xFF765438);
  static const Color manuscriptInk = Color(0xFF493323);
  static const Color fadedVellum = Color(0xFFD7C4A2);
}

class PaperoniTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      colorScheme: ColorScheme.fromSeed(
        seedColor: PaperoniColors.antiqueGold,
        brightness: Brightness.light,
        surface: PaperoniColors.parchment,
      ),

      scaffoldBackgroundColor: PaperoniColors.parchment,

      appBarTheme: const AppBarTheme(
        backgroundColor: PaperoniColors.parchment,
        foregroundColor: PaperoniColors.manuscriptInk,
        elevation: 0,
        centerTitle: true,
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: PaperoniColors.agedPaper,
        indicatorColor: PaperoniColors.fadedVellum,
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(color: PaperoniColors.manuscriptInk),
        ),
      ),

      dividerTheme: const DividerThemeData(
        color: PaperoniColors.fadedVellum,
        thickness: 1.5,
      ),
    );
  }
}
