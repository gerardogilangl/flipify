import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainSubmitButton extends StatelessWidget {
  final String title;
  final bool isEnabled;
  final Function() onPressed;
  const MainSubmitButton({
    super.key,
    required this.isEnabled,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: MainColors.primaryPurple,
        disabledBackgroundColor: MainColors.strokeGray,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: Size(MediaQuery.of(context).size.width, 50),
      ),
      child: Text(
        title,
        style: MainFonts.mainFonts.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: isEnabled ? Colors.white : MainColors.primaryGray,
        ),
      ),
    );
  }
}
