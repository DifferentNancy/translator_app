import 'package:get/get.dart';
import 'home_controller.dart';

/// Binds HomeController to HomeScreen.
class HomeBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<HomeController>(() => HomeController());
}
