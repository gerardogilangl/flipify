import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/delivery_method_section_item.dart';

class DeliveryMethodSection extends StatelessWidget {
  const DeliveryMethodSection({super.key});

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
              'Delivery method',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          DeliveryMethodSectionItem(
            title: 'Delivery',
            value: 'Est. 1 - 2 days',
          ),
          DeliveryMethodSectionItem(
            title: 'Meet-up',
            value: 'Happy Town, Capital City',
            image: 'assets/icons/marker_outlined_black.png',
          ),
        ],
      ),
    );
  }
}
