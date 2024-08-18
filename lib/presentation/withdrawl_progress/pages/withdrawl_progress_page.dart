import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_submit_button.dart';
import 'package:secondhand_ecommerce/presentation/withdrawl/widgets/amount_information_bottom_sheet.dart';

class WithdrawlProgressPage extends StatefulWidget {
  const WithdrawlProgressPage({super.key});

  @override
  State<WithdrawlProgressPage> createState() => _WithdrawlProgressPageState();
}

class _WithdrawlProgressPageState extends State<WithdrawlProgressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Your earning withdrawal in progress',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Text(
              'Funds should arrive in 1 business day',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 14,
                color: Colors.black,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 32, bottom: 16),
              child: Text(
                'Amount',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              'Rp 3.000.000',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: MainColors.gray900,
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: MainColors.gray300,
              margin: const EdgeInsets.symmetric(vertical: 16),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                      'Rp3.000.000',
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
                                .showAmountInformationBottomSheet(context,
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
                                .showAmountInformationBottomSheet(context,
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
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              child: SvgPicture.asset(
                'assets/vector/check.svg',
              ),
            ),
            MainSubmitButton(
              isEnabled: true,
              title: 'Back to my earnings',
              onPressed: () {
                context.pushReplacement('/my-earnings');
              },
            ),
          ],
        ),
      ),
    );
  }
}
