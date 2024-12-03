import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/order_dummies/order_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/order_models/order_models.dart';
import 'package:secondhand_ecommerce/data/entities/seller_order_models/seller_order_models.dart';

class OrderCard extends StatelessWidget {
  final OrderResult? data;
  final SellerOrderResult? sellerOrder;
  final Function() onTap;
  const OrderCard({
    super.key,
    required this.data,
    required this.onTap,
    this.sellerOrder,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (sellerOrder != null)
                        Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 4),
                              width: 20,
                              height: 20,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: MainColors.gray50,
                                image: DecorationImage(
                                  image: NetworkImage(
                                      '${sellerOrder!.buyer.profile_picture}'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(
                              '${sellerOrder!.buyer.first_name} ${sellerOrder!.buyer.last_name}',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      Text(
                        data?.order.status ?? sellerOrder!.order.status,
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  if (data != null)
                    Column(
                      children: data!.product.map((e) {
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(right: 16),
                                    child: Image.network(
                                      '${ApiClients.mediaUrl}/${e.product_image.first}',
                                      width: 60,
                                      height: 60,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.asset(
                                          'assets/shop/product-1.png',
                                          width: 60,
                                          height: 60,
                                        );
                                      },
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        CurrencyFormatter.formatCurrency.format(
                                            int.parse(
                                                e.price.split('.').first)),
                                        style: MainFonts.mainFonts.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      SizedBox(
                                        width:
                                            MediaQuery.of(context).size.width /
                                                1.5,
                                        child: Text(
                                          e.title,
                                          style: MainFonts.mainFonts.copyWith(
                                            fontSize: 14,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.arrow_forward_ios,
                                size: 18,
                                color: Colors.black,
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    )
                  else
                    Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(right: 16),
                                child: Image.network(
                                  '${ApiClients.mediaUrl}/${sellerOrder!.order.product_image.where((e) => !e.contains('mp4')).first}',
                                  width: 60,
                                  height: 60,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      'assets/shop/product-1.png',
                                      width: 60,
                                      height: 60,
                                    );
                                  },
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    CurrencyFormatter.formatCurrency.format(
                                        int.parse(sellerOrder!.order.price
                                            .split('.')
                                            .first)),
                                    style: MainFonts.mainFonts.copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.of(context).size.width / 1.5,
                                    child: Text(
                                      sellerOrder!.order.title,
                                      style: MainFonts.mainFonts.copyWith(
                                        fontSize: 14,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 18,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total payment',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        data != null
                            ? CurrencyFormatter.formatCurrency.format(int.parse(
                                data!.order.subtotal.split('.').first))
                            : CurrencyFormatter.formatCurrency.format(int.parse(
                                sellerOrder!.order.price.split('.').first)),
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 16),
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: MainColors.gray60,
            ),
            if (sellerOrder != null && sellerOrder!.order.status == 'PAID')
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                child: RichText(
                  text: TextSpan(
                    text: 'Send the package before ',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 12,
                      color: Colors.black,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: ' 3 Jan 2024, 15:00 ',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: MainColors.red700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text: 'before the order expires',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  backgroundColor: MainColors.primaryPurple,
                  shadowColor: Colors.transparent,
                ),
                child: Text(
                  sellerOrder != null && sellerOrder!.order.status == 'CFRM'
                      ? 'Input Tracking Number'
                      : data != null && data!.order.status == 'UNPAID'
                          ? 'Pay'
                          : 'Confirm Order',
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
