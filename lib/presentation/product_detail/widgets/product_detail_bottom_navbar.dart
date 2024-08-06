import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProductDetailBottomNavbar extends StatelessWidget {
  final Function() onChatTap;
  final Function() onAddcartTap;
  const ProductDetailBottomNavbar({
    super.key,
    required this.onChatTap,
    required this.onAddcartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, -2),
            blurRadius: 10,
            color: Colors.black.withOpacity(.12),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton(
            onPressed: onChatTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.white,
              minimumSize: Size(MediaQuery.of(context).size.width / 2.3, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: const BorderSide(
                  color: Colors.black,
                ),
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/message-chat.svg',
                  width: 24,
                  height: 24,
                ),
                Text(
                  'Chat seller',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onAddcartTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: MainColors.primaryPurple,
              surfaceTintColor: Colors.white,
              minimumSize: Size(MediaQuery.of(context).size.width / 2.3, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/shopping-cart.svg',
                  width: 24,
                  height: 24,
                ),
                Text(
                  'Add to cart',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
