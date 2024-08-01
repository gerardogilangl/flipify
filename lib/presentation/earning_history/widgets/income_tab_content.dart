import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/presentation/my_earnings/widgets/earning_history_card.dart';

class IncomeTabContent extends StatelessWidget {
  const IncomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: ProductDummies.productList().length,
        itemBuilder: (context, index) {
          var data = ProductDummies.productList()[index];
          return EarningHistoryCard(data: data);
        });
  }
}
