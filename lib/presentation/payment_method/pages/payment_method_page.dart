import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/payment_dummies/payment_dummies.dart';
import 'package:secondhand_ecommerce/presentation/payment_method/widgets/payment_method_card.dart';
import 'package:secondhand_ecommerce/presentation/payment_method/widgets/payment_method_expanded_widget.dart';

class PaymentMethodPage extends StatefulWidget {
  const PaymentMethodPage({super.key});

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
  bool isBankExpanded = false;
  bool isEwalletExpanded = false;
  bool isOtherMethodExpanded = false;
  PaymentDummies selectedPayment = PaymentDummies.paymentList().first;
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
        title: Text(
          'Payment method',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///
            /// Bank Payment Section
            PaymentMethodExpandedWidget(
              title: 'Bank transfer',
              icons: 'assets/icons/bank.svg',
              isExpand: isBankExpanded,
              onTap: () {
                setState(() {
                  isBankExpanded = !isBankExpanded;
                });
              },
            ),
            if (isBankExpanded)
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeIn,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white,
                child: Column(
                  children: PaymentDummies.paymentList()
                      .where((e) => e.type == 'bank')
                      .map((el) {
                    return PaymentMethodCard(
                        e: el,
                        onSelected: (val) {
                          setState(() {
                            selectedPayment = val;
                          });
                        },
                        selectedPayment: selectedPayment);
                  }).toList(),
                ),
              ),

            ///
            ///
            ///
            const SizedBox(
              height: 16,
            ),

            ///
            /// EWALLET Payment Section
            ///
            PaymentMethodExpandedWidget(
              title: 'E-Wallet',
              icons: 'assets/icons/ewallet.svg',
              isExpand: isEwalletExpanded,
              onTap: () {
                setState(() {
                  isEwalletExpanded = !isEwalletExpanded;
                });
              },
            ),
            if (isEwalletExpanded)
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeIn,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white,
                child: Column(
                  children: PaymentDummies.paymentList()
                      .where((e) => e.type == 'ewallet')
                      .map((el) {
                    return PaymentMethodCard(
                        e: el,
                        onSelected: (val) {
                          setState(() {
                            selectedPayment = val;
                          });
                        },
                        selectedPayment: selectedPayment);
                  }).toList(),
                ),
              ),

            ///
            ///
            ///
            const SizedBox(
              height: 16,
            ),

            ///
            /// Other Payment Section
            ///
            PaymentMethodExpandedWidget(
              title: 'Other method',
              icons: 'assets/icons/storefront.svg',
              isExpand: isOtherMethodExpanded,
              isAuto: false,
              onTap: () {
                setState(() {
                  isOtherMethodExpanded = !isOtherMethodExpanded;
                });
              },
            ),

            if (isOtherMethodExpanded)
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeIn,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                color: Colors.white,
                child: Column(
                  children: PaymentDummies.paymentList()
                      .where((e) => e.type == 'other')
                      .map((el) {
                    return PaymentMethodCard(
                        e: el,
                        onSelected: (val) {
                          setState(() {
                            selectedPayment = val;
                          });
                        },
                        selectedPayment: selectedPayment);
                  }).toList(),
                ),
              ),

            ///
            ///
            ///
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
            width: MediaQuery.of(context).size.width,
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
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(context).size.width, 45),
                backgroundColor: MainColors.primaryPurple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                shadowColor: Colors.transparent,
              ),
              child: Text(
                'Next',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
