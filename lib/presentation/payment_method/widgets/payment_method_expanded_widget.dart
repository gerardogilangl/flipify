import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class PaymentMethodExpandedWidget extends StatelessWidget {
  final String title;
  final bool isExpand;
  final Function() onTap;
  final String icons;
  final bool? isAuto;
  const PaymentMethodExpandedWidget({
    super.key,
    required this.isExpand,
    required this.title,
    required this.onTap,
    required this.icons,
    this.isAuto,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 8.3),
                  child: SvgPicture.asset(
                    icons,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                    if (isAuto == null)
                      Text(
                        'Verified automatically.',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: MainColors.primaryGray,
                        ),
                      ),
                  ],
                ),
              ],
            ),
            Icon(
              isExpand ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
              size: 20,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
