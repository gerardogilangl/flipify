import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/offering_models/offering_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/accept_offer_bottom_sheet.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_write_form_widget.dart';

class ReceiveOfferBottomSheet extends StatefulWidget {
  final int index;
  final Function(int inndex) onTabChanged;
  final TextEditingController messageController;
  final FocusNode focusNode;
  final Function() onSendMessageTap;
  final Function(String val) onResponseOffer;
  final OfferingModels? offering;
  final ProductDetailModels? productDetail;
  const ReceiveOfferBottomSheet({
    super.key,
    required this.index,
    required this.onTabChanged,
    required this.messageController,
    required this.onSendMessageTap,
    required this.onResponseOffer,
    required this.focusNode,
    required this.offering,
    this.productDetail,
  });

  @override
  State<ReceiveOfferBottomSheet> createState() =>
      _ReceiveOfferBottomSheetState();
}

class _ReceiveOfferBottomSheetState extends State<ReceiveOfferBottomSheet> {
  int priceDifference = 0;
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 1)).then((e) {
      if (widget.productDetail != null &&
          widget.offering != null &&
          widget.offering!.result != null) {
        setState(() {
          priceDifference = int.parse(
                  widget.productDetail!.result.product.price.split('.').first) -
              int.parse(widget.offering!.result!.first.value
                  .toString()
                  .split('.')
                  .first);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 100),
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            onTap: widget.onTabChanged,
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorColor: MainColors.green500,
            dividerColor: MainColors.gray300,
            unselectedLabelStyle: MainFonts.mainFonts.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            labelStyle: MainFonts.mainFonts.copyWith(
                fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black),
            tabs: const [
              Tab(
                text: 'Chat',
              ),
              Tab(
                text: 'Offer',
              ),
            ],
          ),
          if (widget.index == 0)
            ChatWriteFormWidget(
              messageController: widget.messageController,
              onSendMessageTap: widget.onSendMessageTap,
              focusNode: widget.focusNode,
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 4),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: MainColors.gray500,
                            width: .1,
                          ),
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/shop/racket.png',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Text(
                        'Current price: ',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          color: MainColors.gray500,
                        ),
                      ),
                      Text(
                        widget.productDetail != null
                            ? widget.productDetail!.result.offeringValue != null
                                ? CurrencyFormatter.formatCurrency.format(
                                    widget.productDetail!.result.offeringValue!)
                                : CurrencyFormatter.formatCurrency.format(
                                    int.parse(widget
                                        .productDetail!.result.product.price
                                        .split('.')
                                        .first))
                            : 'N/A',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                      top: 24,
                      bottom: 4,
                    ),
                    child: Text(
                      'Buyer’s offer',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Rp',
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              widget.offering != null &&
                                      widget.offering!.result != null
                                  ? widget.offering!.result!.first.value
                                      .toString()
                                      .split('.')
                                      .first
                                  : 'N/A',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 6),
                              height: 1,
                              color: Colors.black,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Price difference: - ${CurrencyFormatter.formatCurrency.format(priceDifference)}',
                    style: MainFonts.mainFonts.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      color: MainColors.gray500,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton(
                          onPressed: widget.offering != null &&
                                  widget.offering!.result != null &&
                                  widget.offering!.result!.first.status == 0
                              ? () {
                                  widget.onResponseOffer('1');
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(
                                MediaQuery.of(context).size.width / 2.3, 48),
                            backgroundColor: MainColors.red500,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Reject offer',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: widget.offering != null &&
                                  widget.offering!.result != null &&
                                  widget.offering!.result!.first.status == 0
                              ? () {
                                  AcceptOfferBottomSheet
                                      .showAcceptOfferBottomSheet(context,
                                          onConfirm: () {
                                    widget.onResponseOffer('2');
                                    context.pop();
                                  },
                                          currentPrice: int.parse(widget
                                              .productDetail!
                                              .result
                                              .product
                                              .price
                                              .split('.')
                                              .first),
                                          buyerOfferPrice: widget
                                              .offering!.result!.first.value);
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(
                                MediaQuery.of(context).size.width / 2.3, 48),
                            backgroundColor: MainColors.primaryPurple,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Accept',
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
