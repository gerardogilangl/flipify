import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/shop_filter_menu/shop_filter_menu_models.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_card.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_filter_menu.dart';

class ProfileListingTab extends StatelessWidget {
  ProfileListingTab({super.key});

  List<String> data = [
    '1',
    '2',
    '3',
    '4',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(top: 16),
          child: const MainSearchFormField(),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: ShopFilterMenuModels.fetchShopFilter().map((e) {
                return ShopFilterMenu(
                  e: e,
                  onTap: () {},
                );
              }).toList(),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 16,
            runSpacing: 16,
            children: ProductDummies.productList().map((e) {
              return ProductCard(
                product: e,
              );
            }).toList(),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}
