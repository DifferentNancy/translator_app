import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import '../../../components/auth_header.dart';
import '../../../components/auth_text_field.dart';
import '../../../components/primary_button.dart';
import 'forgot_password_controller.dart';

class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 24),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AuthHeader(),
              const SizedBox(height: 40),
              Text(
                AppStrings.forgotPassword.tr,
                style: AppTextStyles.displayLarge.copyWith(
                  fontSize: 24,
                  wordSpacing: 0.3,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                AppStrings.forgotPasswordHint.tr,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.premiumPlanLabelText,
                  wordSpacing: 0.1,
                  letterSpacing: 0.2,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => AuthTextField(
                  hint: AppStrings.email.tr,
                  prefixIconSvg: AppImages.emailSvg,
                  keyboardType: TextInputType.emailAddress,
                  onChanged: controller.setEmail,
                  errorText: controller.emailError.value,
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: SizedBox(
                  width: 320,
                  height: 60,
                  child: PrimaryButton(
                    title: AppStrings.send.tr,
                    onPressed: controller.send,
                    height: 60,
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
