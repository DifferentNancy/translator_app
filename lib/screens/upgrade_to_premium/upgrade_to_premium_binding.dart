import 'package:get/get.dart';
import 'upgrade_to_premium_controller.dart';

class UpgradeToPremiumBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<UpgradeToPremiumController>(() => UpgradeToPremiumController());
}
