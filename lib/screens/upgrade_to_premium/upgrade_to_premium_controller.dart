import 'package:get/get.dart';
import '../../navigation/app_routes.dart';

/// Controller for Upgrade to Premium screen.
class UpgradeToPremiumController extends GetxController {
  void startFreeTrial() {
    Get.offAllNamed(AppRoutes.home);
  }

  void restorePurchase() {
    Get.snackbar('Restore Purchase', 'Restore functionality can be implemented with in-app purchase.');
  }
}
