import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainDropdownFormField extends StatefulWidget {
  final String title;
  final Function() onTap;
  final TextEditingController controller;

  const MainDropdownFormField({
    super.key,
    required this.title,
    required this.onTap,
    required this.controller,
  });

  @override
  State<MainDropdownFormField> createState() => _MainDropdownFormFieldState();
}

class _MainDropdownFormFieldState extends State<MainDropdownFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      readOnly: true,
      onTap: widget.onTap,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: MainColors.gray300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.black),
        ),
        hintText: widget.title,
        hintStyle: MainFonts.mainFonts.copyWith(
          fontSize: 14,
          color: MainColors.gray500,
        ),
        suffixIcon: const Icon(
          Icons.keyboard_arrow_down,
          color: MainColors.gray500,
        ),
      ),
    );
  }
}
