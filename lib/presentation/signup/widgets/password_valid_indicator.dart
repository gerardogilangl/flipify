import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class PasswordValidIndicator extends StatelessWidget {
  final String title;
  final bool isValid;
  const PasswordValidIndicator({
    super.key,
    required this.title,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          child: SvgPicture.asset(
            isValid ? 'assets/icons/check.svg' : 'assets/icons/cross.svg',
          ),
        ),
        Text(
          title,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
