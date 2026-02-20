import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_images.dart';
import 'app_dialog.dart';
import 'submit_word_dialog.dart';

/// Helpers to show common app dialogs (Figma style, blurred background).
class AppDialogs {
  AppDialogs._();

  /// Submit a Word form dialog.
  static void showSubmitWord({VoidCallback? onSubmit}) {
    Get.dialog(
      SubmitWordDialog(onSubmit: onSubmit),
      barrierDismissible: false,
    );
  }

  /// Logout confirmation dialog (Figma: icon+title row, question, description).
  static void showLogoutConfirm({VoidCallback? onLogout}) {
    Get.dialog(
      AppConfirmDialog(
        icon: Icons.logout_rounded,
        title: AppStrings.logout.tr,
        question: AppStrings.logoutConfirmQuestion.tr,
        description: AppStrings.logoutConfirmDescription.tr,
        cancelText: AppStrings.cancel.tr,
        primaryText: AppStrings.logout.tr,
        onPrimary: onLogout,
      ),
      barrierDismissible: false,
    );
  }

  /// Delete account confirmation dialog (Figma: icon+title row, question, description).
  static void showDeleteAccountConfirm({VoidCallback? onDelete}) {
    Get.dialog(
      AppConfirmDialog(
        icon: Icons.delete_outline_rounded,
        iconSvg: AppImages.deleteSvg,
        title: AppStrings.deleteAccount.tr,
        question: AppStrings.deleteAccountConfirmQuestion.tr,
        description: AppStrings.deleteAccountConfirmDescription.tr,
        cancelText: AppStrings.cancel.tr,
        primaryText: AppStrings.deleteButton.tr,
        onPrimary: onDelete,
      ),
      barrierDismissible: false,
    );
  }
}
