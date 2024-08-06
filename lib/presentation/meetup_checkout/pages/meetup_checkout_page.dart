import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/meetup_checkout/widgets/meetup_checkout_header.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';

class MeetupCheckoutPage extends StatefulWidget {
  const MeetupCheckoutPage({super.key});

  @override
  State<MeetupCheckoutPage> createState() => _MeetupCheckoutPageState();
}

class _MeetupCheckoutPageState extends State<MeetupCheckoutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: MeetupCheckoutHeader(),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(
                    right: 16,
                  ),
                  child: Image.asset(
                    'assets/shop/product-1.png',
                    width: 60,
                    height: 60,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductConditionIndicator(
                        product: ProductDummies.productList().first),
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        'Rp 5.000.000',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      'Product name',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meet-up location',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 50),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: const BorderSide(
                          color: Colors.black,
                        ),
                      ),
                    ),
                    child: Text(
                      'Add Time & Location',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Text(
                  'Please add meet-up information',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 12,
                    color: MainColors.red500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
