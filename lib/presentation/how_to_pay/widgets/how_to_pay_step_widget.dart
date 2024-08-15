import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class HowToPayStepWidget extends StatelessWidget {
  final int index;
  final String step;
  const HowToPayStepWidget({
    super.key,
    required this.index,
    required this.step,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 4),
            padding: const EdgeInsets.all(1.3),
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: MainColors.circlePurple.withOpacity(.20),
              shape: BoxShape.circle,
            ),
            child: Container(
              width: 13.3,
              height: 13.3,
              decoration: const BoxDecoration(
                color: MainColors.circlePurple,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  (index + 1).toString(),
                  style: MainFonts.secondaryFonts.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
          Text(
            step,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
