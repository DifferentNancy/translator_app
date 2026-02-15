import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

/// Controller for login screen.
class LoginController extends GetxController {
  final email = ''.obs;
  final password = ''.obs;
  final obscurePassword = true.obs;

  void setEmail(String v) => email.value = v;
  void setPassword(String v) => password.value = v;
  void togglePasswordVisibility() => obscurePassword.toggle();

  void login() {
    Get.offAllNamed(AppRoutes.upgradeToPremium);
  }

  void goToForgotPassword() => Get.toNamed(AppRoutes.forgotPassword);
  void goToRegister() => Get.offNamed(AppRoutes.register);
}
