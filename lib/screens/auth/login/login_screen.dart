import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import '../../../components/auth_header.dart';
import '../../../components/auth_text_field.dart';
import '../../../components/primary_button.dart';
import 'login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              const AuthHeader(),
              const SizedBox(height: 40),
              Text(
                AppStrings.login.tr,
                style: AppTextStyles.displayLarge.copyWith(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                  wordSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => AuthTextField(
                  hint: AppStrings.email.tr,
                  prefixIconSvg: AppImages.emailSvg,
                  onChanged: controller.setEmail,
                  errorText: controller.emailError.value,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => AuthTextField(
                  hint: AppStrings.password.tr,
                  prefixIconSvg: AppImages.lockSvg,
                  obscureText: controller.obscurePassword.value,
                  onToggleVisibility: controller.togglePasswordVisibility,
                  onChanged: controller.setPassword,
                  errorText: controller.passwordError.value,
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: controller.goToForgotPassword,
                  child: Text(
                    AppStrings.forgotPassword.tr,
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.premiumPlanLabel,
                      fontSize: 17,
                      letterSpacing: 0.4,
                      wordSpacing: 0.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: SizedBox(
                  width: 320,
                  height: 60,
                  child: PrimaryButton(
                    title: AppStrings.login.tr,
                    onPressed: controller.login,
                    height: 60,
                  ),
                ),
              ),
              const SizedBox(height: 34),
              Center(
                child: GestureDetector(
                  onTap: controller.goToRegister,
                  child: Text(
                    AppStrings.createAccount.tr,
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.paginationDotActive,
                      fontSize: 25,
                      fontWeight: FontWeight.w500,
                      wordSpacing: 0.3,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
