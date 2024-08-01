import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';

class ProductConditionIndicator extends StatelessWidget {
  final ProductDummies product;
  const ProductConditionIndicator({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: product.condition == 'Brand-new'
              ? MainColors.teal700
              : product.condition == 'Like-new'
                  ? MainColors.blue700
                  : MainColors.green700,
        ),
        borderRadius: BorderRadius.circular(5),
        color: product.condition == 'Brand-new'
            ? MainColors.teal100
            : product.condition == 'Like-new'
                ? MainColors.blue100
                : MainColors.green100,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        product.condition,
        style: MainFonts.mainFonts.copyWith(
          fontSize: 12,
          color: product.condition == 'Brand-new'
              ? MainColors.teal700
              : product.condition == 'Like-new'
                  ? MainColors.blue700
                  : MainColors.green700,
        ),
      ),
    );
  }
}
