import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';

class AmountInformationBottomSheet {
  static void showAmountInformationBottomSheet(
    BuildContext context, {
    required String title,
  }) {
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        builder: (context) {
          return StatefulBuilder(builder: (context, state) {
            return Container(
              padding: const EdgeInsets.all(16),
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: const BoxDecoration(
                        color: MainColors.borderGray,
                      ),
                    ),
                  ),
                  Text(
                    title,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Fee Rp1.000 is applied to withdraw money.',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  MainSubmitButton(
                      isEnabled: true, title: 'Learn More', onPressed: () {}),
                  const SizedBox(
                    height: 24,
                  ),
                ],
              ),
            );
          });
        });
  }
}
