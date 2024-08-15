import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class HowToPayExpandedWidget extends StatelessWidget {
  final String title;
  final bool isExpand;
  final Function() onTap;
  const HowToPayExpandedWidget({
    super.key,
    required this.isExpand,
    required this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: isExpand ? 16 : 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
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
