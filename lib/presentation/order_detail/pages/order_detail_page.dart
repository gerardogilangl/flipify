import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/confirmed_bottom_navigation.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_payment_section.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_product_section.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/paid_bottom_navigation.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/unpaid_bottom_navigation.dart';
import 'package:secondhand_ecommerce/presentation/product_detail/widgets/seller_profile_section.dart';

class OrderDetailPage extends StatefulWidget {
  final OrderDummies order;
  const OrderDetailPage({super.key, required this.order});

  @override
  State<OrderDetailPage> createState() => _OrderDetailPageState();
}

class _OrderDetailPageState extends State<OrderDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: InkWell(
          onTap: () {
            context.pop();
          },
          child: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
        titleSpacing: 0,
        title: Text(
          'Order Details',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // OrderDetailProductSection(),
            // OrderDetailPaymentSection(),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        child: Image.asset(
                          'assets/icons/marker_outlined_black.png',
                          width: 20,
                          height: 20,
                        ),
                      ),
                      Text(
                        'Delivery Address',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 4, top: 16),
                    child: Text(
                      '+628123456789',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      'johndoe@gmail.com',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      'Sesame street 12',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      'Taman Sari, Jakarta Barat, DKI Jakarta 11110',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Text(
                    'Note: Pagar hitam',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      color: MainColors.gray900,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order summary',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      children: [
                        Image.asset(
                          'assets/shop/racket.png',
                          width: 60,
                          height: 60,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Product name',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(
                              height: 4,
                            ),
                            Text(
                              'Rp 5.000.000',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Subtotal',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          'Rp5.000.000',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            color: MainColors.gray900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Delivery fee',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          'Rp10.000',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            color: MainColors.gray900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    width: MediaQuery.of(context).size.width,
                    height: 1,
                    color: MainColors.gray200,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'Rp5.010.000',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: MainColors.gray900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.only(bottom: 16),
              child: SellerProfileSection(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.order.status == 'PAID'
          ? PaidBottomNavigation()
          : widget.order.status == 'CFRM'
              ? ConfirmedBottomNavigation()
              : UnpaidBottomNavigation(),
    );
  }
}
