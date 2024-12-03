import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/order_detail_models/order_detail_models.dart';

class OrderDetailProductSection extends StatelessWidget {
  final OrderDetailModels orderDetail;
  const OrderDetailProductSection({
    super.key,
    required this.orderDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Row(
        children: [
          Image.asset(
            'assets/shop/racket.png',
            width: 60,
            height: 60,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Waiting for payment',
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.black,
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  CurrencyFormatter.formatCurrency
                      .format(int.parse(orderDetail.result.data.subtotal)),
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width / 1.4,
                child: RichText(
                  text: TextSpan(
                    text: 'Pay within',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 12,
                      color: MainColors.gray700,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: ' 23h 59m ',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: MainColors.gray700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: ' before the payment code expires',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: MainColors.gray700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
