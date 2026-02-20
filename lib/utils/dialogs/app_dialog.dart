import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';

/// Common dialog style: blurred background, white rounded card, Cancel + primary button.
class AppDialog extends StatelessWidget {
  final Widget content;
  final String cancelText;
  final String primaryText;
  final VoidCallback? onCancel;
  final VoidCallback? onPrimary;

  const AppDialog({
    super.key,
    required this.content,
    required this.cancelText,
    required this.primaryText,
    this.onCancel,
    this.onPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          constraints: const BoxConstraints(maxWidth: 400),
          decoration: BoxDecoration(
            color: AppColors.backgroundWhite,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: content,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  children: [
                    Expanded(
                      child: _DialogButton(
                        label: cancelText,
                        isPrimary: false,
                        onPressed: () {
                          Navigator.of(context).pop();
                          onCancel?.call();
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _DialogButton(
                        label: primaryText,
                        isPrimary: true,
                        onPressed: () {
                          Navigator.of(context).pop();
                          onPrimary?.call();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Confirm dialog (Figma): icon + title on one row; question (subtitle); description (body).
class AppConfirmDialog extends StatelessWidget {
  final IconData icon;
  final String? iconSvg;
  final String title;
  final String question;
  final String description;
  final String cancelText;
  final String primaryText;
  final VoidCallback? onPrimary;

  const AppConfirmDialog({
    super.key,
    required this.icon,
    this.iconSvg,
    required this.title,
    required this.question,
    required this.description,
    required this.primaryText,
    this.cancelText = 'Cancel',
    this.onPrimary,
  });

  static Widget _buildSvgIcon(String path) {
    return SvgPicture.asset(
      path,
      width: 28,
      height: 28,
      colorFilter: const ColorFilter.mode(
        AppColors.textDark,
        BlendMode.srcIn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      content: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.borderLight,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: iconSvg != null
                ? _buildSvgIcon(iconSvg!)
                : Icon(icon, size: 28, color: AppColors.textDark),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleMedium.copyWith(fontSize: 20),
                ),
                const SizedBox(height: 12),
                Text(
                  question,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textDark,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      cancelText: cancelText,
      primaryText: primaryText,
      onPrimary: onPrimary,
    );
  }
}

class _DialogButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final VoidCallback onPressed;

  const _DialogButton({
    required this.label,
    required this.isPrimary,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary
              ? AppColors.buttonDark
              : AppColors.borderLight,
          foregroundColor: isPrimary ? Colors.white : AppColors.textDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: 18,
            letterSpacing: 0.3,
            wordSpacing: 0.3,
            color: isPrimary ? Colors.white : AppColors.textDark,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
