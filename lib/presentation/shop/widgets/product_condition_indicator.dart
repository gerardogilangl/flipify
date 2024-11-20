import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';

class ProductConditionIndicator extends StatelessWidget {
  final ProductData? productData;
  const ProductConditionIndicator({
    super.key,
    this.productData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: productData!.conditionId == 'BrandNew'
              ? MainColors.teal700
              : productData!.conditionId == 'LikeNew'
                  ? MainColors.blue700
                  : MainColors.green700,
        ),
        borderRadius: BorderRadius.circular(5),
        color: productData!.conditionId == 'BrandNew'
            ? MainColors.teal100
            : productData!.conditionId == 'LikeNew'
                ? MainColors.blue100
                : MainColors.green100,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        productData!.conditionName ?? 'N/A',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 12,
          color: productData!.conditionId == 'BrandNew'
              ? MainColors.teal700
              : productData!.conditionId == 'LikeNew'
                  ? MainColors.blue700
                  : MainColors.green700,
        ),
      ),
    );
  }
}
