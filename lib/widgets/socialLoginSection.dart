import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../core/constants/app_colors.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// OR SECTION
        Row(
          children: [
            Expanded(child: Container(height: 1, color: Colors.grey.shade700)),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                'or',
                style: TextStyle(
                  color: Color.fromRGBO(212, 212, 212, 1),
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            Expanded(child: Container(height: 1, color: Colors.grey.shade700)),
          ],
        ),

        SizedBox(height: 29),

        /// SOCIAL BUTTONS
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// FACEBOOK
            Container(
              width: 105,
              height: 51,

              decoration: BoxDecoration(
                color: AppColors.smallboxGrey,

                borderRadius: BorderRadius.circular(16),
              ),

              child: const Center(
                child: FaIcon(
                  FontAwesomeIcons.facebook,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),

            /// GOOGLE
            Container(
              width: 105,
              height: 51,

              decoration: BoxDecoration(
                color: AppColors.smallboxGrey,

                borderRadius: BorderRadius.circular(16),
              ),

              child: const Center(
                child: FaIcon(
                  FontAwesomeIcons.google,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),

            /// APPLE
            Container(
              width: 105,
              height: 51,

              decoration: BoxDecoration(
                color: AppColors.smallboxGrey,

                borderRadius: BorderRadius.circular(16),
              ),

              child: const Center(
                child: FaIcon(
                  FontAwesomeIcons.apple,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
