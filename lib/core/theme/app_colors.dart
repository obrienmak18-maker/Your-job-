import 'package:flutter/material.dart';

/// YOUR JOB Design Language — Color tokens.
/// All colors are centralized. Never hardcode color values in widgets.
abstract final class AppColors {
  // Primary palette
  static const Color primary = Color(0xFF5B5FEF);
  static const Color secondary = Color(0xFF6C63FF);
  static const Color accent = Color(0xFFFFB800);

  // Semantic
  static const Color success = Color(0xFF34C759);
  static const Color danger = Color(0xFFFF3B30);
  static const Color error = Color(0xFFFF3B30);
  static const Color warning = Color(0xFFFF9500);
  static const Color info = Color(0xFF5AC8FA);

  // Dark theme surfaces
  static const Color background = Color(0xFF0E1117);
  static const Color surface = Color(0xFF171B24);
  static const Color card = Color(0xFF222834);
  static const Color cardElevated = Color(0xFF2A3140);
  static const Color border = Color(0xFF2E3544);
  static const Color divider = Color(0xFF1E2430);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFAEB6C5);
  static const Color textTertiary = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF4B5563);
  static const Color textInverse = Color(0xFF171B24);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accent, Color(0xFFFF8C00)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF12151C), background],
  );

  // Glass effect
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);

  // XP & Gamification
  static const Color xp = Color(0xFFFFB800);
  static const Color streak = Color(0xFFFF6B35);
  static const Color level = Color(0xFF6C63FF);

  // AI chat
  static const Color aiBubble = Color(0xFF1E2430);
  static const Color userBubble = primary;
}
