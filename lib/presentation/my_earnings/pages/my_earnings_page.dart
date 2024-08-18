import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/earning_amount_text.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/earning_history_card.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/earning_history_title_text.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/my_earnings_header.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/see_order_widget.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/withdrawl_button.dart';

class MyEarningsPage extends StatefulWidget {
  const MyEarningsPage({super.key});

  @override
  State<MyEarningsPage> createState() => _MyEarningsPageState();
}

class _MyEarningsPageState extends State<MyEarningsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: const MyEarningsHeader(),
      body: SingleChildScrollView(
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const EarningAmountText(),
              const WithdrawlButton(),
              const SeeOrderWidget(),
              const SizedBox(
                height: 50,
              ),
              const EarningHistoryTitleText(),
              const SizedBox(
                height: 8,
              ),
              Column(
                children: ProductDummies.productList().map((e) {
                  return EarningHistoryCard(data: e);
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
