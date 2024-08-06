import 'dart:io';

import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class SelectedImageCard extends StatelessWidget {
  final int index;
  final Map<String, dynamic> data;
  final Function() onRemoveTap;
  const SelectedImageCard({
    super.key,
    required this.index,
    required this.data,
    required this.onRemoveTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            border: index == 0
                ? Border.all(
                    strokeAlign: BorderSide.strokeAlignOutside,
                    color: MainColors.green500,
                  )
                : null,
            boxShadow: [
              BoxShadow(
                offset: const Offset(0, 5),
                color: Colors.black.withOpacity(.1),
                blurRadius: 10,
              )
            ],
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: FileImage(
                File.fromUri(Uri.parse(data['thumbnail'])),
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: index == 0
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: 15,
                      width: 80,
                      decoration: const BoxDecoration(
                        color: MainColors.green500,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Cover',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : null,
        ),
        Positioned(
          right: 8,
          top: -7,
          child: InkWell(
            onTap: onRemoveTap,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: MainColors.gray300,
              ),
              child: const Center(
                child: Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
