import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../navigation/app_routes.dart';
import 'onboarding_model.dart';

/// Controller for onboarding screen with PageView.
class OnboardingController extends GetxController {
  final pageController = PageController();
  final currentPage = 0.obs;

  void onPageChanged(int index) => currentPage.value = index;

  void nextPage() {
    if (currentPage.value < OnboardingModel.pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _finishOnboarding() {
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
