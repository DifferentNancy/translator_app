import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../navigation/app_routes.dart';

/// Business logic for HomeScreen.
class HomeController extends GetxController {
  final selectedIndex = 0.obs;
  final searchQuery = ''.obs;
  final isEnglish = true.obs;
  final textEditingController = TextEditingController();

  /// Mock dictionary words for search suggestions (prefix match).
  static const List<String> _suggestionWords = [
    'architecture', 'architect', 'archive', 'archery', 'archipelago',
    'architectural', 'archivist', 'archive', 'articulate', 'article',
    'artificial', 'artist', 'arrow', 'array', 'arrival',
  ];

  @override
  void onInit() {
    super.onInit();
    textEditingController.addListener(() {
      searchQuery.value = textEditingController.text;
    });
  }

  @override
  void onClose() {
    textEditingController.dispose();
    super.onClose();
  }

  void setSelectedIndex(int index) => selectedIndex.value = index;
  void toggleLanguage() => isEnglish.toggle();

  /// Filtered suggestions for current search query (prefix match, case insensitive).
  List<String> get suggestions {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return [];
    return _suggestionWords
        .where((w) => w.toLowerCase().startsWith(q))
        .toSet()
        .toList()
      ..sort();
  }

  void clearSearch() {
    textEditingController.clear();
  }

  void onHistoryTap() {
    Get.toNamed(AppRoutes.history);
  }

  void onSuggestionTap(String word) {
    Get.toNamed(AppRoutes.wordDetail, arguments: [word]);
  }
}
