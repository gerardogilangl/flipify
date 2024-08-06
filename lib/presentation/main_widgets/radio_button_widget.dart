import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class RadioButtonWidget extends StatelessWidget {
  final String title;
  final String val;
  final String selectedVal;
  final Function(String val) onSelected;
  const RadioButtonWidget({
    super.key,
    required this.title,
    required this.val,
    required this.selectedVal,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            onSelected(val);
          },
          child: Container(
            margin: const EdgeInsets.only(right: 4),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: MainColors.purple600,
                width: selectedVal == val ? 5 : 1,
              ),
            ),
          ),
        ),
        Text(
          title,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: MainColors.gray900,
          ),
        ),
      ],
    );
  }
}
