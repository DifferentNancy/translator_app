import 'package:get/get.dart';
import 'language_controller.dart';

/// Binds LanguageController to LanguageScreen.
class LanguageBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut<LanguageController>(() => LanguageController());
}
