import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_images.dart';
import 'app_dialog.dart';

/// Submit a Word dialog (Figma): word input, Upload PDF button, OR, meaning text area, Cancel/Submit.
class SubmitWordDialog extends StatelessWidget {
  final VoidCallback? onSubmit;

  const SubmitWordDialog({this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppStrings.submitAWord.tr,
            style: AppTextStyles.titleMedium.copyWith(fontSize: 20),
          ),
          const SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              hintText: AppStrings.enterTheWord.tr,
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textMuted.withValues(alpha: 0.5),
                fontSize: 18,
                letterSpacing: 0.3,
                wordSpacing: 0.3,
              ),
              filled: true,
              fillColor: AppColors.textMuted.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 20,
              ),
            ),
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            iconAlignment: IconAlignment.end,
            onPressed: () {},
            icon: SvgPicture.asset(
              AppImages.uploadSvg,
              width: 20,
              height: 20,
              colorFilter: ColorFilter.mode(
                AppColors.textDark,
                BlendMode.srcIn,
              ),
            ),
            label: Text(
              AppStrings.uploadWordMeaningPdf.tr,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: 18,
                letterSpacing: 0.3,
                wordSpacing: 0.3,
                color: AppColors.textDark,
                fontWeight: FontWeight.w500,
              ),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.textMuted.withValues(alpha: 0.1),
              foregroundColor: AppColors.textDark,
              side: BorderSide(color: AppColors.buttonDark),
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: Divider(color: AppColors.borderLight)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  AppStrings.orLabel.tr,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.buttonDark,
                  ),
                ),
              ),
              Expanded(child: Divider(color: AppColors.borderLight)),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 6,
            decoration: InputDecoration(
              hintText: AppStrings.enterWordMeaning.tr,
              hintStyle: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textMuted.withValues(alpha: 0.5),
                fontSize: 18,
                letterSpacing: 0.3,
                wordSpacing: 0.3,
              ),
              filled: true,
              fillColor: AppColors.textMuted.withValues(alpha: 0.1),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
          ),
        ],
      ),
      cancelText: AppStrings.cancel.tr,
      primaryText: AppStrings.submit.tr,
      onPrimary: onSubmit,
    );
  }
}
