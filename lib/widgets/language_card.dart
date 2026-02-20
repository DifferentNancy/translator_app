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
        ? Color(0xFF345D88).withValues(alpha: 0.2)
        : AppColors.backgroundWhite;
    final textColor = selected ? AppColors.textDark : AppColors.textMuted;
    final size = MediaQuery.sizeOf(context);
    final flagHeight = (size.height * 0.50).clamp(70.0, 100.0);
    final checkSize = (size.shortestSide * 0.01).clamp(24.0, 32.0);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(16),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// Card content: map image + language name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: language.mapAsset != null
                        ? Image.asset(
                            language.mapAsset!,
                            height: 200,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Text(
                              language.flag,
                              style: TextStyle(
                                fontSize: (flagHeight * 0.5).clamp(32.0, 48.0),
                              ),
                            ),
                          )
                        : Text(
                            "",
                            style: TextStyle(
                              fontSize: (flagHeight * 0.5).clamp(32.0, 48.0),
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
                    color: AppColors.premiumPlanLabel,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: checkSize * 0.64,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
