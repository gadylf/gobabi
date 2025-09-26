import 'package:flutter/material.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'dart:math';
import 'dart:async';

class FirstSplashScreen extends StatefulWidget {
  const FirstSplashScreen({super.key});

  @override
  State<FirstSplashScreen> createState() => _FirstSplashScreenState();
}

class _FirstSplashScreenState extends State<FirstSplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final double circleSize = 300;
  final double carSize = 70;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // Navigation après 3 secondes
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(
          context,
        ).pushReplacementNamed(AppRouter.secondSplashScreen);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: circleSize,
          height: circleSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: circleSize,
                width: circleSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primaryLight,
                ),
                child: Center(
                  child: Image.asset("assets/images/location_img.png"),
                ),
              ),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  final angle = _controller.value * 2 * pi;
                  final radius =
                      circleSize / 2 - carSize / 2 + 30; // Ajoute 22 pixels
                  final offsetX =
                      radius * cos(angle) + circleSize / 2 - carSize / 2;
                  final offsetY =
                      radius * sin(angle) + circleSize / 2 - carSize / 2;
                  return Positioned(
                    left: offsetX,
                    top: offsetY,
                    child: Transform.rotate(
                      angle: angle + pi / 2,
                      child: Image.asset(
                        'assets/images/car.png',
                        width: carSize,
                        height: carSize,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
