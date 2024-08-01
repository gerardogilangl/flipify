import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class SignupTermsText extends StatelessWidget {
  const SignupTermsText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: 'By selecting Agree and continue,\nI agree to ',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 14,
          color: Colors.black,
        ),
        children: <TextSpan>[
          TextSpan(
              text: 'Terms of Service, Payments Terms of\nService',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 12,
                color: MainColors.primaryPurple,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.bold,
              )),
          TextSpan(
            text: ' and ',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          TextSpan(
              text: 'Notification Policy',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 12,
                color: MainColors.primaryPurple,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.bold,
              )),
          TextSpan(
            text: ' and acknowledge\nthe ',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              color: Colors.black,
            ),
          ),
          TextSpan(
              text: 'Privacy Policy',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 12,
                color: MainColors.primaryPurple,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.bold,
              )),
          TextSpan(
            text: '.',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
