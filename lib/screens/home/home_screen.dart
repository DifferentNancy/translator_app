import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/app_images.dart';
import 'home_controller.dart';
import 'widgets/home_language_toggle.dart';
import 'widgets/home_search_tab_content.dart';
import 'widgets/saved_tab_content.dart';
import 'widgets/profile_tab_content.dart';
import 'widgets/home_bottom_nav.dart';

/// Home: Search / Saved / Profile tabs; app bar title and actions depend on tab.
class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Obx(
          () => Text(
            _title(controller.selectedIndex.value),
            style: AppTextStyles.titleLarge.copyWith(
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
              wordSpacing: 0.3,
            ),
          ),
        ),
        titleSpacing: 24,
        actions: [
          Obx(() {
            final i = controller.selectedIndex.value;
            if (i == 2) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppImages.profileCrown,
                    width: 24,
                    height: 24,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.workspace_premium_rounded,
                      size: 24,
                      color: AppColors.premiumPlanLabel,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _ActiveBadge(),
                ],
              );
            }
            if (i == 0)
              return HomeLanguageToggle(
                isEnglish: controller.isEnglish.value,
                onToggle: controller.toggleLanguage,
              );
            return const SizedBox.shrink();
          }),
          const SizedBox(width: 24),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Obx(() {
          switch (controller.selectedIndex.value) {
            case 1:
              return SavedTabContent(controller: controller);
            case 2:
              return ProfileTabContent();
            default:
              return HomeSearchTabContent(controller: controller);
          }
        }),
      ),
      bottomNavigationBar: HomeBottomNav(controller: controller),
    );
  }

  String _title(int index) {
    switch (index) {
      case 1:
        return AppStrings.savedWordsTitle.tr;
      case 2:
        return AppStrings.profileTitle.tr;
      default:
        return AppStrings.homeTitle.tr;
    }
  }
}

class _ActiveBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.positiveGreen,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppImages.profileCrown,
            width: 16,
            height: 16,
            errorBuilder: (_, __, ___) =>
                Icon(Icons.check_rounded, size: 14, color: Colors.white),
          ),
          const SizedBox(width: 4),
          Text(
            AppStrings.active.tr,
            style: AppTextStyles.labelSmall.copyWith(
              color: Colors.white,
              fontSize: 14,
              letterSpacing: 0.3,
              wordSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
