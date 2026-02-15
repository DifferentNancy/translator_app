import 'package:get/get.dart';
import 'en_us.dart';
import 'ru.dart';

/// App translations using GetX.
class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': enUs,
        'ru': ru,
      };
}
