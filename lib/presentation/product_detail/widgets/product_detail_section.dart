import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section_item.dart';

class ProductDetailSection extends StatelessWidget {
  const ProductDetailSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            child: Text(
              'Product details',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          ProductDetailSectionItem(
            title: 'Category',
            value: 'Racket',
          ),
          ProductDetailSectionItem(
            title: 'Size (W x L x H)',
            value: '30 x 60 x 3 cm',
          ),
          ProductDetailSectionItem(
            title: 'Weight',
            value: '2 kg',
          ),
          ProductDetailSectionItem(
            title: 'Brand',
            value: 'Wilson',
          ),
          ProductDetailSectionItem(
            title: 'Material',
            value: 'Polycarbonate',
          ),
          ProductDetailSectionItem(
            title: 'Stock',
            value: '1',
          ),
        ],
      ),
    );
  }
}
