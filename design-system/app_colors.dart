import 'package:flutter/material.dart';

/// Design system extraído do app de AI Dashboard
/// Paleta: Dark/Light com accent neon lime
abstract class AppColors {
  // ── Accent ──────────────────────────────────────────────────────────────────
  static const lime = Color(0xFFCCFF00);        // Cor de destaque principal
  static const limeLight = Color(0xFFDDFF33);   // Hover / pressed
  static const limeDark = Color(0xFFAACC00);    // Estado pressionado

  // ── Backgrounds Dark ────────────────────────────────────────────────────────
  static const bgPrimaryDark    = Color(0xFF0A0A0A); // Fundo geral
  static const bgSecondaryDark  = Color(0xFF161616); // Cards
  static const bgTertiaryDark   = Color(0xFF1E1E1E); // Cards secundários
  static const bgQuaternaryDark = Color(0xFF252525); // Inputs, badges escuros

  // ── Backgrounds Light ───────────────────────────────────────────────────────
  static const bgPrimaryLight    = Color(0xFFFFFFFF);
  static const bgSecondaryLight  = Color(0xFFF0F0EE);
  static const bgTertiaryLight   = Color(0xFFE8E8E5);
  static const bgQuaternaryLight = Color(0xFFD8D8D5);

  // ── Text Dark Mode ──────────────────────────────────────────────────────────
  static const textPrimaryDark   = Color(0xFFFFFFFF);
  static const textSecondaryDark = Color(0xFF9A9A9A);
  static const textTertiaryDark  = Color(0xFF5A5A5A);

  // ── Text Light Mode ─────────────────────────────────────────────────────────
  static const textPrimaryLight   = Color(0xFF0A0A0A);
  static const textSecondaryLight = Color(0xFF666666);
  static const textTertiaryLight  = Color(0xFFAAAAAA);

  // ── Status ──────────────────────────────────────────────────────────────────
  static const positive       = Color(0xFFCCFF00); // mesmo lime
  static const positiveText   = Color(0xFF1A2200);
  static const negative       = Color(0xFFFF5533);
  static const negativeText   = Color(0xFF3D0A00);
  static const neutralBadge   = Color(0xFF2A2A2A);

  // ── Icon Colors ─────────────────────────────────────────────────────────────
  static const iconActive   = lime;
  static const iconInactive = Color(0xFF5A5A5A);

  // ── Borders ─────────────────────────────────────────────────────────────────
  static const borderDark  = Color(0xFF2A2A2A);
  static const borderLight = Color(0xFFDDDDDD);

  // ── Chart ───────────────────────────────────────────────────────────────────
  static const chartBarActive   = lime;
  static const chartBarInactive = Color(0xFF2A2A2A);
  static const chartBarGray     = Color(0xFF3A3A3A);
}
