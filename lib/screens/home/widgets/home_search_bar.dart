import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import '../home_controller.dart';

class HomeSearchBar extends StatelessWidget {
  final HomeController controller;

  const HomeSearchBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final hasText = controller.searchQuery.value.isNotEmpty;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.searchBarBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: TextField(
          controller: controller.textEditingController,
          decoration: InputDecoration(
            hintText: AppStrings.searchHere.tr,
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted.withValues(alpha: 0.5),
              fontSize: 18,
              letterSpacing: 0.3,
              wordSpacing: 0.3,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 14, right: 10),
              child: SvgPicture.asset(
                AppImages.searchSvg,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(
                  AppColors.buttonDark,
                  BlendMode.srcIn,
                ),
              ),
            ),
            suffixIcon: hasText
                ? IconButton(
                    icon: Image.asset(
                      AppImages.searchBarCloseIcon,
                      width: 20,
                      height: 20,
                      color: AppColors.textMuted,
                      errorBuilder: (_, __, ___) => Icon(
                        Icons.cancel_rounded,
                        size: 20,
                        color: AppColors.textMuted,
                      ),
                    ),
                    onPressed: controller.clearSearch,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
        ),
      );
    });
  }
}
