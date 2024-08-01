import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_dummies/delivery_address_dummies.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/delivery_address/widgets/delivery_address_card.dart';

class DeliveryAddressPage extends StatefulWidget {
  const DeliveryAddressPage({super.key});

  @override
  State<DeliveryAddressPage> createState() => _DeliveryAddressPageState();
}

class _DeliveryAddressPageState extends State<DeliveryAddressPage> {
  DeliveryAddressDummies selectedAddress =
      DeliveryAddressDummies.deliveryAddressList().first;
  @override
  Widget build(BuildContext context) {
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
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: DeliveryAddressDummies.deliveryAddressList().length,
              itemBuilder: (context, index) {
                var data = DeliveryAddressDummies.deliveryAddressList()[index];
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
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(
              onPressed: () {
                context.push('/add-delivery-address');
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(MediaQuery.of(context).size.width - 32, 50),
                shadowColor: Colors.transparent,
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: const BorderSide(
                    color: Colors.black,
                  ),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add,
                    color: Colors.black,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Text(
                    'Add more address',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: DeliveryAddressBottomWidget());
  }
}
