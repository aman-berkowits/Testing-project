import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_controller.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _stripAnimationController;
  late AnimationController _logoAnimationController;
  late AnimationController _fullBlurController;

  late List<Animation<double>> _stripAnimations;
  late List<Animation<double>> _stripBlurAnimations;
  late Animation<double> _logoScale;
  late Animation<double> _fullScreenBlur;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimation();
  }

  void _initializeAnimations() {
    // Strip animation controller - for shrinking strips
    _stripAnimationController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    // Logo transition controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    // Full blur controller for final screen blur
    _fullBlurController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Different final sizes for each strip (based on screenshot analysis)
    final stripEndSizes = [0.15, 0.35, 0.20, 0.40, 0.25, 0.30];

    // Create individual animations for each strip with different sizes
    _stripAnimations = List.generate(6, (index) {
      return Tween<double>(
        begin: 1.0, // Start at full height
        end: stripEndSizes[index], // Different end size for each strip
      ).animate(CurvedAnimation(
        parent: _stripAnimationController,
        curve: Interval(
          index * 0.12, // Start time for each strip
          0.3 + (index * 0.12), // End time for each strip
          curve: Curves.easeInOut,
        ),
      ));
    });

    // Individual blur animations for each strip - synchronized with strip animation
    _stripBlurAnimations = List.generate(6, (index) {
      return Tween<double>(
        begin: 0.0,
        end: 8.0, // Strong blur effect for visibility
      ).animate(CurvedAnimation(
        parent: _stripAnimationController,
        curve: Interval(
          index * 0.12, // Start exactly when strip starts animating
          0.3 + (index * 0.12), // End when strip animation completes
          curve: Curves.easeInOut,
        ),
      ));
    });

    // Logo scale animation - grows when full blur appears
    _logoScale = Tween<double>(
      begin: 0.5, // Start at smaller size
      end: 1.2,   // Grow to larger size when blur appears
    ).animate(CurvedAnimation(
      parent: _fullBlurController,
      curve: Curves.easeOut,
    ));

    // Full screen blur effect
    _fullScreenBlur = Tween<double>(
      begin: 0.0,
      end: 15.0,
    ).animate(CurvedAnimation(
      parent: _fullBlurController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimation() async {
    // Wait a moment to show initial state
    await Future.delayed(const Duration(milliseconds: 500));

    // Start strip animations
    _stripAnimationController.forward();

    // Start logo transition when strips are mostly done
    await Future.delayed(const Duration(milliseconds: 1500));
    _logoAnimationController.forward();

    // Start full screen blur much sooner - reduced delay
    await Future.delayed(const Duration(milliseconds: 1000));
    _fullBlurController.forward();
  }

  @override
  void dispose() {
    _stripAnimationController.dispose();
    _logoAnimationController.dispose();
    _fullBlurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Get.put(SplashScreenController());
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(

        animation: Listenable.merge([
          _stripAnimationController,
          _logoAnimationController,
          _fullBlurController,
        ]),
        builder: (context, child) {
          return Stack(
            children: [
              // Company logo - positioned above everything, scales when blur appears
              if (!(_fullScreenBlur.value > 0))
              Center(
                child: Transform.scale(
                  scale: _logoScale.value,
                  child: Image.asset(
                    'assets/images/big_logo.png',
                    width: 200,
                    height: 120,
                  ),
                ),
              ),
              // Color strips
              ...List.generate(6, (index) {
                final colors = [
                  SplashScreenController.color2,
                  SplashScreenController.color3,
                  SplashScreenController.color5,
                  SplashScreenController.color4,
                  SplashScreenController.color1,
                  SplashScreenController.color6,
                ];

                return _buildColorStrip(
                  color: colors[index],
                  heightAnimation: _stripAnimations[index],
                  blurAnimation: _stripBlurAnimations[index],
                  index: index,
                  screenWidth: screenWidth,
                  screenHeight: screenHeight,
                );
              }),

              // Full screen blur overlay
              if (_fullScreenBlur.value > 0)
                BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: _fullScreenBlur.value,
                    sigmaY: _fullScreenBlur.value,
                  ),
                  child: Container(
                    width: screenWidth,
                    height: screenHeight,
                    color: Colors.white.withValues(alpha: 0.1),
                  ),
                ),

              if (_fullScreenBlur.value > 0)
              Center(
                child: Transform.scale(
                  scale: _logoScale.value,
                  child: Image.asset(
                    'assets/images/big_logo.png',
                    width: 200,
                    height: 120,
                  ),
                ),
              ),


            ],
          );
        },
      ),
    );
  }

  Widget _buildColorStrip({
    required Color color,
    required Animation<double> heightAnimation,
    required Animation<double> blurAnimation,
    required int index,
    required double screenWidth,
    required double screenHeight,
  }) {
    final stripWidth = screenWidth / 6;
    final stripHeight = screenHeight * heightAnimation.value;

    // Alternate direction: even indices animate from top, odd from bottom
    final isEvenIndex = index % 2 == 0;
    final topPosition = isEvenIndex
        ? 0.0 // Top-down animation
        : screenHeight - stripHeight; // Bottom-up animation

    // Determine which side should have rounded corners (facing center)
    BorderRadius borderRadius = BorderRadius.zero;
    if (blurAnimation.value > 0) {
      if (index % 2 == 0) {
        // Left side strips - round right edge (facing center)
        borderRadius = const BorderRadius.only(
          bottomRight: Radius.circular(35.0),
          bottomLeft: Radius.circular(35.0),
        );
      } else {
        // Right side strips - round left edge (facing center)
        borderRadius = const BorderRadius.only(
          topLeft: Radius.circular(35.0),
          topRight: Radius.circular(35.0),
        );
      }
    }

    return Positioned(
      left: index * stripWidth,
      top: topPosition,
      child: Container(
        width: stripWidth,
        height: stripHeight,
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Stack(
            children: [
              // Base strip
              Container(
                width: stripWidth,
                height: stripHeight,
                decoration: BoxDecoration(
                  color: color,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      color.withValues(alpha: 0.9),
                      color,
                      color.withValues(alpha: 0.9),
                    ],
                  ),
                ),
              ),
              // Enhanced blur effect during animation
              if (blurAnimation.value > 0)
                ClipRRect(
                  borderRadius: borderRadius,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(
                      sigmaX: blurAnimation.value,
                      sigmaY: blurAnimation.value,
                    ),
                    child: Container(
                      width: stripWidth,
                      height: stripHeight,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.8),
                        borderRadius: borderRadius,
                      ),
                    ),
                  ),
                ),
              // Additional blur overlay for more visible effect
              if (blurAnimation.value > 0)
                ClipRRect(
                  borderRadius: borderRadius,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: blurAnimation.value * 2,
                      sigmaY: blurAnimation.value * 2,
                    ),
                    child: Container(
                      width: stripWidth,
                      height: stripHeight,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: borderRadius,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}