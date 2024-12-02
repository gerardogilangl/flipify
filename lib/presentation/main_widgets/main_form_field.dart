import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class MainFormfieldWidget extends StatelessWidget {
  final String label;
  final TextInputType type;
  final bool? isObscure;
  final Function()? onObscureTap;
  final Function(String val)? onChanged;
  final TextEditingController controller;
  final Function()? onTap;
  final int? maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const MainFormfieldWidget({
    super.key,
    required this.label,
    required this.type,
    this.onTap,
    this.isObscure,
    this.onObscureTap,
    required this.controller,
    this.onChanged,
    this.maxLines,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        onTap: onTap,
        readOnly: onTap != null,
        maxLines: maxLines ?? 1,
        controller: controller,
        keyboardType: type,
        obscureText: isObscure ?? false,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: MainFonts.mainFonts.copyWith(
            fontSize: 14,
            color: MainColors.gray500,
          ),
          prefixIcon: prefixIcon,
          labelStyle: MainFonts.mainFonts.copyWith(
            fontSize: 14,
            color: MainColors.gray500,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: MainColors.strokeGray),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Colors.black,
              width: 2,
            ),
          ),
          suffixIcon: suffixIcon != null
              ? suffixIcon!
              : type == TextInputType.visiblePassword
                  ? InkWell(
                      onTap: onObscureTap,
                      child: isObscure!
                          ? Image.asset('assets/icons/eye_outlined.png')
                          : Image.asset('assets/icons/eye_filled.png'))
                  : null,
        ),
      ),
    );
  }
}
