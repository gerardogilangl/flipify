import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainSearchFormField extends StatelessWidget {
  final bool? marginHorizontal;
  const MainSearchFormField({super.key, this.marginHorizontal});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin:
          EdgeInsets.symmetric(horizontal: marginHorizontal != null ? 0 : 16),
      width: MediaQuery.of(context).size.width - 32,
      height: 40,
      decoration: BoxDecoration(
        color: MainColors.lightenGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
              margin: const EdgeInsets.only(right: 8),
              child: Image.asset('assets/icons/search_gray.png')),
          Expanded(
            child: TextFormField(
              cursorHeight: 20,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration.collapsed(
                hintText: 'Search',
                hintStyle: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: MainColors.primaryGray,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
