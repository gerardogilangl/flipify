import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class SettingMenu extends StatelessWidget {
  final String icon;
  final String title;
  final String? desc;
  final bool? hideArrow;
  final Function() onTap;
  const SettingMenu({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.desc,
    this.hideArrow,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: MainColors.gray50,
            ),
            bottom: BorderSide(
              color: MainColors.gray50,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: SvgPicture.asset(
                    icon,
                  ),
                ),
                Text(
                  title,
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                if (desc != null)
                  Container(
                    margin: const EdgeInsets.only(right: 4),
                    child: Text(
                      desc!,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: MainColors.gray400,
                      ),
                    ),
                  ),
                if (hideArrow == null)
                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: MainColors.gray400,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
