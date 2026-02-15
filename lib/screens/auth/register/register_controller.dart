import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

/// Controller for register screen.
class RegisterController extends GetxController {
  final username = ''.obs;
  final email = ''.obs;
  final password = ''.obs;
  final confirmPassword = ''.obs;
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;

  void setUsername(String v) => username.value = v;
  void setEmail(String v) => email.value = v;
  void setPassword(String v) => password.value = v;
  void setConfirmPassword(String v) => confirmPassword.value = v;
  void togglePasswordVisibility() => obscurePassword.toggle();
  void toggleConfirmPasswordVisibility() => obscureConfirmPassword.toggle();

  void createAccount() {
    Get.offAllNamed(AppRoutes.home);
  }

  void goToLogin() => Get.offAllNamed(AppRoutes.login);
}
