import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl_confirmation/widgets/withdrawl_confirmation_menu_widget.dart';

class WithdrawlConfirmationPage extends StatefulWidget {
  const WithdrawlConfirmationPage({super.key});

  @override
  State<WithdrawlConfirmationPage> createState() =>
      _WithdrawlConfirmationPageState();
}

class _WithdrawlConfirmationPageState extends State<WithdrawlConfirmationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColors.gray50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: const Icon(
          Icons.arrow_back_ios,
          size: 16,
          color: Colors.black,
        ),
        title: Text(
          'Confirm Withdrawal',
          style: MainFonts.mainFonts.copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            const WithdrawlConfirmationMenuWidget(
              title: 'Transfer to',
              value: 'Bank transfer BCA (********890)',
            ),
            const WithdrawlConfirmationMenuWidget(
              title: 'Amount',
              value: 'Rp3.000.000',
            ),
            const WithdrawlConfirmationMenuWidget(
              title: 'Transfer fee',
              value: 'Rp1.000',
            ),
            const WithdrawlConfirmationMenuWidget(
              title: 'Platform fee',
              value: 'Rp0',
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Input incorrect account information will result in declined transactions, please make sure to recheck that the data are correct.',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Text(
                'You will be responsible if there are any costs associated with processing your request.',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 37),
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
                  color: Colors.black.withOpacity(.1),
                  blurRadius: 12,
                )
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: MainSubmitButton(
              isEnabled: true,
              title: 'Confirm',
              onPressed: () {
                context.pushReplacement('/withdrawl-progress');
              },
            ),
          ),
        ],
      ),
    );
  }
}
