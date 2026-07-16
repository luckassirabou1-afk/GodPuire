import 'package:flutter/material.dart';

/// Couleurs officielles de la marque GodPuire.
/// À utiliser partout dans l'app pour garder une identité visuelle cohérente
/// (logo, boutons, titres, etc.) sur toutes les interfaces.
class AppColors {
  AppColors._();

  /// Vert profond du carré du logo, du mot "Puire" et des éléments principaux.
  static const Color brandGreen = Color(0xFF1D4D33);

  /// Jaune/or du "G" du logo et du mot "God".
  static const Color brandGold = Color(0xFFE0A526);

  /// Fond clair utilisé sur les écrans d'accueil / splash.
  static const Color background = Color(0xFFFAFAF6);

  /// Gris utilisé pour les sous-titres / textes secondaires.
  static const Color textSecondary = Color(0xFF8A8A85);

  /// Texte foncé par défaut.
  static const Color textPrimary = Color(0xFF1A1A1A);
}
