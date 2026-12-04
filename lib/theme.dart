import 'package:flutter/material.dart';

// ---------- Couleurs du modèle 3 : thème CLAIR (crème, bleu nuit, orange) ----------
const fond = Color(0xFFFAF7F2); // fond de l'écran (crème)
const carte = Colors.white; // cartes
const champ = Color(0xFFF1ECE4); // champs de saisie
const marine = Color(0xFF1B2A41); // bleu nuit : titres, en-têtes
const principale = Color(0xFFFF8A3D); // orange : boutons, accents
const texteDoux = Color(0xFF6B7280); // gris : textes secondaires

// Anciens noms, encore utilisés par photo.dart, formulaire_membre_page.dart
// et inscription_page.dart : ne pas supprimer.
const turquoise = principale;
const ambre = principale;

ThemeData construireTheme() {
  final base = ColorScheme.fromSeed(
    seedColor: principale,
    brightness: Brightness.light,
  );
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: fond,
    colorScheme: base.copyWith(
      primary: principale,
      onPrimary: Colors.black,
      secondary: marine,
      onSurface: marine,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: fond,
      foregroundColor: marine,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: marine,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: principale.withAlpha(70),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: champ,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: principale, width: 2),
      ),
    ),
  );
}