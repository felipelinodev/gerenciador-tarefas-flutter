import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const double screenPadding = 20;
}

abstract class AppRadius {
  static const double xs = 6;
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double full = 999;
}

abstract class AppShadows {
  static List<BoxShadow> get cardDark => [
    BoxShadow(
      color: Colors.black.withAlpha(102),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> get limeGlow => [
    BoxShadow(
      color: AppColors.lime.withAlpha(77),
      blurRadius: 20,
      offset: const Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> none = [];
}
