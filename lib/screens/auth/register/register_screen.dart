import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:translator_app/constants/app_images.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../components/auth_header.dart';
import '../../../components/auth_text_field.dart';
import '../../../components/primary_button.dart';
import 'register_controller.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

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
                AppStrings.createAccount.tr,
                style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 32),
              AuthTextField(
                hint: AppStrings.username.tr,
                prefixIconSvg: AppImages.lockSvg,
                onChanged: controller.setUsername,
              ),
              const SizedBox(height: 16),
              AuthTextField(
                hint: AppStrings.email.tr,
                prefixIconSvg: AppImages.emailSvg,
                keyboardType: TextInputType.emailAddress,
                onChanged: controller.setEmail,
              ),
              const SizedBox(height: 16),
              Obx(
                () => AuthTextField(
                  hint: AppStrings.password.tr,
                  prefixIconSvg: AppImages.lockSvg,
                  obscureText: controller.obscurePassword.value,
                  onToggleVisibility: controller.togglePasswordVisibility,
                  onChanged: controller.setPassword,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => AuthTextField(
                  hint: AppStrings.confirmPassword.tr,
                  prefixIconSvg: AppImages.lockSvg,
                  obscureText: controller.obscureConfirmPassword.value,
                  onToggleVisibility:
                      controller.toggleConfirmPasswordVisibility,
                  onChanged: controller.setConfirmPassword,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: PrimaryButton(
                  title: AppStrings.createAccount.tr,
                  onPressed: controller.createAccount,
                  height: 60,
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: controller.goToLogin,
                  child: Text(
                    AppStrings.login.tr,
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.premiumPlanLabel,
                      fontSize: 24,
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
