import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_text_styles.dart';
import 'premium_card.dart';

/// Scrollable content matching Figma: intro (style_XL1VR4), cards, trial disclaimer (style_Y5PEX8), Restore (style_HF432K).
class UpgradePremiumScrollContent extends StatelessWidget {
  final VoidCallback onRestoreTap;

  const UpgradePremiumScrollContent({required this.onRestoreTap});

  /// Figma: #1E2A38 for dark text; trial disclaimer uses 80% opacity.
  static const Color _figmaDark = Color(0xFF1E2A38);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Figma style_XL1VR4: SF Compact 350, 14px, line height 1.57, center, #1E2A38
          Text(
            AppStrings.upgradeToPremiumIntro.tr,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w300,
              height: 1.57,
              letterSpacing: 0.6,
              wordSpacing: 0.4,
              color: _figmaDark,
            ),
          ),
          const SizedBox(height: 40),
          PremiumCard(
            title: AppStrings.monthly.tr,
            price: AppStrings.priceMonthly.tr,
          ),
          const SizedBox(height: 20),
          PremiumCard(
            title: AppStrings.yearly.tr,
            price: AppStrings.priceYearly.tr,
          ),
          const SizedBox(height: 40),
          // Figma style_Y5PEX8: 14px, center, rgba(30,42,56,0.8)
          Text(
            AppStrings.trialDisclaimer.tr,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: 15,
              height: 1.19,
              letterSpacing: 0.3,
              wordSpacing: 0.3,
              color: _figmaDark.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 32),
          // Figma style_HF432K: SF Compact Rounded 600, 20px, #1E2A38
          Center(
            child: GestureDetector(
              onTap: onRestoreTap,
              child: Text(
                AppStrings.restorePurchase.tr,
                style: AppTextStyles.labelLarge.copyWith(
                  color: _figmaDark,
                  fontSize: 22,
                  letterSpacing: 0.3,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
