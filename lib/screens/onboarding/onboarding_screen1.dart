import 'package:flutter/material.dart';
import '../../widgets/onboardingcard.dart';
import '../../core/constants/app_colors.dart';
import 'onboarding_screen2.dart';
import '../../widgets/custom_button.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  final List<String> images1 = [
    'assets/spiderman.jpg',
    'assets/batman.jpg',
    'assets/camera.jpg',
    'assets/chuckey.jpg',
  ];

  final List<String> images2 = [
    'assets/wdc.jpg',
    'assets/wb.jpg',
    'assets/man.jpg',
    'assets/joker.jpg',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkGrey,
      body: Container(
        child: SafeArea(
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
              SizedBox(height: 41),
              Container(
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(20),
                  //  color: Colors.white,
                ),
                height: 182,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images1.length,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Onboardingcard(image: images1[index]),
                        SizedBox(width: 10),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 11),
              Container(
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(20),
                  //  color: Colors.white,
                ),
                height: 182,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: images2.length,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Onboardingcard(image: images2[index]),
                        SizedBox(width: 10),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 98),
              SizedBox(
                width: double.infinity,

                child: Column(
                  children: [
                    Text(
                      'Tell us about your',

                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textWhite,
                        height: 1.4,
                      ),
                    ),
                    Text(
                      'favorite movie genres',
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
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreen2(),
                    ),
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
                        color: AppColors.primaryRed,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    SizedBox(width: 5),
                    Container(
                      height: 4,
                      width: 52,
                      decoration: BoxDecoration(
                        color: AppColors.smallboxGrey,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
