import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final bool isPasswordStrong;
  const PasswordStrengthIndicator({
    super.key,
    required this.isPasswordStrong,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          child: Image.asset(
            isPasswordStrong
                ? 'assets/icons/information_safe.png'
                : 'assets/icons/information_danger.png',
            width: 24,
          ),
        ),
        Text(
          isPasswordStrong
              ? 'Password strength: excellent'
              : 'Password strength: weak',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 12,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
