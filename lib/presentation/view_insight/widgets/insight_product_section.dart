import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class InsightProductSection extends StatelessWidget {
  const InsightProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 8),
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/shop/nb.jpg',
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Product name',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Rp4.950.000',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: MainColors.gray900,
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
                          text: '16 September 2023',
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
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          width: MediaQuery.of(context).size.width,
          height: 1,
          color: MainColors.gray300,
        ),
      ],
    );
  }
}
