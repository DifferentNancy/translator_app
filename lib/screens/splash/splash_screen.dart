import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constants/app_images.dart';
import '../../constants/app_theme.dart';
import '../../navigation/app_routes.dart';


/// Splash screen: Russia map image, loading indicator. No binding.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
    _runProgress();
  }

  Future<void> _runProgress() async {
    const totalDuration = Duration(seconds: 3);
    const updateInterval = Duration(milliseconds: 50);
    final steps = totalDuration.inMilliseconds / updateInterval.inMilliseconds;
    final increment = 1.0 / steps;

    for (int i = 0; i <= steps; i++) {
      if (!mounted) return;
      setState(() => progress = (i * increment).clamp(0.0, 1.0));
      await Future.delayed(updateInterval);
    }
    if (!mounted) return;
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: AppTheme.backgroundGrey,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 3,
              child: Center(
                child: _buildRussiaMap(screenSize),
              ),
            ),
            SizedBox(height: screenSize.height * 0.04),
            _buildLoadingIndicator(),
            SizedBox(height: screenSize.height * 0.08),
          ],
        ),
      ),
    );
  }

  Widget _buildRussiaMap(Size screenSize) {
    return SizedBox(
      width: screenSize.width * 0.85,
      height: screenSize.height * 0.5,
      child: Image.asset(
        AppImages.russiaMap,
        fit: BoxFit.contain,
      ),
    );
  }

 Widget _buildLoadingIndicator() {
  return Column(
    children: [
      SizedBox(
        width: 45,
        height: 45,
        child: CircularProgressIndicator(
          value: progress,
          strokeWidth: 4,
          color: AppTheme.primaryBlue,
          backgroundColor: Colors.grey.shade300,
        ),
      ),
      const SizedBox(height: 12),
      Text("${(progress * 100).toInt()}%"),
    ],
  );
}

}
