import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_button.dart';
import 'signup_success_screen.dart';
import '../../widgets/socialLoginSection.dart';
import 'sign_in_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? emailError;
  String? passwordError;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.darkGrey,
      body: SafeArea(
        // resizeToAvoidBottomInset: true,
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
            SizedBox(height: 68),
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 26.0),
                child: Text(
                  'Sign Up',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textWhite,
                    height: 1.4,
                  ),
                ),
              ),
            ),
            SizedBox(height: 23),
            CustomTextField(
              hintText: 'E-mail',
              controller: emailController,
              errorText: emailError,
            ),
            SizedBox(height: 14),
            CustomTextField(
              hintText: 'Password',
              icon: Icons.visibility_off_outlined,
              controller: passwordController,
              errorText: passwordError,
              isPassword: true,
            ),
            SizedBox(height: 28),
            CustomButton(
              name: 'Sign Up',
              onTap: () async {
                setState(() {
                  emailError = null;
                  passwordError = null;
                  if (emailController.text.trim().isEmpty) {
                    emailError = 'Email is required';
                  }
                  if (passwordController.text.trim().isEmpty) {
                    passwordError = 'Password is required';
                  }
                  if (passwordController.text.length < 6 &&
                      !passwordController.text.trim().isEmpty) {
                    passwordError = 'Password must be at least 6 characters';
                  }
                  if (emailError != null || passwordError != null) {
                    return;
                  }
                });
                SharedPreferences prefs = await SharedPreferences.getInstance();

                await prefs.setString('email', emailController.text);
                await prefs.setString('password', passwordController.text);
                if (!emailController.text.trim().isEmpty &&
                    !passwordController.text.trim().isEmpty &&
                    passwordController.text.length >= 6) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpSuccessScreen(),
                    ),
                  );
                }
              },
            ),
            SizedBox(height: 12),
            Center(
              child: Container(
                height: 36,
                width: 320,
                child: Text(
                  'By clicking the “sign up” button, you accept the terms of the Privacy Policy',
                  style: TextStyle(
                    color: AppColors.privacyPolicyText,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            SizedBox(height: 28),
            Container(
              height: 101,
              width: 341,
              child: const SocialLoginSection(),
            ),
            Spacer(),
            Center(
              child: Container(
                height: 21,
                width: 234,
                child: Row(
                  children: [
                    Text(
                      'Already have an account? ',
                      style: TextStyle(
                        color: AppColors.privacyPolicyText,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignInScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign In',
                        style: TextStyle(
                          color: AppColors.textWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
