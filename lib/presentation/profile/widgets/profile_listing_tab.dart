import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/data/entities/shop_filter_menu/shop_filter_menu_models.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_card.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_filter_menu.dart';

class ProfileListingTab extends StatelessWidget {
  final ProductModels? products;
  ProfileListingTab({
    super.key,
    required this.products,
  });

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
        if (products != null)
          Container(
            width: MediaQuery.of(context).size.width,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              runAlignment: WrapAlignment.start,
              alignment: WrapAlignment.start,
              spacing: 16,
              runSpacing: 16,
              children: products!.result.map((e) {
                return ProductCard(
                  productData: e,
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
