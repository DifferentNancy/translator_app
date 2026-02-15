import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import 'word_detail_controller.dart';
import 'widgets/word_display_card.dart';
import 'widgets/meaning_card.dart';
import 'widgets/word_detail_bottom_buttons.dart';

/// Word Detail: app bar, word card, PDF View header, meaning card, Previous/Next.
class WordDetailScreen extends GetView<WordDetailController> {
  const WordDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wordCapitalized = controller.word.isNotEmpty
        ? '${controller.word[0].toUpperCase()}${controller.word.substring(1).toLowerCase()}'
        : '';
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Get.back(),
          color: AppColors.textDark,
        ),
        centerTitle: false,
        title: Text(
          wordCapitalized,
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WordDisplayCard(controller: controller),
                const SizedBox(height: 24),
                Text(
                  AppStrings.pdfView.tr,
                  style: AppTextStyles.labelLarge.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(child: MeaningCard(controller: controller)),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              children: [
                Expanded(
                  child: WordDetailBottomButton(
                    label: AppStrings.previous.tr,
                    onPressed: controller.onPrevious,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: WordDetailBottomButton(
                    label: AppStrings.next.tr,
                    onPressed: controller.onNext,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
