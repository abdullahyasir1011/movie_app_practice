import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/socialLoginSection.dart';
import 'sign_up_screen.dart';
import '../home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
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
                  'Sign In',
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
              name: 'Sign In',
              onTap: () async {
                setState(() {
                  emailError = null;
                  passwordError = null;
                  if (emailController.text.trim().isEmpty) {
                    emailError = 'Email is required';
                    passwordError = 'Invalid email or password';
                  }
                  if (passwordController.text.trim().isEmpty) {
                    passwordError = 'Password is required';
                  }
                  if (emailError != null || passwordError != null) {
                    return;
                  }
                });
                SharedPreferences prefs = await SharedPreferences.getInstance();

                String? savedEmail = prefs.getString('email');
                String? savedPassword = prefs.getString('password');

                if (emailController.text.isEmpty ||
                    passwordController.text.isEmpty) {
                  return;
                }
                if (emailController.text == savedEmail &&
                    passwordController.text == savedPassword) {
                  await prefs.setBool('isLoggedIn', true);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                } else {
                  setState(() {
                    passwordError = 'Invalid email or password';
                  });
                }
              },
            ),
            SizedBox(height: 14),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 32.0),
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    color: AppColors.textSkip,
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
            Container(
              height: 101,
              width: 341,
              child: const SocialLoginSection(),
            ),
            SizedBox(height: 208),
            Center(
              child: Container(
                height: 21,
                width: 234,
                child: Row(
                  children: [
                    Text(
                      'Don\'t have an account? ',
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
                            builder: (context) => const SignUpScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Sign Up',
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
