import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class WithdrawlConfirmationMenuWidget extends StatelessWidget {
  final String title;
  final String value;
  const WithdrawlConfirmationMenuWidget(
      {super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            child: Text(
              title,
              style: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: MainColors.gray900,
              ),
            ),
          ),
          Text(
            value,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              color: MainColors.gray900,
            ),
          ),
        ],
      ),
    );
  }
}
