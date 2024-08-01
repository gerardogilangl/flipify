import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/data/entities/shop_filter_menu/shop_filter_menu_models.dart';

class ShopFilterMenu extends StatelessWidget {
  final ShopFilterMenuModels e;
  const ShopFilterMenu({
    super.key,
    required this.e,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      decoration: BoxDecoration(
        border: Border.all(color: MainColors.gray800),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (e.image != null)
            Container(
              margin: const EdgeInsets.only(right: 4),
              child: Image.asset(
                e.image!,
                width: 16,
              ),
            ),
          Text(e.title),
        ],
      ),
    );
  }
}
