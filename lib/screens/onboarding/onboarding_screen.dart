import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../components/primary_button.dart';
import '../../components/pagination_dots.dart';
import '../../components/onboarding_page_content.dart';
import 'onboarding_controller.dart';
import 'onboarding_model.dart';

/// Onboarding screen with PageView (fixed children), images, and common components.
class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Expanded(
                    child: PageView(
                      controller: controller.pageController,
                      onPageChanged: controller.onPageChanged,
                      physics: const ClampingScrollPhysics(),
                      children: OnboardingModel.pages
                          .map((page) => OnboardingPageContent(page: page))
                          .toList(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Obx(
                    () => PaginationDots(
                      count: OnboardingModel.pages.length,
                      currentIndex: controller.currentPage.value,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(height: 60),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 1,
              child: Center(
                child: Obx(
                  () => SizedBox(
                    width: 320,
                    height: 60,
                    child: PrimaryButton(
                      title:
                          controller.currentPage.value ==
                              OnboardingModel.pages.length - 1
                          ? AppStrings.onboardingDone.tr
                          : AppStrings.onboardingNext.tr,
                      onPressed: controller.nextPage,
                      height: 60,
                      backgroundColor:
                          controller.currentPage.value ==
                              OnboardingModel.pages.length - 1
                          ? AppColors.positiveGreen
                          : AppColors.buttonDark,
                    ),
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
