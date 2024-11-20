import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_write_form_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/make_offer_widget.dart';

class ChatDetailBottomWidget extends StatelessWidget {
  final int index;
  final Function(int val) onTabChanged;
  final TextEditingController priceController;
  final TextEditingController messageController;
  final Function(String val) onSelectedPrice;
  final Function() onSendMessageTap;
  final Function() onSubmitOffer;
  final FocusNode focusNode;
  final ProductDetailModels? productData;
  const ChatDetailBottomWidget({
    super.key,
    required this.index,
    required this.onTabChanged,
    required this.priceController,
    required this.messageController,
    required this.onSelectedPrice,
    required this.onSendMessageTap,
    required this.focusNode,
    required this.onSubmitOffer,
    this.productData,
  });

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
            onTap: onTabChanged,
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
                text: 'Make Offer',
              ),
            ],
          ),
          if (index == 0)
            ChatWriteFormWidget(
              focusNode: focusNode,
              messageController: messageController,
              onSendMessageTap: onSendMessageTap,
            )
          else
            MakeOfferWidget(
              productData: productData,
              priceController: priceController,
              onSelectedPrice: onSelectedPrice,
              onSubmitOffer: onSubmitOffer,
            ),
        ],
      ),
    );
  }
}
