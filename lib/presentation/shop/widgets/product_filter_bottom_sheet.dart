import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_condition/product_condition.dart';

class ProductFilterBottomSheet {
  static void showProductFilterBottomSheet(
    BuildContext context, {
    required String selectedCondition,
    required Function(String val) onConditionSelected,
  }) {
    ProductCondition? selectedFilter = ProductCondition.fetchProductCondition()
        .where((e) => e.code == selectedCondition)
        .firstOrNull;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        width: 50,
                        height: 4,
                        decoration: BoxDecoration(
                          color: MainColors.borderGray,
                          borderRadius: BorderRadius.circular(8.5),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        'Filter',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Column(
                      children: ProductCondition.fetchProductConditionFilter()
                          .map((e) {
                        return GestureDetector(
                          onTap: () {
                            state(() {
                              selectedFilter = e;
                              onConditionSelected(e.code);
                            });
                          },
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    e.name,
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                  if (selectedFilter == e)
                                    const Icon(
                                      Icons.check,
                                      size: 20,
                                      color: Colors.black,
                                    ),
                                ],
                              ),
                              if (e !=
                                  ProductCondition.fetchProductConditionFilter()
                                      .last)
                                Container(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  width: MediaQuery.of(context).size.width,
                                  height: 1,
                                  color: MainColors.gray200,
                                ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ],
          );
        });
      },
      backgroundColor: Colors.white,
    );
  }
}
