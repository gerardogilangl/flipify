import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_card.dart';

class SellerProfileSection extends StatelessWidget {
  final ProductData? product;
  const SellerProfileSection({
    super.key,
    this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 18),
            child: Text(
              'Seller profile',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          SellerProfileCard(
            product: product,
          ),
        ],
      ),
    );
  }
}
