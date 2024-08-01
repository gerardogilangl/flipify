import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class EarningAmountText extends StatelessWidget {
  const EarningAmountText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        top: 24,
        bottom: 16,
      ),
      child: Text(
        'Rp300.000',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }
}
