import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';

/// Common word card for History and Saved screens (Figma): word, bookmark image,
/// Tap to listen, audio button with volume image, View Meaning PDF.
class WordCard extends StatelessWidget {
  final String word;
  final bool isSaved;
  final VoidCallback? onBookmarkTap;
  final VoidCallback? onListen;
  final VoidCallback? onViewPdf;

  const WordCard({
    required this.word,
    this.isSaved = false,
    this.onBookmarkTap,
    this.onListen,
    this.onViewPdf,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  word,
                  style: AppTextStyles.titleMedium.copyWith(fontSize: 18),
                ),
              ),
              GestureDetector(
                onTap: onBookmarkTap,
                child: _BookmarkIcon(isSaved: isSaved),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            height: 2,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.dividerColor),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.tapToListen.tr,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.premiumPlanLabel,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              _ListenButton(word: word, onPressed: onListen),
            ],
          ),

          const SizedBox(height: 10),
          GestureDetector(
            onTap: onViewPdf,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStrings.viewMeaningPdf.tr,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 20,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BookmarkIcon extends StatelessWidget {
  final bool isSaved;

  const _BookmarkIcon({required this.isSaved});

  @override
  Widget build(BuildContext context) {
    final path = isSaved
        ? AppImages.wordCardBookmark
        : AppImages.wordCardUnbookmark;
    final color = isSaved ? AppColors.premiumPlanLabel : AppColors.textMuted;
    return SizedBox(
      width: 24,
      height: 24,
      child: Image.asset(
        path,
        width: 24,
        height: 24,
        color: color,
        errorBuilder: (_, __, ___) => Icon(
          isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          size: 24,
          color: color,
        ),
      ),
    );
  }
}

class _ListenButton extends StatelessWidget {
  final String word;
  final VoidCallback? onPressed;

  const _ListenButton({required this.word, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textDark,
          side: BorderSide(color: AppColors.borderLight),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(word),
            const SizedBox(width: 10),
            SizedBox(
              width: 20,
              height: 20,
              child: Image.asset(
                AppImages.wordCardVolume,
                width: 20,
                height: 20,
                color: AppColors.textDark,
                errorBuilder: (_, __, ___) => Icon(
                  Icons.volume_up_rounded,
                  size: 20,
                  color: AppColors.textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
