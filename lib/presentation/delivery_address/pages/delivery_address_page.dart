import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_dummies/delivery_address_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_models/delivery_address_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/blocs/delivery_address_bloc.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_card.dart';

class DeliveryAddressPage extends StatefulWidget {
  final ProductDetailModels? productDetail;
  const DeliveryAddressPage({
    super.key,
    this.productDetail,
  });

  @override
  State<DeliveryAddressPage> createState() => _DeliveryAddressPageState();
}

class _DeliveryAddressPageState extends State<DeliveryAddressPage> {
  DeliveryAddressBloc deliveryAddressBloc = DeliveryAddressBloc();
  DeliveryAddressData? selectedAddress;
  DeliveryAddressModels? deliveryAddress;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => deliveryAddressBloc..add(FetchDeliveryAddress()),
      child: BlocConsumer<DeliveryAddressBloc, DeliveryAddressState>(
        listener: (context, state) {
          print(state);
          if (state is FetchDeliveryAddressSuccess) {
            setState(() {
              deliveryAddress = state.data;
              selectedAddress =
                  state.data.result.where((e) => e.is_primary).firstOrNull;
            });
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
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
                'Delivery Address',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    context.pushReplacement('/add-delivery-address');
                  },
                  icon: const Icon(
                    Icons.add,
                  ),
                ),
              ],
            ),
            body: ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount:
                  deliveryAddress != null ? deliveryAddress!.result.length : 0,
              itemBuilder: (context, index) {
                var data = deliveryAddress!.result[index];
                return DeliveryAddressCard(
                  data: data,
                  selectedAddress: selectedAddress,
                  onAddressSelected: (val) {
                    setState(() {
                      selectedAddress = val;
                    });
                  },
                );
              },
            ),
            bottomNavigationBar: widget.productDetail != null
                ? DeliveryAddressBottomWidget(
                    onTap: () {
                      context.push('/checkout', extra: {
                        'productDetail': [widget.productDetail!.result],
                        'addressData': selectedAddress,
                      });
                    },
                  )
                : null,
          );
        },
      ),
    );
  }
}
