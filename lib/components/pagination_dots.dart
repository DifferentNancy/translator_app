import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Pagination dots for onboarding (Figma): active = dark blue oval, inactive = light gray circles.
class PaginationDots extends StatelessWidget {
  final int count;
  final int currentIndex;
  final Color? activeColor;
  final Color? inactiveColor;

  const PaginationDots({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeColor,
    this.inactiveColor,
  });

  /// Figma: active dot is oval (capsule), inactive are small circles.
  static const double _inactiveSize = 10;
  static const double _activeWidth = 36;
  static const double _activeHeight = 11;
  static const double _spacing = 10;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final isActive = i == currentIndex;
        return Container(
          margin: EdgeInsets.only(
            left: i == 0 ? 0 : _spacing / 2,
            right: i == count - 1 ? 0 : _spacing / 2,
          ),
          width: isActive ? _activeWidth : _inactiveSize,
          height: isActive ? _activeHeight : _inactiveSize,
          decoration: BoxDecoration(
            shape: isActive ? BoxShape.rectangle : BoxShape.circle,
            borderRadius: isActive
                ? BorderRadius.circular(_activeHeight / 2)
                : null,
            color: isActive
                ? (activeColor ?? AppColors.paginationDotActive)
                : (inactiveColor ?? AppColors.paginationDotInactive),
          ),
        );
      }),
    );
  }
}
