import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/payment_dummies/payment_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/checkout/blocs/checkout_bloc.dart';
import 'package:secondhand_ecommerce/presentation/checkout/widgets/checkout_header.dart';
import 'package:secondhand_ecommerce/presentation/meetup_location/pages/meetup_location_page.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  PaymentDummies selectedPayment = PaymentDummies.paymentList().first;
  late CheckoutBloc meetupCheckoutBloc;

  @override
  void initState() {
    super.initState();
    setState(() {
      meetupCheckoutBloc =
          CheckoutBloc(localDatasource: context.read<LocalDatasource>());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => meetupCheckoutBloc,
      child: BlocConsumer<CheckoutBloc, CheckoutState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is LoadMeetupLocationSuccess) {
            return MeetupLocationPage();
          }
          return Scaffold(
            backgroundColor: MainColors.gray50,
            appBar: const CheckoutHeader(),
            body: SingleChildScrollView(
              child: Column(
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
                    margin: const EdgeInsets.only(bottom: 16),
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
                            onPressed: () {
                              meetupCheckoutBloc.add(LoadMeetupLocation());
                            },
                            style: ElevatedButton.styleFrom(
                              shadowColor: Colors.transparent,
                              minimumSize:
                                  Size(MediaQuery.of(context).size.width, 50),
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
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Order summary',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Row(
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
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 16),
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
                              'Rp5.000.000',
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
                    width: MediaQuery.of(context).size.width,
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Select a payment method',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Column(
                          children: PaymentDummies.paymentList().map((e) {
                            return InkWell(
                              onTap: () {
                                setState(() {
                                  selectedPayment = e;
                                });
                              },
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (e.image.isNotEmpty)
                                            Image.asset(
                                              e.image,
                                              fit: BoxFit.contain,
                                              width: 38,
                                              height: 20,
                                            ),
                                          Text(
                                            e.name,
                                            style: MainFonts.mainFonts.copyWith(
                                              fontSize: 14,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: selectedPayment == e
                                                ? MainColors.primaryPurple
                                                : MainColors.gray500,
                                            width: selectedPayment == e ? 5 : 1,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    margin: const EdgeInsets.symmetric(
                                        vertical: 16),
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
                          height: 8,
                        ),
                        Text(
                          'View all payment method',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: MainColors.primaryPurple,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, -2),
                    color: Colors.black.withOpacity(.12),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total payment',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        'Rp5.000.000',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: MainColors.gray900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 48),
                      backgroundColor: MainColors.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Place order',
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
            ),
          );
        },
      ),
    );
  }
}
