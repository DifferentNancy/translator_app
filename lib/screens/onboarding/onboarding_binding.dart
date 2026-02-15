import 'package:get/get.dart';
import 'onboarding_controller.dart';

/// Binds OnboardingController to OnboardingScreen.
class OnboardingBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<OnboardingController>(() => OnboardingController());
}
