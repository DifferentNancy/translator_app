import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_images.dart';
import '../../constants/app_colors.dart';
import '../../navigation/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _runProgress();
  }

  Future<void> _runProgress() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    Get.offAllNamed(AppRoutes.language);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Center(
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
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: const Center(
                child: CupertinoActivityIndicator(
                  radius: 30,
                  animating: true,
                  color: AppColors.premiumPlanLabel,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
