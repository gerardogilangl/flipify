import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/new_order/blocs/new_order_bloc.dart';
import 'package:secondhand_ecommerce/presentation/new_order/widgets/new_order_header.dart';
import 'package:secondhand_ecommerce/presentation/new_order/widgets/order_card.dart';

class NewOrderPage extends StatefulWidget {
  const NewOrderPage({super.key});

  @override
  State<NewOrderPage> createState() => _NewOrderPageState();
}

class _NewOrderPageState extends State<NewOrderPage> {
  var newOrderBloc = NewOrderBloc();
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => newOrderBloc..add(FetchNewOrderResources()),
      child: DefaultTabController(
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
          body: BlocConsumer<NewOrderBloc, NewOrderState>(
            listener: (context, state) {
              print(state);
            },
            builder: (context, state) {
              if (state is FetchNewOrderResourcesSuccess) {
                return ListView.builder(
                  itemCount: state.sellerOrder.result.length,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemBuilder: (context, index) {
                    var data = state.sellerOrder.result[index];
                    return OrderCard(
                      data: null,
                      sellerOrder: data,
                      onTap: () {
                        context.push('/order-detail', extra: {
                          'order': data,
                        });
                      },
                    );
                  },
                );
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ),
      ),
    );
  }
}
