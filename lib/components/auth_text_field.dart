import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

/// Reusable auth input field with leading icon (SVG or Material) and optional password toggle.
class AuthTextField extends StatelessWidget {
  final String hint;
  final IconData? prefixIcon;
  final String? prefixIconSvg;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final VoidCallback? onToggleVisibility;

  const AuthTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.prefixIconSvg,
    this.obscureText = false,
    this.onChanged,
    this.keyboardType,
    this.onToggleVisibility,
  });

  Widget? _buildPrefixIcon() {
    if (prefixIconSvg != null) {
      return SvgPicture.asset(
        prefixIconSvg!,
        width: 12,
        height: 12,

        colorFilter: const ColorFilter.mode(
          AppColors.buttonDark,
          BlendMode.srcIn,
        ),
      );
    }
    if (prefixIcon != null) {
      return Icon(prefixIcon, size: 12, color: AppColors.buttonDark);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Container(
        padding: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: TextField(
          obscureText: obscureText,
          onChanged: onChanged,
          keyboardType: keyboardType ?? TextInputType.text,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textDark,
            fontSize: 17,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              fontSize: 17,
              color: AppColors.buttonDark,
              letterSpacing: 0.3,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),
            prefixIcon: _buildPrefixIcon(),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 26,
              minHeight: 26,
            ),
            suffixIcon: onToggleVisibility != null
                ? IconButton(
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_rounded
                          : Icons.visibility_rounded,
                      size: 24,
                      color: AppColors.textMuted,
                    ),
                    onPressed: onToggleVisibility,
                  )
                : null,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}
