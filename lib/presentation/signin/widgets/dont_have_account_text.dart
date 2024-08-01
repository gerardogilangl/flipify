import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class DontHaveAccountText extends StatelessWidget {
  const DontHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(top: 16),
        child: RichText(
          text: TextSpan(
            text: 'Don’t have an account? ',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              color: Colors.black,
            ),
            children: <TextSpan>[
              TextSpan(
                  text: 'Sign up',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    color: MainColors.primaryPurple,
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.bold,
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
