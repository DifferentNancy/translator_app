import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_images.dart';

/// Reusable auth input field with leading icon (SVG or Material) and optional password toggle.
class AuthTextField extends StatelessWidget {
  final String hint;
  final IconData? prefixIcon;
  final String? prefixIconSvg;
  final bool obscureText;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final VoidCallback? onToggleVisibility;
  final String? errorText;

  const AuthTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.prefixIconSvg,
    this.obscureText = false,
    this.onChanged,
    this.keyboardType,
    this.onToggleVisibility,
    this.errorText,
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

  static const Color _errorColor = Color(0xFFB91C1C);

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 60,
          child: Container(
            padding: const EdgeInsets.only(left: 10, right: 8),
            decoration: BoxDecoration(
              color: AppColors.backgroundWhite,
              borderRadius: BorderRadius.circular(12),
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
                  color: AppColors.premiumPlanLabelText,
                  letterSpacing: 0.3,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 18,
                ),
                prefixIcon: _buildPrefixIcon(),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 45,
                  minHeight: 22,
                ),
                suffixIcon: onToggleVisibility != null
                    ? IconButton(
                        icon: SvgPicture.asset(
                          obscureText ? AppImages.hideSvg : AppImages.showSvg,
                          width: 20,
                          height: 20,
                          colorFilter: const ColorFilter.mode(
                            AppColors.textMuted,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: onToggleVisibility,
                      )
                    : null,
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Text(
            errorText!,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: 12,
              color: _errorColor,
            ),
          ),
        ],
      ],
    );
  }
}
