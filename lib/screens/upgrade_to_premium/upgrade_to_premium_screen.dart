import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../components/primary_button.dart';
import 'upgrade_to_premium_controller.dart';
import 'widgets/upgrade_premium_scroll_content.dart';

/// Upgrade to Premium screen matching Figma: title, intro, Monthly/Yearly cards, trial text, Restore, CTA button.
class UpgradeToPremiumScreen extends GetView<UpgradeToPremiumController> {
  const UpgradeToPremiumScreen({super.key});

  /// Figma: #1E2A38 for title and primary button background.
  static const Color _figmaDark = Color(0xFF1E2A38);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 24),
          onPressed: () => Get.back(),
          color: _figmaDark,
        ),
        title: Text(
          AppStrings.upgradeToPremiumTitle.tr,
          style: AppTextStyles.displayLarge.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _figmaDark,
            letterSpacing: 0.6,
            wordSpacing: 0.3,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: UpgradePremiumScrollContent(
                onRestoreTap: controller.restorePurchase,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: PrimaryButton(
                  title: AppStrings.startFreeTrial.tr,
                  onPressed: controller.startFreeTrial,
                  height: 60,
                  backgroundColor: _figmaDark,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
