import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';

class OrderDetailPage extends StatefulWidget {
  const OrderDetailPage({super.key});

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
          onTap: () {},
          child: const Icon(
            Icons.arrow_back_ios,
            size: 16,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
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
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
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
                        'Waiting for payment',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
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
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 1.4,
                        child: RichText(
                          text: TextSpan(
                            text: 'Pay within',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 12,
                              color: MainColors.gray700,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text: ' 23h 59m ',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 12,
                                  color: MainColors.gray700,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: ' before the payment code expires',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 12,
                                  color: MainColors.gray700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        'assets/payment/bca.png',
                        width: 38,
                        height: 20,
                      ),
                      Text(
                        'BCA Virtual Account',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 1,
                    color: MainColors.gray200,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Virtual account code',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: MainColors.gray900,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            '9876543210123',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            child: const Icon(
                              Icons.copy,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 12,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total payment',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: MainColors.gray900,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'Rp903.000',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(left: 8),
                            child: const Icon(
                              Icons.copy,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Column(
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
