import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class WithdrawlHistoryCard extends StatelessWidget {
  const WithdrawlHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '*********123',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    '22 April 2022, 00.00',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      color: MainColors.gray500,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ' - Rp5.000.000',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Transfer fee: Rp1.000',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: MainColors.gray400,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: MainColors.gray300,
          ),
        ],
      ),
    );
  }
}
