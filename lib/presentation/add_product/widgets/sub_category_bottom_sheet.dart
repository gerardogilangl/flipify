import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/category_models/category_models.dart';
import 'package:secondhand_ecommerce/presentation/add_product/widgets/category_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';

class SubCategoryBottomSheet {
  static void showSubCategoryBottomSheet(
    BuildContext context, {
    required Function(CategoryData val) onCategorySelected,
    required List<CategoryData> category,
  }) {
    // List<String> listSubcategory = [
    //   'Apparel',
    //   'Accessories',
    //   'Core equipment',
    //   'Court maintenance',
    //   'Electronics',
    //   'Footwear',
    //   'Practice equipment',
    //   'Training equipment',
    // ];
    // String selecteSubCategory = listSubcategory.first;
    showModalBottomSheet(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        ),
        builder: (context) {
          return StatefulBuilder(builder: (context, state) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      width: 50,
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: MainColors.borderGray,
                      ),
                    ),
                    const MainSearchFormField(
                      marginHorizontal: false,
                    ),
                    const SizedBox(
                      height: 22.5,
                    ),
                    Column(
                      children: category.map((e) {
                        return InkWell(
                          onTap: () {
                            context.pop();
                            // if (e.child != null && e.child!.isNotEmpty) {
                            //   SubCategoryBottomSheet.showSubCategoryBottomSheet(
                            //       context,
                            //       onCategorySelected: onCategorySelected,
                            //       category: e.child!);
                            // } else {
                            onCategorySelected(e);
                            // state(() {
                            // selecteSubCategory = e;
                            // });
                            // }

                            // CategoryBottomSheet.showSubCategoryBottomSheet(
                            //   context,
                            //   subcategory: selecteSubCategory,
                            //   onSelected: onCategorySelected,
                            //   category: category,
                            // );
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
                                      color: Colors.black,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 15,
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
              ),
            );
          });
        });
  }
}
