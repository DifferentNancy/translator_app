import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';

class PremiumCard extends StatelessWidget {
  final String title;
  final String price;

  const PremiumCard({required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColors.textDark.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        clipBehavior: Clip.antiAlias,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 17, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.titleMedium.copyWith(
                        fontSize: 19,
                        letterSpacing: 0.3,
                        wordSpacing: 0.3,
                        color: AppColors.premiumPlanLabel,
                      ),
                    ),
                    Text(
                      price,
                      style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Bullet(text: AppStrings.featureFullDatabase.tr),
                    _Bullet(text: AppStrings.featurePersonalDict.tr),
                    _Bullet(text: AppStrings.featureAdFree.tr),
                  ],
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
          Positioned(
            bottom: -5,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 80,
              child: Image.asset(
                AppImages.upgradePremiumCard,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const SizedBox.shrink(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 8),
      child: Text(
        '• $text',
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.buttonDark,
          fontSize: 14,
          height: 1.2,
          letterSpacing: 0.3,
          wordSpacing: 0.3,
        ),
      ),
    );
  }
}
