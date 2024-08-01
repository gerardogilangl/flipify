import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class EditProfileFormField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final int? maxLength;
  final int? length;
  const EditProfileFormField({
    super.key,
    required this.title,
    required this.controller,
    this.maxLength,
    this.length,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: MainFonts.mainFonts.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: MainColors.gray900,
          ),
        ),
        const SizedBox(
          height: 8,
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextFormField(
            maxLines: maxLength != null ? 2 : null,
            maxLength: maxLength,
            controller: controller,
            style: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: MainColors.gray900,
            ),
            decoration: InputDecoration(
              counter: maxLength != null ? Container() : null,
              suffixIcon: maxLength != null
                  ? Padding(
                      padding:
                          const EdgeInsetsDirectional.only(top: 30, end: 16),
                      child: Text(
                        '$length/$maxLength',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: MainColors.gray500,
                        ),
                      ),
                    )
                  : null,
              hintText: title,
              hintStyle: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                color: MainColors.gray500,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: MainColors.gray300,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
