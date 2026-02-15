import 'package:get/get.dart';

/// History screen: list of recently viewed words.
class HistoryController extends GetxController {
  /// Mock history; replace with real data source.
  final historyWords = <String>['architecture', 'dictionary', 'translate', 'language', 'vocabulary'].obs;
}
