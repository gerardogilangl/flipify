import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class OnBoardingButtonWidget extends StatelessWidget {
  final Color? backgroundColor;
  final String? title;
  final Function() onTap;
  const OnBoardingButtonWidget({
    super.key,
    this.backgroundColor,
    this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(MediaQuery.of(context).size.width, 56),
        backgroundColor: backgroundColor ?? MainColors.primaryPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        title ?? '',
        style: MainFonts.mainFonts.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }
}
