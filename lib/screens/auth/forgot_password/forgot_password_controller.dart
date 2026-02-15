import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

/// Controller for forgot password screen.
class ForgotPasswordController extends GetxController {
  final email = ''.obs;

  void setEmail(String v) => email.value = v;

  void send() {
    Get.toNamed(AppRoutes.otpVerification);
  }
}
