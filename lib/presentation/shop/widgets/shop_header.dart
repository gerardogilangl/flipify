import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/shop_filter_menu/shop_filter_menu_models.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_filter_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/shop_filter_menu.dart';

class ShopHeader extends StatelessWidget implements PreferredSizeWidget {
  final String location;
  final String selectedCondition;
  final Function(String val) onFilterCondition;
  const ShopHeader({
    super.key,
    required this.selectedCondition,
    required this.location,
    required this.onFilterCondition,
  });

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
          Text(
            location,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
      actions: [
        InkWell(
          onTap: () {
            context.push('/wishlist');
          },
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: ShopFilterMenuModels.fetchShopFilter().map((e) {
                    return ShopFilterMenu(
                      e: e,
                      onTap: () {
                        if (e.title == 'Filter') {
                          ProductFilterBottomSheet.showProductFilterBottomSheet(
                              context,
                              onConditionSelected: onFilterCondition,
                              selectedCondition: selectedCondition);
                        }
                      },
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
