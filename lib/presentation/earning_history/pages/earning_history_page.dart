import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/widgets/earning_history_header.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/widgets/income_tab_content.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/widgets/withdrawl_history_card.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/widgets/withdrawl_tab_content.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/earning_history_card.dart';

class EarningHistoryPage extends StatefulWidget {
  const EarningHistoryPage({super.key});

  @override
  State<EarningHistoryPage> createState() => _EarningHistoryPageState();
}

class _EarningHistoryPageState extends State<EarningHistoryPage> {
  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: EarningHistoryHeader(
          onTabChanged: (val) {
            setState(() {
              pageController.animateToPage(
                val,
                duration: const Duration(milliseconds: 100),
                curve: Curves.easeIn,
              );
            });
          },
        ),
        body: PageView(
          controller: pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: const [
            IncomeTabContent(),
            WithdrawlTabContent(),
          ],
        ),
      ),
    );
  }
}
