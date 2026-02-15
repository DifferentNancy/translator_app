import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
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
              hintStyle: AppTextStyles.bodyMedium,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.upload_rounded, size: 20),
            label: Text(AppStrings.uploadWordMeaningPdf.tr),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textDark,
              side: BorderSide(color: AppColors.borderLight),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textMuted),
                ),
              ),
              Expanded(child: Divider(color: AppColors.borderLight)),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 4,
            decoration: InputDecoration(
              hintText: AppStrings.enterWordMeaning.tr,
              hintStyle: AppTextStyles.bodyMedium,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColors.borderLight),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
