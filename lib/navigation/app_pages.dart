import 'package:get/get.dart';
import 'app_routes.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/onboarding/onboarding_binding.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/language/language_binding.dart';
import '../screens/language/language_screen.dart';
import '../screens/auth/login/login_binding.dart';
import '../screens/auth/login/login_screen.dart';
import '../screens/auth/forgot_password/forgot_password_binding.dart';
import '../screens/auth/forgot_password/forgot_password_screen.dart';
import '../screens/auth/register/register_binding.dart';
import '../screens/auth/register/register_screen.dart';
import '../screens/auth/otp_verification/otp_verification_binding.dart';
import '../screens/auth/otp_verification/otp_verification_screen.dart';
import '../screens/upgrade_to_premium/upgrade_to_premium_binding.dart';
import '../screens/upgrade_to_premium/upgrade_to_premium_screen.dart';
import '../screens/home/home_binding.dart';
import '../screens/home/home_screen.dart';
import '../screens/history/history_binding.dart';
import '../screens/history/history_screen.dart';
import '../screens/word_detail/word_detail_binding.dart';
import '../screens/word_detail/word_detail_screen.dart';

/// GetPage list for GetX routing.
class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.splash, page: () => const SplashScreen()),
    GetPage(name: AppRoutes.onboarding, page: () => const OnboardingScreen(), binding: OnboardingBinding()),
    GetPage(name: AppRoutes.language, page: () => const LanguageScreen(), binding: LanguageBinding()),
    GetPage(name: AppRoutes.login, page: () => const LoginScreen(), binding: LoginBinding()),
    GetPage(name: AppRoutes.forgotPassword, page: () => const ForgotPasswordScreen(), binding: ForgotPasswordBinding()),
    GetPage(name: AppRoutes.register, page: () => const RegisterScreen(), binding: RegisterBinding()),
    GetPage(name: AppRoutes.otpVerification, page: () => const OtpVerificationScreen(), binding: OtpVerificationBinding()),
    GetPage(name: AppRoutes.upgradeToPremium, page: () => const UpgradeToPremiumScreen(), binding: UpgradeToPremiumBinding()),
    GetPage(name: AppRoutes.home, page: () => const HomeScreen(), binding: HomeBinding()),
    GetPage(name: AppRoutes.history, page: () => const HistoryScreen(), binding: HistoryBinding()),
    GetPage(name: AppRoutes.wordDetail, page: () => const WordDetailScreen(), binding: WordDetailBinding()),
  ];
}
