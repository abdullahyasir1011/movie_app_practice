import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_genres.dart';
import '../../widgets/custom_button.dart';
import '../auth/sign_up_screen.dart';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  State<OnboardingScreen2> createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGrey,

      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 5),

            Align(
              alignment: Alignment.topRight,

              child: Padding(
                padding: EdgeInsets.only(right: 15),

                child: Text(
                  ' skip ',

                  style: TextStyle(color: AppColors.textSkip, fontSize: 16),
                ),
              ),
            ),

            SizedBox(height: 164),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Container(child: CustomGenres()),
            ),
            SizedBox(height: 204),
            SizedBox(
              width: double.infinity,

              child: Column(
                children: [
                  Text(
                    'Select the genres you',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textWhite,
                      height: 1.4,
                    ),
                  ),
                  Text(
                    'would like to watch',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textWhite,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 54),
            CustomButton(
              name: 'Next',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpScreen()),
                );
              },
            ),
            SizedBox(height: 21),
            Container(
              width: 109,
              height: 4,
              child: Row(
                children: [
                  Container(
                    height: 4,
                    width: 52,
                    decoration: BoxDecoration(
                      color: AppColors.smallboxGrey,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 5),
                  Container(
                    height: 4,
                    width: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primaryRed,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
