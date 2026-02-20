import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../navigation/app_routes.dart';

/// Controller for forgot password screen.
class ForgotPasswordController extends GetxController {
  final email = ''.obs;
  final emailError = Rxn<String>();

  void setEmail(String v) => email.value = v;

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  void send() {
    emailError.value = null;

    final e = email.value.trim();
    if (e.isEmpty) {
      emailError.value = AppStrings.emailRequired.tr;
      return;
    }
    if (!_emailRegex.hasMatch(e)) {
      emailError.value = AppStrings.emailInvalid.tr;
      return;
    }

    Get.toNamed(AppRoutes.otpVerification);
  }
}
