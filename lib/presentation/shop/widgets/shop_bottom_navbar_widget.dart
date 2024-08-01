import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/bottom_nav_menu/bottom_nav_menu.dart';

class ShopBottomNavbarWidget extends StatelessWidget {
  final BottomNavMenu activeBottomNav;
  final Function(BottomNavMenu val) onBottomNavTap;
  const ShopBottomNavbarWidget({
    super.key,
    required this.activeBottomNav,
    required this.onBottomNavTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      width: MediaQuery.of(context).size.width,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -2),
            color: Colors.black.withOpacity(.12),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
          children: BottomNavMenu.bottomNavList().map((e) {
        return Expanded(
          child: InkWell(
            onTap: () {
              onBottomNavTap(e);
            },
            child: Column(
              children: [
                Container(
                  height: 2,
                  color: activeBottomNav == e
                      ? MainColors.green500
                      : Colors.transparent,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: SvgPicture.asset(
                    e.icon,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                        activeBottomNav == e
                            ? Colors.black
                            : MainColors.gray500,
                        BlendMode.srcIn),
                  ),
                ),
                Text(
                  e.title,
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: activeBottomNav == e
                        ? Colors.black
                        : MainColors.gray500,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList()),
    );
  }
}
