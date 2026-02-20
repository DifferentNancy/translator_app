import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:translator_app/constants/app_text_styles.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_images.dart';
import '../home_controller.dart';

/// Bottom nav with SVG or PNG icons (fallback to Material icons).
class HomeBottomNav extends StatelessWidget {
  final HomeController controller;

  const HomeBottomNav({required this.controller});

  Widget _navIcon(String assetPath, IconData icon, bool isActive) {
    final color = isActive ? Colors.white : AppColors.textMuted;
    final child = assetPath.endsWith('.svg')
        ? SvgPicture.asset(
            assetPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          )
        : Image.asset(
            assetPath,
            width: 22,
            height: 22,
            color: color,
            errorBuilder: (_, __, ___) => Icon(icon, size: 22, color: color),
          );

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isActive ? AppColors.premiumPlanLabel : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final i = controller.selectedIndex.value;
      return Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundWhite,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: i,
          onTap: controller.setSelectedIndex,
          backgroundColor: AppColors.backgroundWhite,
          elevation: 0,
          selectedItemColor: AppColors.premiumPlanLabel,
          unselectedItemColor: AppColors.buttonDark,
          unselectedIconTheme: IconThemeData(color: AppColors.buttonDark),
          type: BottomNavigationBarType.fixed,
          iconSize: 26,
          selectedFontSize: 14,
          unselectedFontSize: 14,
          selectedLabelStyle: AppTextStyles.bodyMedium.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
          items: [
            BottomNavigationBarItem(
              icon: _navIcon(AppImages.searchSvg, Icons.search_rounded, i == 0),
              activeIcon: _navIcon(
                AppImages.searchSvg,
                Icons.search_rounded,
                true,
              ),
              label: AppStrings.search.tr,
            ),
            BottomNavigationBarItem(
              icon: _navIcon(
                AppImages.savedSvg,
                Icons.favorite_border_rounded,
                i == 1,
              ),
              activeIcon: _navIcon(
                AppImages.savedSvg,
                Icons.favorite_rounded,
                true,
              ),
              label: AppStrings.saved.tr,
            ),
            BottomNavigationBarItem(
              icon: _navIcon(
                AppImages.profileSvg,
                Icons.person_outline_rounded,
                i == 2,
              ),
              activeIcon: _navIcon(
                AppImages.profileSvg,
                Icons.person_rounded,
                true,
              ),
              label: AppStrings.profile.tr,
            ),
          ],
        ),
      );
    });
  }
}
