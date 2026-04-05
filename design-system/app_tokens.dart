import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Espaçamentos, bordas e sombras
abstract class AppSpacing {
  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const double screenPadding = 20;
}

abstract class AppRadius {
  /// Botões pequenos, badges
  static const double xs  = 6;
  /// Chips, tags
  static const double sm  = 10;
  /// Cards menores
  static const double md  = 16;
  /// Cards principais
  static const double lg  = 20;
  /// Cards grandes, modals
  static const double xl  = 24;
  /// Pill / capsule completo
  static const double full = 999;
}

abstract class AppShadows {
  /// Sombra sutil para cards em dark mode
  static List<BoxShadow> get cardDark => [
    BoxShadow(
      color: Colors.black.withOpacity(0.4),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  /// Sombra accent para botões lime
  static List<BoxShadow> get limeGlow => [
    BoxShadow(
      color: AppColors.lime.withOpacity(0.3),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];

  /// Sem sombra
  static const List<BoxShadow> none = [];
}
