import 'package:get/get.dart';

/// Controller for Word Detail screen. Word passed via Get.arguments.
class WordDetailController extends GetxController {
  late final String word;
  final isBookmarked = false.obs;

  /// Mock meaning and synonyms; replace with API or local DB.
  String get meaningText {
    if (word.toLowerCase() == 'architecture') {
      return 'In simple terms, architecture is about planning, designing, and constructing spaces where people live, work, and interact—such as homes, offices, temples, bridges, and cities.';
    }
    return 'Definition for "$word" would load from dictionary.';
  }

  String get synonymsText {
    if (word.toLowerCase() == 'architecture') {
      return 'structure, framework, pattern, composition, frame, architecture';
    }
    return 'synonyms for $word';
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    word = (args is List && args.isNotEmpty)
        ? (args.first as String? ?? '')
        : (args is String ? args : '');
  }

  void onBookmarkTap() {
    isBookmarked.toggle();
  }

  void onListen() {
    // Placeholder: TTS or audio playback
  }

  void onViewPdf() {
    // Placeholder: open PDF
  }

  void onPrevious() {
    Get.snackbar('Previous', 'Previous word navigation');
  }

  void onNext() {
    Get.snackbar('Next', 'Next word navigation');
  }
}
