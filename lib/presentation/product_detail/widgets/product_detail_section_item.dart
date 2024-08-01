import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProductDetailSectionItem extends StatelessWidget {
  final String title;
  final String value;
  const ProductDetailSectionItem({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                color: MainColors.gray500,
              ),
            ),
            Text(
              value,
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                color: MainColors.gray700,
                fontWeight: FontWeight.w500,
              ),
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
    );
  }
}
