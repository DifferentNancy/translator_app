import 'package:flutter/material.dart';
import 'package:translator_app/constants/app_text_styles.dart';
import '../../../constants/app_colors.dart';

class WordDetailBottomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const WordDetailBottomButton({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.backgroundWhite,
          foregroundColor: AppColors.textDark,
          side: BorderSide(color: AppColors.borderLight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.premiumPlanLabel,
          ),
        ),
      ),
    );
  }
}
