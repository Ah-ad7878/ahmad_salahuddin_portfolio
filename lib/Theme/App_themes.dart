import 'dart:ui';

import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppThemes {
  static const Color background = Color(0xFFF6F5F0);
  static const Color primaryText = Color(0xFF181A19);
  static const Color secondaryText = Color(0xFF5C605E);
  static const Color forestGreen = Color(0xFF224038);
  static const Color archSage = Color(0xFFD8E2DF);
  static const Color borderSubtle = Color(0xFFC8C7C0);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.light(
        surface: background,
        primary: primaryText,
        secondary: forestGreen,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme().apply(
        bodyColor: primaryText,
        displayColor: primaryText,
      ),
    );
  }
}
