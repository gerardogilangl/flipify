import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class DeliveryMethodSectionItem extends StatelessWidget {
  final String title;
  final String value;
  final String? image;
  const DeliveryMethodSectionItem({
    super.key,
    this.image,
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
            Row(
              children: [
                if (image != null)
                  Container(
                    margin: const EdgeInsets.only(right: 4),
                    child: Image.asset(
                      image!,
                      width: 14,
                    ),
                  ),
                Text(
                  value,
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: MainColors.gray700,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          margin: const EdgeInsets.only(top: 8, bottom: 8),
          width: MediaQuery.of(context).size.width,
          height: 1,
          color: MainColors.gray300,
        ),
      ],
    );
  }
}
