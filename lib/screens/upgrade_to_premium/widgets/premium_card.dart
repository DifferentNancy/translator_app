import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class PremiumCard extends StatelessWidget {
  final String title;
  final String price;

  const PremiumCard({required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.backgroundWhite,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: AppColors.textDark.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 17, 24, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.titleMedium.copyWith(
                    fontSize: 19,

                    letterSpacing: 0.3,
                    wordSpacing: 0.3,
                    color: AppColors.premiumPlanLabel,
                  ),
                ),
                Text(
                  price,
                  style: AppTextStyles.displayLarge.copyWith(fontSize: 24),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Bullet(text: AppStrings.featureFullDatabase.tr),
                _Bullet(text: AppStrings.featurePersonalDict.tr),
                _Bullet(text: AppStrings.featureAdFree.tr),
              ],
            ),
          ),
          SizedBox(
            height: 48,
            width: double.infinity,
            child: ClipRect(
              clipBehavior: Clip.hardEdge,
              child: CustomPaint(
                painter: _PremiumCardWavePainter(),
                size: const Size(double.infinity, 48),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, left: 8),
      child: Text(
        '• $text',
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.buttonDark,
          fontSize: 16,
          height: 1.2,
          letterSpacing: 0.3,
          wordSpacing: 0.3,
        ),
      ),
    );
  }
}

/// Figma: two-tone wave at bottom of premium card — darker navy behind, lighter grey-blue on top.
class _PremiumCardWavePainter extends CustomPainter {
  /// Darker navy (bottom layer).
  static const Color _waveDark = Color(0xFF1E2A38);

  /// Lighter muted grey-blue (top layer). Figma #345D88.
  static const Color _waveLight = Color(0xFF345D88);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Bottom layer: darker navy wave.
    final pathDark = Path();
    pathDark.moveTo(0, h);
    pathDark.quadraticBezierTo(w * 0.25, h - 22, w * 0.5, h - 12);
    pathDark.quadraticBezierTo(w * 0.75, h - 2, w, h - 18);
    pathDark.lineTo(w, h);
    pathDark.lineTo(0, h);
    pathDark.close();
    canvas.drawPath(pathDark, Paint()..color = _waveDark);

    // Top layer: lighter grey-blue wave (slightly higher for layered effect).
    final pathLight = Path();
    pathLight.moveTo(0, h);
    pathLight.quadraticBezierTo(w * 0.3, h - 16, w * 0.5, h - 8);
    pathLight.quadraticBezierTo(w * 0.7, h, w, h - 12);
    pathLight.lineTo(w, h);
    pathLight.lineTo(0, h);
    pathLight.close();
    canvas.drawPath(pathLight, Paint()..color = _waveLight);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
