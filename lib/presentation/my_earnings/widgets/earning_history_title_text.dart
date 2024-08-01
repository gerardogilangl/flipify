import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class EarningHistoryTitleText extends StatelessWidget {
  const EarningHistoryTitleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Earning History',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          InkWell(
            onTap: () {
              context.push('/earning-history');
            },
            child: Text(
              'See All',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: MainColors.purple700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
