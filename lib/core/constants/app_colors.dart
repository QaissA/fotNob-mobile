import 'package:flutter/material.dart';

abstract final class AppColors {
  // ── Surface hierarchy (tonal shifting, no dividers) ──────────────────────
  static const Color background = Color(0xFF131313);
  static const Color surface = Color(0xFF131313);
  static const Color surfaceContainerLowest = Color(0xFF0E0E0E);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color surfaceBright = Color(0xFF3A3939);

  // ── Primary ──────────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF3FE56C);
  static const Color primaryContainer = Color(0xFF00C853);
  static const Color onPrimary = Color(0xFF003912);
  static const Color primaryFixed = Color(0xFF69FF87);
  static const Color primaryFixedDim = Color(0xFF3CE36A);

  // ── On-surface text ──────────────────────────────────────────────────────
  static const Color onSurface = Color(0xFFE5E2E1);
  static const Color onBackground = Color(0xFFE5E2E1);
  static const Color onSurfaceVariant = Color(0xFFBBCBB8);
  static const Color inverseSurface = Color(0xFFE5E2E1);

  // ── Outline ───────────────────────────────────────────────────────────────
  static const Color outline = Color(0xFF869583);
  static const Color outlineVariant = Color(0xFF3C4A3C);

  // ── Secondary (yellow card) ───────────────────────────────────────────────
  static const Color secondary = Color(0xFFFFF3D2);
  static const Color secondaryContainer = Color(0xFFFDD400);
  static const Color onSecondary = Color(0xFF3A3000);

  // ── Tertiary (red card / error accent) ────────────────────────────────────
  static const Color tertiary = Color(0xFFFFB7AD);
  static const Color tertiaryContainer = Color(0xFFFF8D7F);
  static const Color onTertiary = Color(0xFF690002);

  // ── Error ─────────────────────────────────────────────────────────────────
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);
  static const Color onError = Color(0xFF690005);

  // ── Inverse ───────────────────────────────────────────────────────────────
  static const Color inverseOnSurface = Color(0xFF313030);
  static const Color inversePrimary = Color(0xFF006E2A);
  static const Color surfaceTint = Color(0xFF3CE36A);
  static const Color surfaceVariant = Color(0xFF353534);

  // ── Glassmorphism helpers ─────────────────────────────────────────────────
  static Color get headerGlass => background.withValues(alpha: 0.7);
  static Color get navGlass => background.withValues(alpha: 0.7);
  static Color get liveBadgeBg => primaryContainer.withValues(alpha: 0.1);
  static Color get liveBadgeBorder => primary.withValues(alpha: 0.2);
  static Color get outlineFaint => outlineVariant.withValues(alpha: 0.15);
}
