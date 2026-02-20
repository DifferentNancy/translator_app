import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_images.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../navigation/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _percent = 0;
  Timer? _timer;

  static const List<String> _imagePaths = [
    AppImages.logo,
    AppImages.languageScreenMap,
    AppImages.russiaMap,
    AppImages.onboarding1,
    AppImages.onboarding2,
    AppImages.onboarding3,
    AppImages.searchHome,
    AppImages.homeEmptyIllustration,
    AppImages.upgradePremiumCard,
    AppImages.profileCrown,
    AppImages.profileEdit,
    AppImages.pdfImg,
    AppImages.wordCardBookmark,
    AppImages.wordCardUnbookmark,
    AppImages.wordCardVolume,
    AppImages.searchBarSearchIcon,
    AppImages.searchBarCloseIcon,
    AppImages.navSearch,
    AppImages.navSearchActive,
    AppImages.navSaved,
    AppImages.navSavedActive,
    AppImages.navProfile,
    AppImages.navProfileActive,
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final path in _imagePaths) {
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  void initState() {
    super.initState();
    _runProgress();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _runProgress() async {
    const duration = Duration(seconds: 3);
    const interval = Duration(milliseconds: 90);
    int elapsed = 0;
    _timer = Timer.periodic(interval, (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      elapsed += interval.inMilliseconds;
      final p = (elapsed / duration.inMilliseconds * 100).clamp(0.0, 100.0);
      setState(() => _percent = p.round());
      if (_percent >= 100) t.cancel();
    });
    await Future.delayed(duration);
    if (!mounted) return;
    Get.offAllNamed(AppRoutes.language);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: SizedBox(
                  width: screenSize.width * 0.85,
                  height: screenSize.height * 0.5,
                  child: Image.asset(
                    AppImages.languageScreenMap,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      AppImages.russiaMap,
                      fit: BoxFit.contain,
                      errorBuilder: (context, e, st) => Icon(
                        Icons.map_outlined,
                        size: 80,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: SizedBox(
                width: 60,
                height: 60,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const CupertinoActivityIndicator(
                      radius: 30,
                      animating: true,
                      color: AppColors.premiumPlanLabel,
                    ),
                    Text(
                      '$_percent%',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.premiumPlanLabel,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
