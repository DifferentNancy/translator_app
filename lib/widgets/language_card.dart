import 'package:flutter/material.dart';
import '../constants/app_languages.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

/// Reusable language selection card with flag and language name.
/// Used in language selection screens and other language picker flows.
class LanguageCard extends StatelessWidget {
  final LanguageItem language;
  final bool selected;
  final VoidCallback onTap;

  const LanguageCard({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = selected
        ? AppColors.cardSelected
        : AppColors.backgroundWhite;
    final textColor = selected ? AppColors.textDark : AppColors.textMuted;
    final size = MediaQuery.sizeOf(context);
    final flagHeight = (size.height * 0.12).clamp(70.0, 100.0);
    final checkSize = (size.shortestSide * 0.07).clamp(24.0, 32.0);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(16),
      elevation: selected ? 0 : 1,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// Card content: flag + language name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: flagHeight,
                    child: Center(
                      child: Text(
                        language.flag,
                        style: TextStyle(
                          fontSize: (flagHeight * 0.5).clamp(32.0, 48.0),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Center(
                    child: Text(
                      language.name,
                      style: AppTextStyles.labelSmall.copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 0.3,
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Checkmark badge (top-right, selected only)
            if (selected)
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  width: checkSize,
                  height: checkSize,
                  decoration: const BoxDecoration(
                    color: AppColors.textDark,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: checkSize * 0.54,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
