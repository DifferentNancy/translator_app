import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class HomeSuggestionRow extends StatelessWidget {
  final String word;
  final String prefix;
  final VoidCallback onTap;

  const HomeSuggestionRow({required this.word, required this.prefix, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final prefixLower = prefix.toLowerCase();
    final wordLower = word.toLowerCase();
    final prefixLen = prefixLower.length;
    final hasMatch = wordLower.startsWith(prefixLower) && prefixLen > 0;
    final matchPart = hasMatch ? word.substring(0, prefixLen) : '';
    final restPart = hasMatch ? word.substring(prefixLen) : word;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark, fontSize: 16),
                  children: [
                    if (hasMatch)
                      TextSpan(
                        text: matchPart,
                        style: TextStyle(
                          backgroundColor: AppColors.borderLight,
                          color: AppColors.textDark,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    TextSpan(text: restPart),
                  ],
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
