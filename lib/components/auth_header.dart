import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_images.dart';

/// Auth screen header: blue rounded container with logo image and app name below.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final logoSize = (width * 0.30).clamp(80.0, 180.0);
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: logoSize * 0.14),
          decoration: BoxDecoration(
            color: AppColors.backgroundGrey,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Image.asset(
            AppImages.logo,
            width: 144,
            height: 144,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => Text(
              'A⟷Я',
              style: TextStyle(
                fontSize: logoSize * 0.35,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
                fontFamily: AppTextStyles.fontFamily,
              ),
            ),
          ),
        ),

        Text(
          AppStrings.appName.tr,
          textAlign: TextAlign.center,
          style: AppTextStyles.displayLarge.copyWith(
            fontSize: 26,
            fontWeight: FontWeight.w500,
            color: AppColors.textDark,
            letterSpacing: 0.3,
            wordSpacing: 0.3,

            fontFamily: AppTextStyles.fontFamily,
          ),
        ),
      ],
    );
  }
}
