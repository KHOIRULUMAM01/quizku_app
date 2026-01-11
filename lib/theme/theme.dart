import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // --- 1. PALET WARNA ---
  static const Color primaryColor = Color(0xFF6C6EFF);
  static const Color secondaryColor = Color(0xFF32CD32);
  static const Color backgroundColor = Color(0xFFF8F9FC);
  static const Color cardColor = Colors.white;
  static const Color textPrimaryColor = Color(0xFF2D3748);
  static const Color textSecondaryColor = Color(0xFF718096);

  // --- 2. THEME DATA UTAMA ---
  static ThemeData get theme {
    return ThemeData(
      // Konfigurasi Dasar
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,

      // Konfigurasi Font
      textTheme: GoogleFonts.poppinsTextTheme(),

      // --- 3. APP BAR THEME (Gunakan AppBarThemeData) ---
      appBarTheme: const AppBarThemeData(
        // <--- PERUBAHAN PENTING (Pakai 'Data')
        backgroundColor: cardColor,
        foregroundColor: textPrimaryColor, // Warna teks judul
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textPrimaryColor),
      ),

      // --- 4. CARD THEME (Gunakan CardThemeData) ---
      cardTheme: CardThemeData(
        // <--- PERUBAHAN PENTING (Pakai 'Data')
        color: cardColor,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // --- 5. ELEVATED BUTTON THEME ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // --- 6. INPUT DECORATION THEME (Form) ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: backgroundColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),

        // Garis pinggir saat normal
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),

        // Garis pinggir saat diketik (Fokus)
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor),
        ),

        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
}
