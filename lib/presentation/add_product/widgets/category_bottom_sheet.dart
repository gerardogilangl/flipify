import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/category_models/category_models.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/sub_category_bottom_sheet.dart';

class CategoryBottomSheet {
  static void showSubCategoryBottomSheet(
    BuildContext context, {
    required String subcategory,
    required Function(String val) onSelected,
    required CategoryModels? category,
  }) {
    List<String> listCategory = [
      'Racket',
      'Racket grip',
      'Tennis ball',
    ];
    String selectedCategory = listCategory.first;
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: MainColors.borderGray,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          context.pop();
                          // SubCategoryBottomSheet.showSubCategoryBottomSheet(
                          //     context,
                          //     onCategorySelected: onSelected);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 5),
                          child: const Icon(
                            Icons.arrow_back_ios,
                            size: 15,
                            color: MainColors.purple700,
                          ),
                        ),
                      ),
                      Text(
                        'Back',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: MainColors.purple700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 22.5,
                  ),
                  Text(
                    subcategory,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 2,
                    color: MainColors.gray500,
                    margin: const EdgeInsets.symmetric(vertical: 14.5),
                  ),
                  Column(
                    children: category!.result.map((e) {
                      return GestureDetector(
                        onTap: () {
                          // onSelected(e);
                          // state(() {
                          //   selectedCategory = e;
                          // });
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  e.name,
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                                if (selectedCategory == e)
                                  const Icon(
                                    Icons.check,
                                    size: 20,
                                    color: Colors.black,
                                  )
                              ],
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(vertical: 14.5),
                              width: MediaQuery.of(context).size.width,
                              height: 1,
                              color: MainColors.gray200,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          });
        });
  }
}
