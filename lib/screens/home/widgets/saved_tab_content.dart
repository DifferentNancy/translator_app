import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import 'word_card.dart';
import '../home_controller.dart';

/// Saved Words tab: list of word cards with filled bookmark (Figma).
class SavedTabContent extends StatelessWidget {
  final HomeController controller;

  const SavedTabContent({required this.controller});

  @override
  Widget build(BuildContext context) {
    // Mock saved words; replace with controller.savedWords when available
    final savedWords = ['architecture', 'dictionary', 'translate', 'language', 'vocabulary'];
    if (savedWords.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border_rounded, size: 64, color: AppColors.textMuted),
            const SizedBox(height: 16),
            Text(
              'Your saved words will appear here.',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      itemCount: savedWords.length,
      itemBuilder: (context, index) {
        return WordCard(
          word: savedWords[index],
          isSaved: true,
          onBookmarkTap: () {},
          onListen: () {},
          onViewPdf: () {},
        );
      },
    );
  }
}
