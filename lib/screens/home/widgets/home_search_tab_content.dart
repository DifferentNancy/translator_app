import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import 'home_search_bar.dart';
import 'home_empty_state.dart';
import 'home_suggestion_row.dart';
import '../home_controller.dart';

class HomeSearchTabContent extends StatelessWidget {
  final HomeController controller;

  const HomeSearchTabContent({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
          child: HomeSearchBar(controller: controller),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: GestureDetector(
            onTap: controller.onHistoryTap,
            child: Row(
              children: [
                SizedBox(
                  width: 22,
                  height: 22,
                  child: SvgPicture.asset(
                    AppImages.timeSvg,
                    width: 22,
                    height: 22,
                    colorFilter: ColorFilter.mode(
                      AppColors.textMuted,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  AppStrings.history.tr,
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: 18,
                    color: AppColors.textMuted,
                    letterSpacing: 0.3,
                    wordSpacing: 0.3,
                  ),
                ),
                SizedBox(width: 10),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 14,
                  color: AppColors.textMuted.withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Expanded(
          child: Obx(() {
            final query = controller.searchQuery.value.trim();
            final suggestions = controller.suggestions;
            if (query.isEmpty) return HomeEmptyState();
            if (suggestions.isEmpty) {
              return Center(
                child: Text(
                  'No results for "$query"',
                  style: AppTextStyles.bodyMedium,
                ),
              );
            }
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: AppColors.backgroundWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                itemCount: suggestions.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.borderLight,
                  indent: 16,
                  endIndent: 16,
                ),
                itemBuilder: (context, index) {
                  final word = suggestions[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: HomeSuggestionRow(
                      word: word,
                      prefix: query,
                      onTap: () => controller.onSuggestionTap(word),
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
