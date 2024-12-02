import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_dummies/delivery_address_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/delivery_address_models/delivery_address_models.dart';

class DeliveryAddressCard extends StatelessWidget {
  final DeliveryAddressData data;
  final DeliveryAddressData? selectedAddress;
  final Function(DeliveryAddressData val) onAddressSelected;
  const DeliveryAddressCard({
    super.key,
    required this.data,
    required this.selectedAddress,
    required this.onAddressSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onAddressSelected(data);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        // padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selectedAddress == data ? MainColors.green50 : Colors.white,
          border: Border.all(
            strokeAlign: BorderSide.strokeAlignOutside,
            color: selectedAddress == data
                ? MainColors.green500
                : MainColors.gray300,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (selectedAddress == data)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: const BoxDecoration(
                      color: MainColors.green700,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(4),
                        bottomLeft: Radius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Selected address',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            Container(
              margin: EdgeInsets.fromLTRB(
                  16, selectedAddress == data ? 0 : 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.name,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: MainColors.gray900,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      data.phone,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Text(
                    data.email,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: MainColors.gray900,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      data.address ?? '',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    child: Text(
                      data.notes ?? '',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: MainColors.gray900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
