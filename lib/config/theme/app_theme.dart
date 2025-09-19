import 'package:double_v_partners_app/config/constants/theme_constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData getTheme({
    required bool isDark,
    Color primaryColor = Colors.deepPurple,
    Color secondaryColor = Colors.green,
  }) {
    final colorTheme = ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: isDark ? Brightness.dark : Brightness.light,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorTheme,
      fontFamily: GoogleFonts.nunito().fontFamily,
      brightness: isDark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: isDark ? Colors.grey.shade900 : Colors.white,
      appBarTheme: AppBarTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom:
                appBorderRadius.bottomLeft, // 🔹 Ajusta el radio de redondeo
          ),
        ),
        scrolledUnderElevation: 0.0,
        centerTitle: true,
        backgroundColor: isDark
            ? Color.alphaBlend(
                colorTheme.surface.withOpacity(0.85),
                colorTheme.primary,
              )
            : colorTheme.primary,
        foregroundColor: Colors.white,
        toolbarHeight: 64,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isDark ? Colors.grey.shade800 : Colors.white,
      ),
      bottomAppBarTheme: BottomAppBarTheme(
        elevation: 0,
        shadowColor: colorTheme.primary.withOpacity(0.2),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark
            ? Color.alphaBlend(
                Colors.black.withOpacity(0.15),
                Colors.grey.shade900,
              )
            : Colors.grey.shade200,
        selectedLabelStyle: TextStyle(
          color: secondaryColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          color: isDark ? Colors.grey.shade200 : Colors.grey.shade800,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: const CardThemeData(clipBehavior: Clip.hardEdge, elevation: 2),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colorTheme.primary,
        actionBackgroundColor: isDark
            ? Colors.black.withOpacity(0.1)
            : Colors.white.withOpacity(0.1),
        actionTextColor: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
        contentTextStyle: TextStyle(
          color: isDark ? Colors.grey.shade800 : Colors.grey.shade100,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      chipTheme: ChipThemeData(
        labelPadding: EdgeInsets.symmetric(horizontal: 8),
        padding: EdgeInsets.symmetric(horizontal: 4),
        shape: RoundedRectangleBorder(borderRadius: appBorderRadius),
      ),
    );
  }
}
