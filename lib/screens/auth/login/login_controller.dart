import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../navigation/app_routes.dart';

/// Controller for login screen.
class LoginController extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final obscurePassword = true.obs;
  final emailError = Rxn<String>();
  final passwordError = Rxn<String>();

  void setEmail(String v) => email.value = v;
  void setPassword(String v) => password.value = v;
  void togglePasswordVisibility() => obscurePassword.toggle();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  void login() {
    emailError.value = null;
    passwordError.value = null;

    final e = email.value.trim();
    final p = password.value;

    if (e.isEmpty) {
      emailError.value = AppStrings.emailRequired.tr;
      return;
    }
    if (!_emailRegex.hasMatch(e)) {
      emailError.value = AppStrings.emailInvalid.tr;
      return;
    }
    if (p.isEmpty) {
      passwordError.value = AppStrings.passwordRequired.tr;
      return;
    }

    Get.offAllNamed(AppRoutes.upgradeToPremium);
  }

  void goToForgotPassword() => Get.toNamed(AppRoutes.forgotPassword);
  void goToRegister() => Get.offNamed(AppRoutes.register);
}
