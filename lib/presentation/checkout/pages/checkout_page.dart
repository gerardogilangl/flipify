import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_models/delivery_address_models.dart';
import 'package:secondhand_ecommerce/data/entities/payment_dummies/payment_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_dummies/product_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/shipping_method_models/shipping_method_models.dart';
import 'package:secondhand_ecommerce/presentation/checkout/blocs/checkout_bloc.dart';
import 'package:secondhand_ecommerce/presentation/checkout/widgets/checkout_header.dart';
import 'package:secondhand_ecommerce/presentation/checkout/widgets/shipping_method_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/checkout/widgets/shipping_method_card.dart';
import 'package:secondhand_ecommerce/presentation/main_widgets/loading_dialog.dart';
import 'package:secondhand_ecommerce/presentation/meetup_location/pages/meetup_location_page.dart';
import 'package:secondhand_ecommerce/presentation/payment_method/widgets/payment_method_card.dart';
import 'package:secondhand_ecommerce/presentation/shop/widgets/product_condition_indicator.dart';
import 'package:secondhand_ecommerce/presentation/widgets/snackbars/failure_snackbar.dart';

class CheckoutPage extends StatefulWidget {
  final List<ProductDetailResult>? productDetail;
  final DeliveryAddressData? deliveryAddressData;
  const CheckoutPage({
    super.key,
    this.productDetail,
    this.deliveryAddressData,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  PaymentDummies selectedPayment = PaymentDummies.paymentList().first;
  late CheckoutBloc checkoutBloc;
  int subtotal = 0;
  int total = 0;

  ShippingMethodModels? shippingMethod;
  ShippingMethodData? selectedShippingMethod;

  List<ShippingMethodData?> selectedShippingMethodList = [];
  List<Map<String, dynamic>> products = [];

  @override
  void initState() {
    super.initState();
    setState(() {
      checkoutBloc =
          CheckoutBloc(localDatasource: context.read<LocalDatasource>())
            ..add(FetchCheckoutResources());
      if (widget.productDetail != null) {
        for (var i = 0; i < widget.productDetail!.length; i++) {
          var e = widget.productDetail![i];
          selectedShippingMethodList.add(null);
          products.add({
            "product_id": e.product.id,
            "shipping_id": null,
            "price":
                e.offeringValue ?? int.parse(e.product.price.split('.').first),
            "total": (e.offeringValue ??
                int.parse(e.product.price.split('.').first) * 1),
            "qty": "1"
          });
          subtotal +=
              e.offeringValue ?? int.parse(e.product.price.split('.').first);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => checkoutBloc,
      child: BlocConsumer<CheckoutBloc, CheckoutState>(
        listener: (context, state) {
          if (state is PlaceOrderLoading) {
            LoadingDialog.showLoadingDialog(context);
          }
          if (state is PlaceOrderFailure) {
            context.pop();
            FailureSnackbar.showFailureSnackbar(context, title: state.message);
          }
          if (state is PlaceOrderSuccess) {
            context.pop();
            context.pushReplacement('/how-to-pay', extra: {
              'orderId': state.orderId,
            });
          }
          if (state is FetchCheckoutResourcesSuccess) {
            setState(() {
              shippingMethod = state.shippingMethod;
            });
          }
        },
        builder: (context, state) {
          if (state is LoadMeetupLocationSuccess) {
            return MeetupLocationPage();
          }
          return Scaffold(
            backgroundColor: MainColors.gray50,
            appBar: const CheckoutHeader(),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  if (widget.deliveryAddressData != null)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Delivery Address',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF0A0A0A),
                                ),
                              ),
                              Text(
                                'Change address',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF6C2BD9),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 16),
                            child: Text(
                              widget.deliveryAddressData!.name,
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: MainColors.gray900,
                              ),
                            ),
                          ),
                          Text(
                            widget.deliveryAddressData!.phone,
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                          Text(
                            widget.deliveryAddressData!.email,
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                          Text(
                            widget.deliveryAddressData!.address ?? '',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                          Text(
                            '${widget.deliveryAddressData!.city} ${widget.deliveryAddressData!.postal_code ?? ''}',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                          Text(
                            'Note: ${widget.deliveryAddressData!.notes ?? ''}',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              color: MainColors.gray900,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      width: MediaQuery.of(context).size.width,
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Meet-up location',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 16),
                            child: ElevatedButton(
                              onPressed: () {
                                checkoutBloc.add(LoadMeetupLocation());
                              },
                              style: ElevatedButton.styleFrom(
                                shadowColor: Colors.transparent,
                                minimumSize:
                                    Size(MediaQuery.of(context).size.width, 50),
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  side: const BorderSide(
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              child: Text(
                                'Add Time & Location',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            'Please add meet-up information',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 12,
                              color: MainColors.red500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (widget.productDetail != null)
                    Column(
                      children: widget.productDetail!.map((e) {
                        var index = widget.productDetail!.indexOf(e);
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                      right: 16,
                                    ),
                                    child: Image.network(
                                      '${ApiClients.mediaUrl}/${e.image.where((e) => !e.asset.contains('mp4')).first.asset}',
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // ProductConditionIndicator(),
                                      Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        child: Text(
                                          e.offeringValue != null
                                              ? CurrencyFormatter.formatCurrency
                                                  .format(e.offeringValue)
                                              : CurrencyFormatter.formatCurrency
                                                  .format(int.parse(e
                                                      .product.price
                                                      .split('.')
                                                      .first)),
                                          style: MainFonts.mainFonts.copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        e.product.title,
                                        style: MainFonts.mainFonts.copyWith(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              InkWell(
                                onTap: () {
                                  if (shippingMethod != null) {
                                    ShippingMethodBottomSheet
                                        .showShippingMethodBottomSheet(context,
                                            shippingMethod: shippingMethod!,
                                            selectedShippingMethod:
                                                selectedShippingMethodList[
                                                    index], onSelected:
                                                (ShippingMethodData data) {
                                      setState(() {
                                        selectedShippingMethodList[index] =
                                            data;
                                        products[index]['shipping_id'] =
                                            data.id;
                                        print(products);
                                      });
                                      context.pop();
                                    });
                                  }
                                },
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  margin: const EdgeInsets.only(top: 10),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: MainColors.neutral600),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        selectedShippingMethodList[index] !=
                                                null
                                            ? selectedShippingMethodList[index]!
                                                .name
                                            : 'Select a shipping method',
                                        style: MainFonts.mainFonts.copyWith(
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios,
                                        size: 16,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  // if (shippingMethod != null &&
                  //     widget.deliveryAddressData != null)
                  //   Container(
                  //     width: MediaQuery.of(context).size.width,
                  //     color: Colors.white,
                  //     padding: const EdgeInsets.all(16),
                  //     child: Column(
                  //       crossAxisAlignment: CrossAxisAlignment.start,
                  //       children: [
                  //         Container(
                  //           margin: const EdgeInsets.only(bottom: 16),
                  //           child: Text(
                  //             'Select a shipping method',
                  //             style: MainFonts.mainFonts.copyWith(
                  //               fontSize: 14,
                  //               fontWeight: FontWeight.w700,
                  //               color: Colors.black,
                  //             ),
                  //           ),
                  //         ),
                  //         ListView.builder(
                  //             itemCount: shippingMethod!.result.length,
                  //             shrinkWrap: true,
                  //             physics: const NeverScrollableScrollPhysics(),
                  //             itemBuilder: (context, index) {
                  //               var e = shippingMethod!.result[index];

                  //               return ShippingMethodCard(
                  //                   data: e,
                  //                   onSelected: (e) {
                  //                     setState(() {
                  //                       selectedShippingMethod = e;
                  //                     });
                  //                   },
                  //                   selectedData: selectedShippingMethod);
                  //               // return PaymentMethodCard(
                  //               //     e: e,
                  //               //     onSelected: (e) {
                  //               //       setState(() {
                  //               //         selectedPayment = e;
                  //               //       });
                  //               //     },
                  //               //     selectedPayment: selectedPayment);
                  //             }),
                  //         const SizedBox(
                  //           height: 8,
                  //         ),
                  //       ],
                  //     ),
                  //   ),

                  Container(
                    margin: const EdgeInsets.only(bottom: 16, top: 16),
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Order summary',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Subtotal',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              CurrencyFormatter.formatCurrency.format(subtotal),
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                color: MainColors.gray900,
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
                              'Total',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              CurrencyFormatter.formatCurrency.format(subtotal),
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                color: MainColors.gray900,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    color: Colors.white,
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Text(
                            'Select a payment method',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        ListView.builder(
                            itemCount: 3,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var e = PaymentDummies.paymentList()[index];
                              return PaymentMethodCard(
                                  e: e,
                                  onSelected: (e) {
                                    setState(() {
                                      selectedPayment = e;
                                    });
                                  },
                                  selectedPayment: selectedPayment);
                            }),
                        const SizedBox(
                          height: 8,
                        ),
                        GestureDetector(
                          onTap: () {
                            context.push('/payment-method');
                          },
                          child: Text(
                            'View all payment method',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: MainColors.primaryPurple,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    offset: const Offset(0, -2),
                    color: Colors.black.withOpacity(.12),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total payment',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        CurrencyFormatter.formatCurrency.format(subtotal),
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: MainColors.gray900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      checkoutBloc.add(PlaceOrder(
                        subtotal: subtotal,
                        paymentMethod: selectedPayment.code,
                        addressId: widget.deliveryAddressData!.id,
                        deliveryType: widget.deliveryAddressData != null
                            ? 'DELIVER'
                            : 'MEETUP',
                        productId: '',
                        products: products,
                      ));
                      // context.push('/how-to-pay');
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(MediaQuery.of(context).size.width, 48),
                      backgroundColor: MainColors.primaryPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Place order',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
