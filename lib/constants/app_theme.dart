import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

/// App theme: ThemeData and theme-related config. Colors live in AppColors.
class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      colorScheme: ColorScheme.light(
        primary: AppColors.primaryBlue,
        secondary: AppColors.positiveGreen,
        surface: AppColors.backgroundWhite,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textDark,
        onSurfaceVariant: AppColors.textMuted,
        outline: AppColors.borderLight,
      ),
      scaffoldBackgroundColor: AppColors.backgroundGrey,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.backgroundGrey,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      textTheme: TextTheme(
        bodyLarge: TextStyle(fontFamily: AppTextStyles.fontFamily, color: AppColors.textDark),
        bodyMedium: TextStyle(fontFamily: AppTextStyles.fontFamily, color: AppColors.textDark),
        titleLarge: TextStyle(fontFamily: AppTextStyles.fontFamily, color: AppColors.textDark, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontFamily: AppTextStyles.fontFamily, color: AppColors.textDark),
        labelLarge: TextStyle(fontFamily: AppTextStyles.fontFamily, color: AppColors.textDark),
      ),
    );
  }
}
