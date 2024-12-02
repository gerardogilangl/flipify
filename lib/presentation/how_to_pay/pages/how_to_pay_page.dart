import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/presentation/how_to_pay/blocs/how_to_pay_bloc.dart';
import 'package:secondhand_ecommerce/presentation/how_to_pay/widgets/how_to_pay_expanded_widget.dart';
import 'package:secondhand_ecommerce/presentation/how_to_pay/widgets/how_to_pay_step_widget.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_payment_section.dart';
import 'package:secondhand_ecommerce/presentation/order_detail/widgets/order_detail_product_section.dart';

class HowToPayPage extends StatefulWidget {
  final String orderId;
  const HowToPayPage({
    super.key,
    required this.orderId,
  });

  @override
  State<HowToPayPage> createState() => _HowToPayPageState();
}

class _HowToPayPageState extends State<HowToPayPage> {
  var howToPayBloc = HowToPayBloc();
  bool isExpandMobile = false;
  bool isExpandAtm = false;
  bool isExpandInternet = false;
  List<String> listStep = [
    'Lakukan Log in pada aplikasi BCA Mobile',
    'Pilih m-BCA',
    'Masukkan kode akses m-BCA',
    'Pilih m-Transfer',
    'Pilih BCA Virtual Account',
    'Masukkan nomor BCA Virtual Account',
    'Masukkan PIN m-BCA',
    'Pembayaran selesai',
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          howToPayBloc..add(FetchHtpResources(orderId: widget.orderId)),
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
              )),
          centerTitle: false,
          titleSpacing: 0,
          title: Text(
            'Order Details',
            style: MainFonts.mainFonts.copyWith(
              fontSize: 16,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: BlocConsumer<HowToPayBloc, HowToPayState>(
          listener: (context, state) {
            print(state);
          },
          builder: (context, state) {
            if (state is FetchHtpResourcesSuccess) {
              return SingleChildScrollView(
                child: Column(
                  children: [
                    OrderDetailProductSection(
                      orderDetail: state.orderDetail,
                    ),
                    OrderDetailPaymentSection(
                      orderDetail: state.orderDetail,
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      color: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            child: Text(
                              'How to make payments',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                          ),

                          ///
                          /// Mobile Banking section
                          ///
                          HowToPayExpandedWidget(
                              isExpand: isExpandMobile,
                              onTap: () {
                                setState(() {
                                  isExpandMobile = !isExpandMobile;
                                });
                              },
                              title: 'm-BCA'),
                          if (isExpandMobile)
                            ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: listStep.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var step = listStep[index];
                                  return HowToPayStepWidget(
                                      index: index, step: step);
                                }),

                          ///
                          ///
                          ///

                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 1,
                            color: MainColors.gray200,
                            margin: const EdgeInsets.symmetric(vertical: 14.5),
                          ),

                          ///
                          /// ATM Section
                          ///
                          HowToPayExpandedWidget(
                              isExpand: isExpandAtm,
                              onTap: () {
                                setState(() {
                                  isExpandAtm = !isExpandAtm;
                                });
                              },
                              title: 'ATM BCA'),

                          if (isExpandAtm)
                            ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: listStep.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var step = listStep[index];
                                  return HowToPayStepWidget(
                                      index: index, step: step);
                                }),

                          ////
                          ///
                          ///

                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 1,
                            color: MainColors.gray200,
                            margin: const EdgeInsets.symmetric(vertical: 14.5),
                          ),

                          ///
                          /// Internet Banking Section
                          ///
                          HowToPayExpandedWidget(
                              isExpand: isExpandInternet,
                              onTap: () {
                                setState(() {
                                  isExpandInternet = !isExpandInternet;
                                });
                              },
                              title: 'Klik BCA'),

                          if (isExpandInternet)
                            ListView.builder(
                                padding: EdgeInsets.zero,
                                itemCount: listStep.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  var step = listStep[index];
                                  return HowToPayStepWidget(
                                      index: index, step: step);
                                }),

                          ////
                          ///
                          ///

                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 1,
                            color: MainColors.gray200,
                            margin: const EdgeInsets.symmetric(vertical: 14.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 36),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, -2),
                    color: Colors.black.withOpacity(.12),
                    blurRadius: 10,
                  )
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: ElevatedButton(
                onPressed: () {
                  context.pushReplacement('/my-order');
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(MediaQuery.of(context).size.width, 46),
                  backgroundColor: MainColors.primaryPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'View my order',
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
