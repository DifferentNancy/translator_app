import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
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

  /// Logout confirmation dialog.
  static void showLogoutConfirm({VoidCallback? onLogout}) {
    Get.dialog(
      AppConfirmDialog(
        icon: Icons.logout_rounded,
        title: AppStrings.logout.tr,
        message: AppStrings.logoutConfirmMessage.tr,
        cancelText: AppStrings.cancel.tr,
        primaryText: AppStrings.logout.tr,
        onPrimary: onLogout,
      ),
      barrierDismissible: false,
    );
  }

  /// Delete account confirmation dialog.
  static void showDeleteAccountConfirm({VoidCallback? onDelete}) {
    Get.dialog(
      AppConfirmDialog(
        icon: Icons.delete_outline_rounded,
        title: AppStrings.deleteAccount.tr,
        message: AppStrings.deleteAccountConfirmMessage.tr,
        cancelText: AppStrings.cancel.tr,
        primaryText: AppStrings.deleteButton.tr,
        onPrimary: onDelete,
      ),
      barrierDismissible: false,
    );
  }
}
