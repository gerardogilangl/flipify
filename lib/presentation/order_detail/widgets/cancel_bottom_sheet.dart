import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class CancelBottomSheet {
  static void showCancelBottomSheet(BuildContext context) {
    List<String> reasons = [
      'Wrong item',
      'Wrong delivery information',
      'I want to change my payment method',
      'I want to change my delivery address',
      'Order created by mistake',
      'No longer needed',
      'Others',
    ];
    String selectedReason = reasons.first;
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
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
                      margin: const EdgeInsets.only(
                        bottom: 16,
                      ),
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        color: MainColors.borderGray,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  Text(
                    'Tell us why you canceled',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Column(
                    children: reasons.map((e) {
                      return GestureDetector(
                        onTap: () {
                          state(() {
                            selectedReason = e;
                          });
                        },
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  e,
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      width: selectedReason == e ? 5 : 1,
                                      color: MainColors.purple600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (e == reasons.last &&
                                selectedReason == reasons.last)
                              Container(
                                margin: const EdgeInsets.only(top: 8),
                                child: TextFormField(
                                  decoration: InputDecoration(
                                    hintText: 'Input your reasons',
                                    hintStyle: MainFonts.mainFonts.copyWith(
                                      fontSize: 14,
                                      color: MainColors.gray500,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: MainColors.gray300),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: const BorderSide(
                                          color: MainColors.gray300),
                                    ),
                                  ),
                                ),
                              ),
                            Container(
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: MainColors.gray200,
                              margin:
                                  const EdgeInsets.symmetric(vertical: 14.4),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize:
                          Size(MediaQuery.of(context).size.width - 32, 45),
                      shadowColor: Colors.transparent,
                      backgroundColor: MainColors.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Submit',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            );
          });
        });
  }
}
