import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../screens/onboarding/onboarding_model.dart';

/// Reusable onboarding page content: image, title, description. Matches Figma.
class OnboardingPageContent extends StatelessWidget {
  final OnboardingPageModel page;

  const OnboardingPageContent({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1),
      child: Center(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Image.asset(
                  page.imagePath,
                  height: 380,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.image_not_supported,
                    size: 64,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                page.titleKey.tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.premiumPlanLabel,
                  letterSpacing: 0.3,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                child: Text(
                  page.descriptionKey.tr,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: 15,
                    color: AppColors.premiumPlanLabel,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w300,
                    wordSpacing: 0.4,
                    height: 1.57,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
