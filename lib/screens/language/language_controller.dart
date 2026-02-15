import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_languages.dart';
import '../../navigation/app_routes.dart';

/// Controller for language selection screen (single language pick).
class LanguageController extends GetxController {
  final selectedLanguage = AppLanguages.defaultSource.obs;

  void setSelectedLanguage(LanguageItem lang) {
    selectedLanguage.value = lang;
    final locale = lang.code == 'ru'
        ? const Locale('ru')
        : const Locale('en', 'US');
    Get.updateLocale(locale);
  }

  void continueToOnboarding() {
    Get.offAllNamed(AppRoutes.onboarding);
  }
}
