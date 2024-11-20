import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

class ProductInformationSection extends StatelessWidget {
  final ProductData product;
  const ProductInformationSection({
    super.key,
    required this.product,
  });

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
              product.conditionName ?? '',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 12,
                color: MainColors.green700,
              ),
            ),
          ),
          Text(
            CurrencyFormatter.formatCurrency
                .format(int.parse(product.price.split('.').first)),
            style: MainFonts.mainFonts.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            product.title,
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
                  text: DateFormat('dd MMMM yyyy')
                      .format(DateTime.parse(product.createdAt ?? '')),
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
