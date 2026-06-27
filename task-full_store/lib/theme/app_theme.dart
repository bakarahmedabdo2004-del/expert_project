import 'package:flutter/material.dart';

class AppTheme {
  // ─── Brand (theme-independent) ────────────────────────────────
  static const Color primary      = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEFF6FF);
  static const Color accent       = Color(0xFF3B82F6);
  static const Color success      = Color(0xFF22C55E);

  // ─── Light tokens ─────────────────────────────────────────────
  static const Color textDark  = Color(0xFF111827);
  static const Color textMid   = Color(0xFF6B7280);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color border    = Color(0xFFE5E7EB);
  static const Color bg        = Color(0xFFF9FAFB);
  static const Color cardBg    = Color(0xFFFFFFFF);

  // ─── Dark tokens ──────────────────────────────────────────────
  static const Color darkBg            = Color(0xFF0F172A);
  static const Color darkCard          = Color(0xFF1E293B);
  static const Color darkBorder        = Color(0xFF334155);
  static const Color darkTextPrimary   = Color(0xFFF1F5F9);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
  static const Color darkPrimaryLight  = Color(0xFF1E3A5F);

  // ─── Light Theme ──────────────────────────────────────────────
  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        // Light Theme
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary, brightness: Brightness.light).copyWith(
          surface: cardBg,
          onSurface: textDark,
          onSurfaceVariant: textMid,
          outline: border,
        ),
          scaffoldBackgroundColor: bg,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          backgroundColor: cardBg,
          elevation: 0,
          scrolledUnderElevation: 1,
          centerTitle: true,
          titleTextStyle: TextStyle(
              color: textDark,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins'),
          iconTheme: IconThemeData(color: textDark),
        ),
        cardTheme: CardThemeData(
          color: cardBg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: border),
          ),
        ),
        dividerColor: border,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF3F4F6),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primary, width: 1.5)),
          hintStyle: const TextStyle(color: textLight, fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          prefixIconColor: textLight,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? primary : Colors.white,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? primary.withValues(alpha: 0.5)
                : Colors.grey.shade300,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: cardBg,
          selectedItemColor: primary,
          unselectedItemColor: textMid,
          elevation: 8,
        ),
      );

  // ─── Dark Theme ───────────────────────────────────────────────
  static ThemeData get darkTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary, brightness: Brightness.dark).copyWith(
          surface: darkCard,
          onSurface: darkTextPrimary,
          onSurfaceVariant: darkTextSecondary,
          outline: darkBorder,
        ),
        scaffoldBackgroundColor: darkBg,
        fontFamily: 'Poppins',
        appBarTheme: const AppBarTheme(
          backgroundColor: darkCard,
          elevation: 0,
          scrolledUnderElevation: 1,
          centerTitle: true,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: TextStyle(
              color: darkTextPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins'),
          iconTheme: IconThemeData(color: darkTextPrimary),
        ),
        cardTheme: CardThemeData(
          color: darkCard,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: darkBorder),
          ),
        ),
        dividerColor: darkBorder,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: darkCard,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primary, width: 1.5)),
          hintStyle:
              const TextStyle(color: darkTextSecondary, fontSize: 14),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          prefixIconColor: darkTextSecondary,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected) ? primary : Colors.white,
          ),
          trackColor: WidgetStateProperty.resolveWith(
            (s) => s.contains(WidgetState.selected)
                ? primary.withValues(alpha: 0.5)
                : Colors.grey.shade700,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: darkCard,
          selectedItemColor: primary,
          unselectedItemColor: darkTextSecondary,
          elevation: 8,
        ),
        dialogTheme: const DialogThemeData(
          backgroundColor: darkCard,
          surfaceTintColor: Colors.transparent,
        ),
        bottomSheetTheme: const BottomSheetThemeData(
          backgroundColor: darkCard,
          surfaceTintColor: Colors.transparent,
        ),
      );
}