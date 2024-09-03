import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/chat_detail_dummies/chat_detail_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_bubble_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/make_offer_bottom_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_detail_header.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/chat_write_form_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/make_offer_widget.dart';
import 'package:secondhand_ecommerce/presentation/chat_detail/widgets/receive_offer_bottom_sheet.dart';

class ChatDetailPage extends StatefulWidget {
  final ChatDummies chatDummies;
  final ProductSeller? seller;
  final ProductData? productData;
  const ChatDetailPage({
    super.key,
    required this.chatDummies,
    this.seller,
    this.productData,
  });

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  int bottomIndex = 0;

  TextEditingController priceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: MainColors.teal50,
        appBar: ChatDetailHeader(
          chat: widget.chatDummies,
          product: widget.productData,
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(200),
                      color: MainColors.gray500,
                    ),
                    child: Text(
                      'Today',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Column(
                  children: ChatDetailDummies.chatDetailList().map((e) {
                    return ChatBubbleWidget(e: e);
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: widget.chatDummies.type == 'make-offer'
            ? ChatDetailBottomWidget(
                index: bottomIndex,
                onTabChanged: (val) {
                  setState(() {
                    bottomIndex = val;
                  });
                },
                priceController: priceController,
                onSelectedPrice: (String val) {
                  setState(() {
                    priceController.text = val;
                  });
                },
              )
            : ReceiveOfferBottomSheet(
                index: bottomIndex,
                onTabChanged: (val) {
                  setState(() {
                    bottomIndex = val;
                  });
                },
              ),
      ),
    );
  }
}
