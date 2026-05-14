import 'package:flutter/material.dart';

// === App Colors ===
// Theme: Lavanda & Pérola — autocuidado, beleza, paz interior
class AppColors {
  AppColors._();

  // === Base (Dark) ===
  static const Color background = Color(0xFF14111C);
  static const Color surface = Color(0xFF1F1A2C);
  static const Color surfaceLight = Color(0xFF2A2440);
  static const Color primary = Color(0xFFB8A4E3);
  static const Color secondary = Color(0xFFF4E4D7);

  // === Text (Dark) ===
  static const Color textPrimary = Color(0xFFF5F0FF);
  static const Color textSecondary = Color(0xFFB5ACC6);
  static const Color textTertiary = Color(0xFF7D7691);

  // === Treatment Colors ===
  static const Color hydration = Color(0xFF9BC4D1);
  static const Color nutrition = Color(0xFFE8B59E);
  static const Color reconstruction = Color(0xFFD4A5B8);
  static const Color restDay = Color(0xFF8E8295);

  // === Semantic ===
  static const Color error = Color(0xFFD77878);
  static const Color success = Color(0xFF88C7A0);
  static const Color warning = Color(0xFFE8C268);

  // === Base (Light) ===
  static const Color backgroundLight = Color(0xFFFAF7FF);
  static const Color surfaceLightTheme = Color(0xFFFFFFFF);
  static const Color surfaceLightSecondary = Color(0xFFF0EBFA);
  static const Color primaryLight = Color(0xFF7B6BB5);

  // === Text (Light) ===
  static const Color textPrimaryLight = Color(0xFF2B2440);
  static const Color textSecondaryLight = Color(0xFF6C6485);
  static const Color textTertiaryLight = Color(0xFF9890A8);
}

// === Theme-aware Color Tokens ===
// Resolve a cor correta para o brightness atual.
// Use via `context.colors.background`, `context.colors.textPrimary`, etc.
class ColorTokens {
  final Brightness _brightness;
  const ColorTokens(this._brightness);

  bool get _isDark => _brightness == Brightness.dark;

  Color get background =>
      _isDark ? AppColors.background : AppColors.backgroundLight;
  Color get surface =>
      _isDark ? AppColors.surface : AppColors.surfaceLightTheme;
  Color get surfaceLight =>
      _isDark ? AppColors.surfaceLight : AppColors.surfaceLightSecondary;
  Color get primary =>
      _isDark ? AppColors.primary : AppColors.primaryLight;
  Color get textPrimary =>
      _isDark ? AppColors.textPrimary : AppColors.textPrimaryLight;
  Color get textSecondary =>
      _isDark ? AppColors.textSecondary : AppColors.textSecondaryLight;
  Color get textTertiary =>
      _isDark ? AppColors.textTertiary : AppColors.textTertiaryLight;
}

// === Context Extension ===
extension AppColorsContext on BuildContext {
  ColorTokens get colors => ColorTokens(Theme.of(this).brightness);
}

