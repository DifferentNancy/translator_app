import '../../constants/app_images.dart';
import '../../constants/app_strings.dart';

/// Model for a single onboarding page.
class OnboardingPageModel {
  final String titleKey;
  final String descriptionKey;
  final String imagePath;

  const OnboardingPageModel({
    required this.titleKey,
    required this.descriptionKey,
    required this.imagePath,
  });
}

/// Onboarding pages data.
class OnboardingModel {
  OnboardingModel._();

  static const List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      titleKey: AppStrings.onboardingTitle1,
      descriptionKey: AppStrings.onboardingDesc1,
      imagePath: AppImages.onboarding1,
    ),
    OnboardingPageModel(
      titleKey: AppStrings.onboardingTitle2,
      descriptionKey: AppStrings.onboardingDesc2,
      imagePath: AppImages.onboarding2,
    ),
    OnboardingPageModel(
      titleKey: AppStrings.onboardingTitle3,
      descriptionKey: AppStrings.onboardingDesc3,
      imagePath: AppImages.onboarding3,
    ),
  ];
}
