import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';

class HomeEmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              AppImages.searchHome,
              width: 200,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Image.asset(
                AppImages.homeEmptyIllustration,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.search_rounded,
                  size: 90,
                  color: AppColors.primaryBlue.withValues(alpha: 0.5),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              AppStrings.discoverMeanings.tr,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 16,
                color: AppColors.textMuted,
                letterSpacing: 0.3,
                wordSpacing: 0.3,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 24, right: 24),
            child: Text(
              AppStrings.startTypingWord.tr,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 16,
                color: AppColors.textMuted,
                letterSpacing: 0.3,
                wordSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
