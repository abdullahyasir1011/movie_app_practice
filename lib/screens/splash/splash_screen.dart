import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../onboarding/onboarding_screen1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    navigateToOnboarding();
  }

  void navigateToOnboarding() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen1()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryRed,

      body: SafeArea(
        child: Stack(
          children: [
            /// Center Logo
            Center(
              child: Container(
                width: 86,
                height: 86,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Icon(
                  Icons.smart_display_rounded,
                  color: AppColors.primaryRed,
                  size: 45,
                ),
              ),
            ),

            /// Version Text
            const Positioned(
              bottom: 25,
              left: 0,
              right: 0,
              child: Text(
                'Version 1.0.1',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.white, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
