import 'package:flutter/material.dart';

/// App color constants. Single place for all app colors.
class AppColors {
  AppColors._();

  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color primaryBlueLight = Color(0xFF3B82F6);
  static const Color positiveGreen = Color(0xFF92CF21);

  static const Color textDark = Color(0xFF1F2937);
  static const Color textMuted = Color(0xFF6B7280);
  static const Color backgroundWhite = Color(0xFFFFFFFF);
  static const Color backgroundGrey = Color(0xFFF6F6F6);
  static const Color borderLight = Color(0xFFE5E7EB);

  /// Light bluish-gray for selected language card.
  static const Color cardSelected = Color(0xFFE8ECF0);

  /// Dark blue-grey for primary/Proceed button.
  static const Color buttonDark = Color(0xFF1F2937);

  /// Figma: plan label (Monthly/Yearly) on premium cards.
  static const Color premiumPlanLabel = Color(0xFF1E2A38);
  static const Color premiumPlanLabelText = Color(0xFF4F4F4F);
  static const Color searchBarBackground = Color(0xFFEDEEF0);
  static const Color dividerColor = Color(0xFFE5E7EB);
  static const Color paginationDotActive = Color(0xFF345D88);
  static const Color paginationDotInactive = Color(0xFFE5E7EB);
}
