import 'package:flutter/material.dart';

class AppTheme {
  // Colores principales
  static const Color primaryBlack = Color(0xFF000000);
  static const Color secondaryGray = Color(0xFF999999);
  static const Color lightGray = Color(0xFFF3F3F3);
  static const Color borderGray = Color(0xFFE0E0E0);
  static const Color cardWhite = Color(0xFFFFFFFF);

  // Colores de acción
  static const Color likeRed = Color(0xFFFF3B30);
  static const Color deleteRed = Color(0xFFFF3B30);

  // Tema principal de la app
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cardWhite,
      primaryColor: primaryBlack,

      // AppBar Theme
      appBarTheme: const AppBarTheme(
        backgroundColor: cardWhite,
        foregroundColor: primaryBlack,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: primaryBlack,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),

      // FloatingActionButton Theme
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryBlack,
        foregroundColor: cardWhite,
        elevation: 2,
      ),

      // Card Theme
      cardTheme: const CardThemeData(
        color: cardWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),

      // Text Theme
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: primaryBlack, fontSize: 15, height: 1.4),
        bodyMedium: TextStyle(color: secondaryGray, fontSize: 14),
        titleMedium: TextStyle(
          color: primaryBlack,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Divider Theme
      dividerTheme: const DividerThemeData(
        color: borderGray,
        thickness: 0.5,
        space: 0,
      ),

      // IconButton Theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(foregroundColor: primaryBlack),
      ),

      // TextButton Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryBlack,
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // Estilos de texto personalizados
  static const TextStyle userNameStyle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: primaryBlack,
  );

  static const TextStyle postContentStyle = TextStyle(
    fontSize: 15,
    height: 1.5,
    color: primaryBlack,
  );

  static const TextStyle timestampStyle = TextStyle(
    fontSize: 14,
    color: secondaryGray,
  );

  static const TextStyle likesCountStyle = TextStyle(
    fontSize: 14,
    color: secondaryGray,
  );

  // Dimensiones
  static const double avatarRadius = 18.0;
  static const double cardPaddingHorizontal = 16.0;
  static const double cardPaddingVertical = 12.0;
  static const double iconSize = 20.0;
}
