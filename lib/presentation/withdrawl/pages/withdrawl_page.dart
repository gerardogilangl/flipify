import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl/widgets/amount_information_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl/widgets/withdrawl_bottom_navigation_widget.dart';

class WithdrawlPage extends StatefulWidget {
  const WithdrawlPage({super.key});

  @override
  State<WithdrawlPage> createState() => _WithdrawlPageState();
}

class _WithdrawlPageState extends State<WithdrawlPage> {
  TextEditingController amountController = TextEditingController();

  @override
  void initState() {
    super.initState();
    amountController.addListener(() {
      setState(() {});
    });
  }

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
            'Withdraw My Earning',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Withdrawal Account',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        context.push('/add-payment-method');
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 16),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: MainColors.gray100,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(right: 8),
                                  child: SvgPicture.asset(
                                    'assets/icons/credit-card.svg',
                                  ),
                                ),
                                Text(
                                  'Add payout method',
                                  style: MainFonts.mainFonts.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(top: 8),
                color: Colors.white,
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amount',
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
                          Container(
                            margin: const EdgeInsets.only(right: 8),
                            child: Text(
                              'Rp',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: amountController,
                              inputFormatters: [
                                CurrencyTextInputFormatter.simpleCurrency(
                                  locale: 'ID',
                                  name: '',
                                  decimalDigits: 0,
                                ),
                              ],
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 28,
                                color: MainColors.gray900,
                              ),
                              decoration: const InputDecoration.collapsed(
                                hintText: '0',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Available balance: Rp5.000.000',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            color: MainColors.gray900,
                          ),
                        ),
                        Text(
                          'Withdraw All',
                          style: MainFonts.mainFonts.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: MainColors.purple700,
                          ),
                        ),
                      ],
                    ),
                    if (amountController.text.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            'Remaining balance: Rp5.000.000',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 16),
                            width: MediaQuery.of(context).size.width,
                            height: 1,
                            color: MainColors.gray300,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Amount to withdraw',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                'Rp${amountController.text}',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: MainColors.gray900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Transfer fee',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: MainColors.gray500,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      AmountInformationBottomSheet
                                          .showAmountInformationBottomSheet(
                                              context,
                                              title: 'Transfer fee');
                                    },
                                    child: const Icon(
                                      Icons.info_outline,
                                      size: 14,
                                      color: MainColors.gray500,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                ' - Rp1.000',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: MainColors.gray500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Platform fee',
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: MainColors.gray500,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 4,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      AmountInformationBottomSheet
                                          .showAmountInformationBottomSheet(
                                              context,
                                              title: 'Platform fee');
                                    },
                                    child: const Icon(
                                      Icons.info_outline,
                                      size: 14,
                                      color: MainColors.gray500,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                'FREE',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: MainColors.gray500,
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
                                'Total estimated receiving amount',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                'Rp2.999.000',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  color: MainColors.gray900,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: WithdrawlBottomNavigationWidget());
  }
}
