import 'package:flutter/material.dart';
import 'package:ui_practice/core/constants/app_colors.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpSuccessScreen extends StatefulWidget {
  const SignUpSuccessScreen({super.key});

  @override
  State<SignUpSuccessScreen> createState() => _SignUpSuccessScreenState();
}

class _SignUpSuccessScreenState extends State<SignUpSuccessScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  String? nameError;
  String? phoneError;
  String? cityError;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 100),

              /// TITLE
              const Text(
                'Sign up successfully!',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 9),

              /// SUBTITLE
              Text(
                'Tell us more about you',
                style: TextStyle(
                  color: AppColors.privacyPolicyText,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 20),

              /// NAME
              CustomTextField(
                hintText: 'Your name',
                controller: nameController,
                errorText: nameError,
              ),

              const SizedBox(height: 9),

              /// PHONE
              CustomTextField(
                hintText: 'Your phone number',
                controller: phoneController,
                errorText: phoneError,
              ),

              const SizedBox(height: 9),

              /// CITY
              CustomTextField(
                hintText: 'Current City/pincode',
                controller: cityController,
                errorText: cityError,
              ),

              const Spacer(),

              /// BUTTON
              CustomButton(
                name: 'Continue',
                onTap: () async {
                  if (nameController.text.trim().isEmpty) {
                    setState(() {
                      nameError = 'Name is required';
                    });
                    // return;
                  }
                  if (phoneController.text.trim().isEmpty) {
                    setState(() {
                      phoneError = 'Phone number is required';
                    });
                    // return;
                  }
                  if (cityController.text.trim().isEmpty) {
                    setState(() {
                      cityError = 'City is required';
                    });
                    //  return;
                  }
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();

                  await prefs.setString('name', nameController.text);
                  await prefs.setString('phone', phoneController.text);
                  await prefs.setString('city', cityController.text);

                  await prefs.setBool('isLoggedIn', true);
                  if (nameController.text.trim().isNotEmpty &&
                      phoneController.text.trim().isNotEmpty &&
                      cityController.text.trim().isNotEmpty) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  }
                },
              ),

              const SizedBox(height: 51),
            ],
          ),
        ),
      ),
    );
  }
}
