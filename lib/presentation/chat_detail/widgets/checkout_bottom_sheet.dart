import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/radio_button_widget.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';

class CheckoutBottomSheet {
  static void showCheckoutBottomSheet(
    BuildContext context, {
    required ProductDetailModels? productDetail,
  }) {
    List<String> listProduct = [
      'assets/shop/nb.jpg',
      'assets/shop/product-1.png',
      'assets/shop/product-1.png',
    ];
    String selectedMethod = 'dlv';
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      // showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                width: MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          vertical: 16,
                        ),
                        height: 4,
                        width: 50,
                        color: MainColors.borderGray,
                      ),
                    ),
                    Center(
                      child: Text(
                        'Checkout an item',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: listProduct.map((e) {
                          return Container(
                            margin: const EdgeInsets.symmetric(horizontal: 8),
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(e),
                                fit: BoxFit.cover,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // ProductConditionIndicator(
                    //   productData: productDetail,
                    // ),
                    Text(
                      CurrencyFormatter.formatCurrency.format(
                          productDetail!.result.offeringValue ??
                              int.parse(productDetail!.result.product.price
                                  .split('.')
                                  .first)),
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      productDetail!.result.product.title,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 20,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        Image.asset(
                          'assets/icons/marker_outlined_black.png',
                          width: 12,
                        ),
                        Text(
                          'Happy Town, Capital City',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 16),
                      width: MediaQuery.of(context).size.width,
                      height: 1,
                      color: MainColors.gray200,
                    ),
                    Text(
                      'Select delivery method',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      children: [
                        RadioButtonWidget(
                            title: 'Delivery',
                            val: 'dlv',
                            selectedVal: selectedMethod,
                            onSelected: (val) {
                              state(() {
                                selectedMethod = val;
                              });
                            }),
                        const SizedBox(
                          width: 24,
                        ),
                        RadioButtonWidget(
                            title: 'Meet-up',
                            val: 'mu',
                            selectedVal: selectedMethod,
                            onSelected: (val) {
                              state(() {
                                selectedMethod = val;
                              });
                            }),
                      ],
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        if (selectedMethod == 'mu') {
                          context.push('/checkout', extra: {
                            'productDetail': [productDetail.result],
                          });
                        } else {
                          context.push('/delivery-address', extra: {
                            'productDetail': productDetail,
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize:
                            Size(MediaQuery.of(context).size.width, 50),
                        backgroundColor: MainColors.primaryPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Checkout now',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                  ],
                ),
              ),
            ],
          );
        });
      },
    );
  }
}
