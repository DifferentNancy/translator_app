import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class HomeLanguageToggle extends StatelessWidget {
  final bool isEnglish;
  final VoidCallback onToggle;

  const HomeLanguageToggle({required this.isEnglish, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.borderLight,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: isEnglish ? null : onToggle,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isEnglish
                      ? AppColors.premiumPlanLabel
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  AppStrings.english.tr,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 13,
                    color: isEnglish ? Colors.white : AppColors.textMuted,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: isEnglish ? onToggle : null,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: !isEnglish
                      ? AppColors.premiumPlanLabel
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  AppStrings.russian.tr,
                  style: AppTextStyles.labelSmall.copyWith(
                    fontSize: 13,
                    color: !isEnglish ? Colors.white : AppColors.textMuted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
