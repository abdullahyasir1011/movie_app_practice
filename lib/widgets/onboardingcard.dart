import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class Onboardingcard extends StatefulWidget {
  final String image;
  const Onboardingcard({super.key, required this.image});

  @override
  State<Onboardingcard> createState() => _OnboardingcardState();
}

class _OnboardingcardState extends State<Onboardingcard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 182,
      width: 133,
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.circular(20),
        color: AppColors.darkGrey,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(widget.image, fit: BoxFit.cover),
      ),
    );
  }
}
