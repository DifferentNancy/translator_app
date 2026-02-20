import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../navigation/app_routes.dart';

/// Controller for register screen.
class RegisterController extends GetxController {
  final username = ''.obs;
  final email = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final usernameError = Rxn<String>();
  final emailError = Rxn<String>();
  final passwordError = Rxn<String>();
  final confirmPasswordError = Rxn<String>();

  void setUsername(String v) => username.value = v;
  void setEmail(String v) => email.value = v;
  void setPassword(String v) => password.value = v;
  void setConfirmPassword(String v) => confirmPassword.value = v;
  void togglePasswordVisibility() => obscurePassword.toggle();
  void toggleConfirmPasswordVisibility() => obscureConfirmPassword.toggle();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static const int _minPasswordLength = 6;

  void createAccount() {
    usernameError.value = null;
    emailError.value = null;
    passwordError.value = null;
    confirmPasswordError.value = null;

    final u = username.value.trim();
    final e = email.value.trim();
    final p = password.value;
    final c = confirmPassword.value;

    if (u.isEmpty) {
      usernameError.value = AppStrings.usernameRequired.tr;
      return;
    }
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
    if (p.length < _minPasswordLength) {
      passwordError.value = AppStrings.passwordMinLength.tr;
      return;
    }
    if (c != p) {
      confirmPasswordError.value = AppStrings.confirmPasswordMatch.tr;
      return;
    }

    Get.offAllNamed(AppRoutes.home);
  }

  void goToLogin() => Get.offAllNamed(AppRoutes.login);
}
