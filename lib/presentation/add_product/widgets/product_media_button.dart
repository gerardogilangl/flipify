import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class ProductMediaButton extends StatelessWidget {
  final Function() onTap;
  const ProductMediaButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16),
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: MainColors.gray300),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add,
              size: 24,
              color: MainColors.gray600,
            ),
            Container(
              margin: const EdgeInsets.only(top: 4),
              child: Text(
                'Add\nimage/video',
                textAlign: TextAlign.center,
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 12,
                  color: MainColors.gray600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
