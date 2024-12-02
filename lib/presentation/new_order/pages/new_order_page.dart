import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/new_order/widgets/new_order_header.dart';
import 'package:secondhand_ecommerce/presentation/new_order/widgets/order_card.dart';

class NewOrderPage extends StatefulWidget {
  const NewOrderPage({super.key});

  @override
  State<NewOrderPage> createState() => _NewOrderPageState();
}

class _NewOrderPageState extends State<NewOrderPage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: MainColors.gray50,
        appBar: NewOrderHeader(
          onTap: (val) {
            setState(() {
              currentIndex = val;
            });
          },
        ),
        body: ListView.builder(
          itemCount: OrderDummies.listOrderDummies().length,
          padding: const EdgeInsets.symmetric(vertical: 12),
          itemBuilder: (context, index) {
            var data = OrderDummies.listOrderDummies()[index];
            return Text('s');
            // return OrderCard(
            //   data: data,
            //   onTap: () {
            //     context.push('/order-detail', extra: {
            //       'order': data,
            //     });
            //   },
            // );
          },
        ),
      ),
    );
  }
}
