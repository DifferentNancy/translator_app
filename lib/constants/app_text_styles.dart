import 'package:flutter/material.dart';
import 'app_colors.dart';

/// App text styles. SF Compact Rounded, shared across the app.
/// Add font asset in pubspec.yaml (assets/fonts/) to use the custom family.
class AppTextStyles {
  AppTextStyles._();

  static const String fontFamily = 'SFCompact';

  /// Base style: Semibold 600, 24px, 100% line height, 0 letter spacing.
  static TextStyle get titleLarge => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        fontSize: 24,
        height: 1.0,
        letterSpacing: 0,
        color: AppColors.textDark,
      );

  /// Section / medium titles.
  static TextStyle get titleMedium => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        fontSize: 22,
        height: 1.0,
        letterSpacing: 0,
        color: AppColors.textDark,
      );

  /// Body text.
  static TextStyle get bodyMedium => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w400,
        fontSize: 14,
        height: 1.5,
        letterSpacing: 0,
        color: AppColors.textMuted,
      );

  /// Caption / small labels.
  static TextStyle get labelSmall => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w500,
        fontSize: 12,
        height: 1.0,
        letterSpacing: 0,
        color: AppColors.textMuted,
      );

  /// Button / label large (semibold).
  static TextStyle get labelLarge => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w600,
        fontSize: 16,
        height: 1.0,
        letterSpacing: 0,
        color: AppColors.textDark,
      );

  /// Screen title (auth: Login, Create Account, etc.).
  static TextStyle get displayLarge => TextStyle(
        fontFamily: fontFamily,
        fontWeight: FontWeight.w700,
        fontSize: 28,
        height: 1.0,
        letterSpacing: 0,
        color: AppColors.textDark,
      );
}
