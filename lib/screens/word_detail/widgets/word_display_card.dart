import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import '../word_detail_controller.dart';

class WordDisplayCard extends StatelessWidget {
  final WordDetailController controller;

  const WordDisplayCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  controller.word.toLowerCase(),
                  style: AppTextStyles.titleMedium.copyWith(fontSize: 20),
                ),
              ),
              GestureDetector(
                onTap: controller.onBookmarkTap,
                child: Obx(() {
                  final saved = controller.isBookmarked.value;
                  return Image.asset(
                    saved
                        ? AppImages.wordCardBookmark
                        : AppImages.wordCardUnbookmark,
                    width: 24,
                    height: 24,
                    color: saved ? AppColors.primaryBlue : AppColors.textMuted,
                    errorBuilder: (_, __, ___) => Icon(
                      saved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      size: 24,
                      color: saved
                          ? AppColors.premiumPlanLabel
                          : AppColors.textMuted,
                    ),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(color: AppColors.borderLight),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.tapToListen.tr,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.premiumPlanLabel,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 10),
              SizedBox(
                //  width: double.infinity,
                child: OutlinedButton(
                  onPressed: controller.onListen,
                  style: OutlinedButton.styleFrom(
                    textStyle: AppTextStyles.bodyMedium.copyWith(
                      fontSize: 18,
                      letterSpacing: 0.3,
                      wordSpacing: 0.3,
                      color: AppColors.textDark,
                      fontWeight: FontWeight.w600,
                    ),
                    foregroundColor: AppColors.textDark,
                    side: BorderSide(color: AppColors.borderLight),
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(controller.word),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: Image.asset(
                          AppImages.wordCardVolume,
                          width: 20,
                          height: 20,
                          color: AppColors.textDark,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.volume_up_rounded,
                            size: 20,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
