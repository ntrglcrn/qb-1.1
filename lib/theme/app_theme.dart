
import 'package:flutter/material.dart';

class AppTheme {
  static const Color bg = Color(0xFF19110B);
  static const Color card = Color(0xFF1E1712);
  static const Color accent = Color(0xFFFF3B30); // red button accent
  static const Color text = Color(0xFFEDEAE7);
  static const Color subtext = Color(0xFFB9B1AA);

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        surface: card,
        background: bg,
      ),
      scaffoldBackgroundColor: bg,
      textTheme: base.textTheme.apply(
        bodyColor: text,
        displayColor: text,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: card,
        contentTextStyle: TextStyle(color: text),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
