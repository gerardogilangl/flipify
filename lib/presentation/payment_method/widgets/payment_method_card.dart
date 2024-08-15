import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/payment_dummies/payment_dummies.dart';

class PaymentMethodCard extends StatelessWidget {
  final PaymentDummies e;
  final PaymentDummies selectedPayment;
  final Function(PaymentDummies e) onSelected;
  const PaymentMethodCard({
    super.key,
    required this.e,
    required this.onSelected,
    required this.selectedPayment,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onSelected(e);
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (e.image.isNotEmpty)
                    Image.asset(
                      e.image,
                      fit: BoxFit.contain,
                      width: 38,
                      height: 20,
                    ),
                  Text(
                    e.name,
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
                    color: selectedPayment == e
                        ? MainColors.primaryPurple
                        : MainColors.gray500,
                    width: selectedPayment == e ? 5 : 1,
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
