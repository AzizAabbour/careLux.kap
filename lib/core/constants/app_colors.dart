import 'package:flutter/material.dart';

/// Premium automotive color palette inspired by Tesla, BMW, Audi, Mercedes.
class AppColors {
  AppColors._();

  // ─── Primary Palette ───────────────────────────────────────
  static const Color primaryDark = Color(0xFF0A1128);
  static const Color primary = Color(0xFF1B2845);
  static const Color primaryLight = Color(0xFF274060);

  // ─── Accent / Electric Blue ────────────────────────────────
  static const Color accent = Color(0xFF1E88E5);
  static const Color accentLight = Color(0xFF42A5F5);
  static const Color accentDark = Color(0xFF1565C0);

  // ─── Gold / Amber Accent ───────────────────────────────────
  static const Color gold = Color(0xFFFFA726);
  static const Color goldLight = Color(0xFFFFCC02);
  static const Color goldDark = Color(0xFFFF8F00);

  // ─── Status Colors ─────────────────────────────────────────
  static const Color success = Color(0xFF00E676);
  static const Color successDark = Color(0xFF00C853);
  static const Color warning = Color(0xFFFFAB00);
  static const Color error = Color(0xFFFF5252);
  static const Color errorDark = Color(0xFFD32F2F);
  static const Color info = Color(0xFF29B6F6);

  // ─── Neutral / Surface (Dark Mode) ─────────────────────────
  static const Color darkBg = Color(0xFF0D1117);
  static const Color darkSurface = Color(0xFF161B22);
  static const Color darkCard = Color(0xFF1C2333);
  static const Color darkCardLight = Color(0xFF242D3D);
  static const Color darkBorder = Color(0xFF30363D);
  static const Color darkDivider = Color(0xFF21262D);

  // ─── Neutral / Surface (Light Mode) ────────────────────────
  static const Color lightBg = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardHover = Color(0xFFF0F4F8);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightDivider = Color(0xFFEDF2F7);

  // ─── Text Colors ───────────────────────────────────────────
  static const Color textWhite = Color(0xFFF0F6FC);
  static const Color textLight = Color(0xFFC9D1D9);
  static const Color textMuted = Color(0xFF8B949E);
  static const Color textDark = Color(0xFF1A202C);
  static const Color textDarkSecondary = Color(0xFF4A5568);
  static const Color textDarkMuted = Color(0xFF718096);

  // ─── Gradients ─────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E88E5), Color(0xFF7C4DFF)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFA726), Color(0xFFFF7043)],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0D1117), Color(0xFF161B22)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C2333), Color(0xFF242D3D)],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00E676), Color(0xFF00BFA5)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFCC02), Color(0xFFFFA726)],
  );

  // ─── Glass Effect Colors ───────────────────────────────────
  static Color glassWhite = Colors.white.withValues(alpha: 0.08);
  static Color glassBorder = Colors.white.withValues(alpha: 0.12);
  static Color glassShadow = Colors.black.withValues(alpha: 0.3);

  // Light mode glass
  static Color glassLight = Colors.white.withValues(alpha: 0.7);
  static Color glassBorderLight = Colors.white.withValues(alpha: 0.9);
}
