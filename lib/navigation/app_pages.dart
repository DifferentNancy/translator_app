import 'package:get/get.dart';
import 'app_routes.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/home/home_binding.dart';
import '../screens/home/home_screen.dart';

/// GetPage list for GetX routing.
class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen(), binding: HomeBinding()),



  ];
}
