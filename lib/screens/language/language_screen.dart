import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_languages.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/language_card.dart';
import '../../components/primary_button.dart';
import 'language_controller.dart';

/// Language selection screen: title, "Select a language", two cards, Proceed.
class LanguageScreen extends GetView<LanguageController> {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        titleSpacing: 0,
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        title: Text(
          AppStrings.appTitle.tr,
          style: AppTextStyles.displayLarge.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 50),
                    Center(
                      child: Text(
                        AppStrings.selectLanguage.tr,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.premiumPlanLabelText,
                          fontSize: 18,
                          wordSpacing: 0.1,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.3,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Obx(() {
                      final selectedLang = controller.selectedLanguage.value;
                      return Column(
                        children: [
                          LanguageCard(
                            language: AppLanguages.selectionOptions[0],
                            selected:
                                selectedLang ==
                                AppLanguages.selectionOptions[0],
                            onTap: () => controller.setSelectedLanguage(
                              AppLanguages.selectionOptions[0],
                            ),
                          ),
                          const SizedBox(height: 20),
                          LanguageCard(
                            language: AppLanguages.selectionOptions[1],
                            selected:
                                selectedLang ==
                                AppLanguages.selectionOptions[1],
                            onTap: () => controller.setSelectedLanguage(
                              AppLanguages.selectionOptions[1],
                            ),
                          ),
                        ],
                      );
                    }),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
              child: SizedBox(
                height: 60,
                width: double.infinity,
                child: PrimaryButton(
                  title: AppStrings.proceed.tr,
                  onPressed: controller.continueToOnboarding,
                  height: 60,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
