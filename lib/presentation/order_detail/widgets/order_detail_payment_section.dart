import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/order_detail_models/order_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/payment_dummies/payment_dummies.dart';

class OrderDetailPaymentSection extends StatelessWidget {
  final OrderDetailModels orderDetail;
  const OrderDetailPaymentSection({
    super.key,
    required this.orderDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/payment/bca.png',
                width: 38,
                height: 20,
              ),
              Text(
                PaymentDummies.paymentList()
                    .where(
                        (e) => e.code == orderDetail.result.data.payment_method)
                    .first
                    .name,
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: MainColors.gray200,
            margin: const EdgeInsets.symmetric(vertical: 8),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Virtual account code',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 12,
                  color: MainColors.gray900,
                ),
              ),
              Row(
                children: [
                  Text(
                    '9876543210123',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: const Icon(
                      Icons.copy,
                      size: 16,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total payment',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 12,
                  color: MainColors.gray900,
                ),
              ),
              Row(
                children: [
                  Text(
                    CurrencyFormatter.formatCurrency
                        .format(int.parse(orderDetail.result.data.subtotal)),
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    child: const Icon(
                      Icons.copy,
                      size: 16,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
