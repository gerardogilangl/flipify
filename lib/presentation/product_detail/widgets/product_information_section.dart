import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProductInformationSection extends StatelessWidget {
  const ProductInformationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 16, bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: MainColors.green100,
              border: Border.all(
                color: MainColors.green700,
              ),
            ),
            child: Text(
              'Mint condition',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 12,
                color: MainColors.green700,
              ),
            ),
          ),
          Text(
            'Rp 5.000.000',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Product name',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 18,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 4),
                  child: Image.asset(
                    'assets/icons/marker_outlined_black.png',
                    width: 14,
                  ),
                ),
                Text(
                  'Happy Town, Capital City',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          RichText(
            text: TextSpan(
              text: 'Uploaded on ',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                color: MainColors.gray500,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: '16 September ',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
