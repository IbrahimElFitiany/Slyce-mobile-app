import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _loopController;

  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _glowPulse;

  // Brand palette
  static const Color _creamBg = Color(0xFFFFFAF0);
  static const Color _slyceGreen = Color(0xFF4CB050);
  static const Color _slyceDeepGreen = Color(0xFF21A326);
  static const Color _charcoal = Color(0xFF333333);

  @override
  void initState() {
    super.initState();

    // 1. One-shot entrance animation
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 750),
    );

    _logoFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.75, curve: Curves.easeOut),
    );

    _logoScale = Tween<double>(begin: 0.90, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeOutBack,
      ),
    );

    // 2. Continuous ambient loop for glow + sweeping progress bar
    _loopController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _glowPulse = Tween<double>(begin: 0.88, end: 1.12).animate(
      CurvedAnimation(
        parent: _loopController,
        curve: Curves.easeInOutSine,
      ),
    );

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _creamBg,
      body: Stack(
        children: [
          // Subtle ambient radial glow centered behind the logo
          Center(
            child: AnimatedBuilder(
              animation: _glowPulse,
              builder: (context, child) {
                return Transform.scale(
                  scale: _glowPulse.value,
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          _slyceGreen.withValues(alpha: 0.14),
                          _slyceGreen.withValues(alpha: 0.04),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Center Brand Logo
          Center(
            child: FadeTransition(
              opacity: _logoFade,
              child: ScaleTransition(
                scale: _logoScale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Image.asset(
                    'assets/images/Slyce-logo.png', // Update to match your pubspec asset path
                    width: 220,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          // Bottom minimal status + sleek indeterminate pill loader
          Positioned(
            left: 0,
            right: 0,
            bottom: 64,
            child: FadeTransition(
              opacity: _logoFade,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SweepingProgressBar(
                    controller: _loopController,
                    primaryColor: _slyceGreen,
                    accentColor: _slyceDeepGreen,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Preparing your meals...',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.2,
                      color: _charcoal.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SweepingProgressBar extends StatelessWidget {
  final AnimationController controller;
  final Color primaryColor;
  final Color accentColor;

  const _SweepingProgressBar({
    required this.controller,
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    const double trackWidth = 148;
    const double indicatorWidth = 54;

    return Container(
      width: trackWidth,
      height: 5,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
      ),
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final double curved = Curves.easeInOutCubic.transform(controller.value);
          final double leftOffset = curved * (trackWidth - indicatorWidth);

          return Stack(
            children: [
              Positioned(
                left: leftOffset,
                top: 0,
                bottom: 0,
                width: indicatorWidth,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: LinearGradient(
                      colors: [primaryColor, accentColor],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}