import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../constants/app_images.dart';
import '../../../utils/dialogs/app_dialogs.dart';

/// Profile tab matching Figma: user card (crown, edit icon), Submit a Word (light blue), menu as white cards, dialogs.
class ProfileTabContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _UserCard(),
          const SizedBox(height: 18),
          _SubmitWordButton(onTap: () => AppDialogs.showSubmitWord()),
          const SizedBox(height: 24),
          _ProfileMenuCardWithDividers(
            children: [
              _ProfileRow(
                icon: Icons.info_outline_rounded,
                label: AppStrings.aboutUs,
                onTap: () {},
              ),
              _ProfileRow(
                icon: Icons.description_outlined,
                iconSvg: AppImages.termsConditionSvg,
                label: AppStrings.termsAndConditions,
                onTap: () {},
              ),
              _ProfileRow(
                icon: Icons.shield_outlined,
                iconSvg: AppImages.privacySvg,
                label: AppStrings.privacyPolicy,
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ProfileMenuCardWithDividers(
            children: [
              _ProfileRow(
                icon: Icons.logout_rounded,
                iconSvg: AppImages.logoutSvg,
                label: AppStrings.logout,
                onTap: () => AppDialogs.showLogoutConfirm(),
              ),
              _ProfileRow(
                icon: Icons.delete_outline_rounded,
                iconSvg: AppImages.deleteSvg,
                label: AppStrings.deleteAccount,
                onTap: () => AppDialogs.showDeleteAccountConfirm(),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            '${AppStrings.appVersion.tr}: 0.1.0',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textMuted.withValues(alpha: 0.5),
              fontSize: 22,
              letterSpacing: 0.3,
              wordSpacing: 0.3,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.backgroundGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: EdgeInsets.all(40),

                decoration: BoxDecoration(
                  color: AppColors.borderLight,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    'WJ',
                    style: AppTextStyles.titleMedium.copyWith(fontSize: 30),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Walter Jackson',
                  style: AppTextStyles.titleMedium.copyWith(
                    fontSize: 19,
                    wordSpacing: 0.9,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'walterjackson@gmail.com',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontSize: 18,
                    wordSpacing: 0.9,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: ElevatedButton.icon(
                    iconAlignment: IconAlignment.start,
                    onPressed: () {},
                    icon: Image.asset(
                      AppImages.profileEdit,
                      width: 16,
                      height: 16,
                      color: Colors.white,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.edit_rounded,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                    label: Text(
                      AppStrings.edit.tr,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                        fontSize: 18,
                        letterSpacing: 0.3,
                        wordSpacing: 0.3,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.premiumPlanLabel,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmitWordButton extends StatelessWidget {
  final VoidCallback onTap;

  const _SubmitWordButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ElevatedButton.icon(
        iconAlignment: IconAlignment.end,
        onPressed: onTap,

        label: Text(
          AppStrings.submitAWord.tr,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: 18,
            letterSpacing: 0.9,
            wordSpacing: 0.9,
          ),
        ),

        icon: const Icon(Icons.arrow_forward_rounded, size: 20),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.searchBarBackground,
          foregroundColor: AppColors.premiumPlanLabel,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: AppColors.premiumPlanLabel),
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}

class _ProfileMenuCardWithDividers extends StatelessWidget {
  final List<Widget> children;

  const _ProfileMenuCardWithDividers({required this.children});

  @override
  Widget build(BuildContext context) {
    final list = <Widget>[];
    for (var i = 0; i < children.length; i++) {
      if (i > 0) {
        list.add(
          Divider(
            height: 1,
            thickness: 1,
            color: AppColors.borderLight,
            indent: 42,
            endIndent: 16,
          ),
        );
      }
      list.add(children[i]);
    }
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderLight),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: list),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String? iconSvg;
  final String label;
  final VoidCallback onTap;

  const _ProfileRow({
    required this.icon,
    this.iconSvg,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final leading = iconSvg != null
        ? SvgPicture.asset(
            iconSvg!,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(AppColors.textMuted, BlendMode.srcIn),
          )
        : Icon(icon, size: 22, color: AppColors.textMuted);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            leading,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label.tr,
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.buttonDark,
                  fontSize: 18,
                  wordSpacing: 0.9,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.buttonDark,
            ),
          ],
        ),
      ),
    );
  }
}
