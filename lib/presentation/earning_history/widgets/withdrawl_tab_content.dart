import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/presentation/earning_history/widgets/withdrawl_history_card.dart';

class WithdrawlTabContent extends StatelessWidget {
  const WithdrawlTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: 2,
        itemBuilder: (context, index) {
          return WithdrawlHistoryCard();
        });
  }
}
