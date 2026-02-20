import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

/// Home app bar language toggle: [English] [pill switch with sliding thumb] [Russian].
/// Track: white with light gray border; thumb: circular, light gray, slides left/right.
class HomeLanguageToggle extends StatelessWidget {
  final bool isEnglish;
  final VoidCallback onToggle;

  const HomeLanguageToggle({required this.isEnglish, required this.onToggle});

  static const double _trackWidth = 52;
  static const double _trackHeight = 28;
  static const double _thumbSize = 22;
  static const double _trackPadding = 3;
  static const double _labelFontSize = 14;
  static const double _labelSpacing = 8;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.english.tr,
          style: AppTextStyles.labelSmall.copyWith(
            fontSize: _labelFontSize,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(width: _labelSpacing),
        GestureDetector(
          onTap: onToggle,
          child: _SwitchTrack(
            isEnglish: isEnglish,
            onToggle: onToggle,
          ),
        ),
        SizedBox(width: _labelSpacing),
        Text(
          AppStrings.russian.tr,
          style: AppTextStyles.labelSmall.copyWith(
            fontSize: _labelFontSize,
            color: AppColors.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _SwitchTrack extends StatelessWidget {
  final bool isEnglish;
  final VoidCallback onToggle;

  const _SwitchTrack({
    required this.isEnglish,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: HomeLanguageToggle._trackWidth,
      height: HomeLanguageToggle._trackHeight,
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(
          HomeLanguageToggle._trackHeight / 2,
        ),
        border: Border.all(
          color: AppColors.borderLight,
          width: 1,
        ),
      ),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(
              begin: isEnglish
                  ? (HomeLanguageToggle._trackWidth -
                      HomeLanguageToggle._trackPadding -
                      HomeLanguageToggle._thumbSize)
                  : HomeLanguageToggle._trackPadding,
              end: isEnglish
                  ? HomeLanguageToggle._trackPadding
                  : (HomeLanguageToggle._trackWidth -
                      HomeLanguageToggle._trackPadding -
                      HomeLanguageToggle._thumbSize),
            ),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            builder: (context, value, child) {
              return Positioned(
                left: value,
                top: (HomeLanguageToggle._trackHeight -
                        HomeLanguageToggle._thumbSize) /
                    2,
                child: Container(
                  width: HomeLanguageToggle._thumbSize,
                  height: HomeLanguageToggle._thumbSize,
                  decoration: BoxDecoration(
                    color: AppColors.paginationDotInactive,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
