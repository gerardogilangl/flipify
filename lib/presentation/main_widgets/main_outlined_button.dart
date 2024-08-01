import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainOutlinedButton extends StatelessWidget {
  final String title;
  final Function() onPressed;
  const MainOutlinedButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: Size(MediaQuery.of(context).size.width, 50),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(
            color: Colors.black,
          ),
        ),
      ),
      child: Text(
        title,
        style: MainFonts.mainFonts.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
  }
}
