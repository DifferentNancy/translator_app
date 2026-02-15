import 'package:get/get.dart';
import 'word_detail_controller.dart';

class WordDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WordDetailController>(() => WordDetailController());
  }
}
