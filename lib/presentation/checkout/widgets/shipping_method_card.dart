import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/entities/shipping_method_models/shipping_method_models.dart';

class ShippingMethodCard extends StatelessWidget {
  final ShippingMethodData data;
  final ShippingMethodData? selectedData;
  final Function(ShippingMethodData data) onSelected;
  const ShippingMethodCard({
    super.key,
    required this.data,
    required this.onSelected,
    required this.selectedData,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSelected(data);
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (data.image.isNotEmpty)
                    Image.network(
                      '${ApiClients.mediaShippingUrl}/${data.image}',
                      fit: BoxFit.contain,
                      width: 38,
                      height: 20,
                    ),
                  Text(
                    data.name,
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selectedData == data
                        ? MainColors.primaryPurple
                        : MainColors.gray500,
                    width: selectedData == data ? 5 : 1,
                  ),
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
        ],
      ),
    );
  }
}
