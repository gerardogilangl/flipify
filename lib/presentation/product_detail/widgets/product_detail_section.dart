import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/product_detail_section_item.dart';

class ProductDetailSection extends StatelessWidget {
  final ProductData product;
  const ProductDetailSection({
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
            value: '${product.categoryId ?? '-'}',
          ),
          ProductDetailSectionItem(
            title: 'Size (W x L x H)',
            value:
                '${product.dimensionWidth} x ${product.dimensionLength} x ${product.dimensionHeight} cm',
          ),
          ProductDetailSectionItem(
            title: 'Weight',
            value: '${product.dimensionWeight} kg',
          ),
          ProductDetailSectionItem(
            title: 'Brand',
            value: product.brand,
          ),
          ProductDetailSectionItem(
            title: 'Material',
            value: product.material,
          ),
          ProductDetailSectionItem(
            title: 'Stock',
            value: product.sku,
          ),
        ],
      ),
    );
  }
}
