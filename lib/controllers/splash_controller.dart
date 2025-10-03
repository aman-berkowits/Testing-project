import 'dart:ui';
import 'package:get/get.dart';
import '../screens/introduction_screen.dart';

class SplashScreenController extends GetxController {
  static const Color color1 = Color(0xFFE8C7CF);
  static const Color color2 = Color(0xFF7DD1B8);
  static const Color color3 = Color(0xFFFAB5AB);
  static const Color color4 = Color(0xFFFBC094);
  static const Color color5 = Color(0xFF91D8F7);
  static const Color color6 = Color(0xFFF9E93B);

  // Animation duration constants
  static const int colorAnimationDuration = 3000;
  static const int logoAnimationDuration = 1500;
  static const int blurAnimationDuration = 2000;
  static const int totalSplashDuration = 4000;

  @override
  void onInit() {
    super.onInit();
    _navigateAfterSplash();
  }

  void _navigateAfterSplash() async {
    await Future.delayed(const Duration(milliseconds: totalSplashDuration));
    // Navigate to introduction screen
    Get.off(() => const IntroductionScreenPage());
  }
}

