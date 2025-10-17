import 'package:flutter/material.dart';

// Color primario: #1A1A1A (Gris Oscuro/Negro)
const Color primaryColor = Color(0xFF1A1A1A);
const Color secondaryColor = Color(0xFF2C2C2E); // Color de fondo secundario (Estilo oscuro sutil)

class AppTheme {
  static final ThemeData appTheme = ThemeData(
    useMaterial3: true,
    // Estilo general: Tema oscuro
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark, 
      surface: secondaryColor, // Fondo de tarjetas y elementos
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 0.0, // App bar plana
    ),
    cardTheme: CardThemeData(
      color: secondaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
    ),
    // Estilo para los campos de entrada (Dropdowns)
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12), 
        borderSide: BorderSide.none, // Sin borde explícito
      ),
      fillColor: Colors.grey.shade900,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    ),
    // Estilo del botón (color de acento: Teal)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal, // Color de acento para el botón
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  static MaterialApp setup({required Widget child}) {
    return MaterialApp(
      title: 'Resistor Calculator',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: child,
    );
  }
}
