import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';

abstract final class AppTextStyles {
  static const String _fontFamily = 'Inter';

  // ── Score / Display (24px, Black 900) ─────────────────────────────────────
  static const TextStyle scoreDisplay = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w900,
    color: AppColors.primary,
    height: 1,
  );

  static const TextStyle scoreDisplayMuted = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w900,
    color: AppColors.onSurfaceVariant,
    height: 1,
  );

  // ── App title (20px, Black 900, tighter tracking) ─────────────────────────
  static const TextStyle appTitle = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w900,
    letterSpacing: -0.8,
    color: AppColors.onSurface,
  );

  // ── Team name (18px, Medium 500) ──────────────────────────────────────────
  static const TextStyle teamName = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.onSurface,
  );

  // ── Kickoff time (20px, Bold 700) ─────────────────────────────────────────
  static const TextStyle kickoffTime = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
  );

  // ── League name (14px, Bold 700, widest uppercase) ────────────────────────
  static const TextStyle leagueName = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.0,
    color: AppColors.onSurface,
  );

  // ── Status / badge (10px, Bold 700, tight uppercase) ─────────────────────
  static const TextStyle statusBadge = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: AppColors.primary,
  );

  static const TextStyle statusBadgeMuted = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.0,
    color: AppColors.onSurfaceVariant,
  );

  // ── Date day label (10px, Bold 700, widest uppercase) ─────────────────────
  static const TextStyle dateDayLabel = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.0,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle dateDayLabelActive = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.0,
    color: AppColors.onPrimary,
  );

  // ── Date number (18px, Bold 700) ──────────────────────────────────────────
  static const TextStyle dateNumber = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle dateNumberActive = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
  );

  // ── Nav label (10px, Medium 500, wider uppercase) ─────────────────────────
  static const TextStyle navLabel = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.0,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle navLabelActive = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.0,
    color: AppColors.primary,
  );

  // ── Body / metadata ───────────────────────────────────────────────────────
  static const TextStyle bodyMd = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
  );

  static const TextStyle bodySmMuted = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamily: _fontFamily,
    fontSize: 9,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
    color: AppColors.onSurfaceVariant,
  );
}
