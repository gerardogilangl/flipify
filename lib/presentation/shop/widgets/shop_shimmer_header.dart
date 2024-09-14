import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/data/entities/shop_filter_menu/shop_filter_menu_models.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_filter_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_filter_menu.dart';
import 'package:shimmer/shimmer.dart';

class ShopShimmerHeader extends StatelessWidget implements PreferredSizeWidget {
  const ShopShimmerHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(150);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      leadingWidth: 50,
      centerTitle: false,
      titleSpacing: 0,
      leading: null,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(left: 16, right: 8),
            child: Image.asset(
              'assets/icons/marker_outlined_black.png',
              width: 24,
              height: 24,
            ),
          ),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              width: MediaQuery.of(context).size.width / 5,
              height: 15,
              color: Colors.grey[400],
            ),
          ),
        ],
      ),
      actions: [
        InkWell(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.only(right: 16),
            child: SvgPicture.asset(
              'assets/icons/favorite_outlined.svg',
              width: 24,
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
          preferredSize: const Size.fromHeight(200),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const MainSearchFormField(),
              const SizedBox(
                height: 16,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: ShopFilterMenuModels.fetchShopFilter().map((e) {
                    return Shimmer.fromColors(
                      baseColor: Colors.grey[300]!,
                      highlightColor: Colors.grey[100]!,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        width: MediaQuery.of(context).size.width / 5,
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[400],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(
                height: 16,
              ),
            ],
          )),
    );
  }
}
