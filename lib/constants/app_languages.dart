import 'app_images.dart';

/// Supported languages for the translator app.
class AppLanguages {
  /// Languages for the language selection screen (English, Russian).
  static const List<LanguageItem> selectionOptions = [
    LanguageItem(code: 'en', name: 'English', flag: '🇺🇸', mapAsset: AppImages.usaMap),
    LanguageItem(code: 'ru', name: 'Russian', flag: '🇷🇺', mapAsset: AppImages.russiaMapl),
  ];

  static const List<LanguageItem> all = [
    LanguageItem(code: 'en', name: 'English', flag: '🇺🇸', mapAsset: AppImages.imgMap),
    LanguageItem(code: 'es', name: 'Spanish', flag: '🇪🇸', mapAsset: null),
    LanguageItem(code: 'fr', name: 'French', flag: '🇫🇷', mapAsset: null),
    LanguageItem(code: 'de', name: 'German', flag: '🇩🇪', mapAsset: null),
    LanguageItem(code: 'it', name: 'Italian', flag: '🇮🇹', mapAsset: null),
    LanguageItem(code: 'pt', name: 'Portuguese', flag: '🇵🇹', mapAsset: null),
    LanguageItem(code: 'ru', name: 'Russian', flag: '🇷🇺', mapAsset: AppImages.russiaMap),
    LanguageItem(code: 'ja', name: 'Japanese', flag: '🇯🇵', mapAsset: null),
    LanguageItem(code: 'ko', name: 'Korean', flag: '🇰🇷', mapAsset: null),
    LanguageItem(code: 'zh', name: 'Chinese', flag: '🇨🇳', mapAsset: null),
    LanguageItem(code: 'ar', name: 'Arabic', flag: '🇸🇦', mapAsset: null),
    LanguageItem(code: 'hi', name: 'Hindi', flag: '🇮🇳', mapAsset: null),
  ];

  static LanguageItem get defaultSource => selectionOptions.first;
  static LanguageItem get defaultTarget => selectionOptions.last;
}

class LanguageItem {
  final String code;
  final String name;
  final String flag;
  final String? mapAsset;

  const LanguageItem({
    required this.code,
    required this.name,
    required this.flag,
    this.mapAsset,
  });
}
