import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/main_search_form_field.dart';
import 'package:secondhand_ecommerce/presentation/my_order/blocs/my_order_bloc.dart';
import 'package:secondhand_ecommerce/presentation/new_order/widgets/order_card.dart';

class MyOrderPage extends StatefulWidget {
  const MyOrderPage({super.key});

  @override
  State<MyOrderPage> createState() => _MyOrderPageState();
}

class _MyOrderPageState extends State<MyOrderPage> {
  var myOrderBloc = MyOrderBloc();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => myOrderBloc..add(FetchMyOrderResources()),
      child: DefaultTabController(
        length: 5,
        child: Scaffold(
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
              'My Order',
              style: MainFonts.mainFonts.copyWith(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(100),
              child: Column(
                children: [
                  const MainSearchFormField(),
                  const SizedBox(
                    height: 5,
                  ),
                  TabBar(
                    isScrollable: true,
                    onTap: (val) {},
                    indicatorSize: TabBarIndicatorSize.tab,
                    tabAlignment: TabAlignment.start,
                    indicatorColor: MainColors.green500,
                    dividerColor: MainColors.gray300,
                    labelPadding: const EdgeInsets.symmetric(horizontal: 30),
                    unselectedLabelStyle: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                    labelStyle: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Colors.black),
                    tabs: const [
                      Tab(
                        text: 'All',
                      ),
                      Tab(
                        text: 'Unpaid',
                      ),
                      Tab(
                        text: 'On Process',
                      ),
                      Tab(
                        text: 'Completed',
                      ),
                      Tab(
                        text: 'Cancelled',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          body: BlocConsumer<MyOrderBloc, MyOrderState>(
            listener: (context, state) {
              print(state);
            },
            builder: (context, state) {
              if (state is FetchMyOrderResourcesSuccess) {
                return ListView.builder(
                  itemCount: state.order.result.length,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemBuilder: (context, index) {
                    var data = state.order.result[index];
                    return OrderCard(
                      sellerOrder: null,
                      data: data,
                      onTap: () {
                        context.push('/order-detail', extra: {
                          'order': data,
                        });
                      },
                    );
                  },
                );
              }
              if (state is FetchMyOrderResourcesFailure) {
                return Center(
                  child: Text(state.message),
                );
              }
              return const Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ),
      ),
    );
  }
}
