import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainCheckboxWidget extends StatelessWidget {
  final String label;
  final String val;
  final String selectedVal;
  final Function() onTap;
  const MainCheckboxWidget({
    super.key,
    required this.label,
    required this.val,
    required this.selectedVal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color:
                  selectedVal == val ? MainColors.primaryPurple : Colors.white,
              border: Border.all(
                color: MainColors.gray300,
              ),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/check.svg',
                width: 15,
                colorFilter:
                    const ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 4,
        ),
        Text(
          label,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
