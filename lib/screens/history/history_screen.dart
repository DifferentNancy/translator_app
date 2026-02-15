import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../home/widgets/word_card.dart';
import 'history_controller.dart';

/// History screen (Figma): back arrow, "History" title, list of word cards.
class HistoryScreen extends GetView<HistoryController> {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          AppStrings.historyTitle.tr,
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: Obx(() {
        final words = controller.historyWords;
        if (words.isEmpty) {
          return Center(
            child: Text('No history yet.', style: AppTextStyles.bodyMedium),
          );
        }
        return ListView.builder(
          physics: BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          itemCount: words.length,
          itemBuilder: (context, index) => WordCard(
            word: words[index],
            isSaved: false,
            onBookmarkTap: () {},
            onListen: () {},
            onViewPdf: () {},
          ),
        );
      }),
    );
  }
}
