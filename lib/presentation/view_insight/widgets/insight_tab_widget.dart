import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class InsightTabWiget extends StatelessWidget {
  final String icons;
  final String value;
  final String title;
  const InsightTabWiget({
    super.key,
    required this.icons,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Tab(
      height: 70,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(icons),
          Text(
            value,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Text(
            title,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 12,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
