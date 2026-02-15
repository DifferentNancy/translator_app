import 'package:get/get.dart';
import '../../../navigation/app_routes.dart';

/// Controller for OTP verification screen.
class OtpVerificationController extends GetxController {
  final otp = ''.obs;

  void setOtp(String value) => otp.value = value;

  void verify() {
    if (otp.value.length == 6) {
      Get.offAllNamed(AppRoutes.home);
    }
  }
}
