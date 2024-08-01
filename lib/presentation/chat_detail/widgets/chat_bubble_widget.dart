import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/chat_detail_dummies/chat_detail_dummies.dart';

class ChatBubbleWidget extends StatelessWidget {
  final ChatDetailDummies e;
  const ChatBubbleWidget({
    super.key,
    required this.e,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: e.type == 'receive' || e.type == 'price_update'
          ? MainAxisAlignment.start
          : MainAxisAlignment.end,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 11),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: e.type == 'receive' || e.type == 'price_update'
                ? Colors.white
                : e.type == 'offer'
                    ? MainColors.purple500
                    : MainColors.green500,
          ),
          child: Column(
            crossAxisAlignment: e.type == 'receive' || e.type == 'price_update'
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              if (e.type == 'offer')
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'YOUR OFFER',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      e.chat,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                )
              else if (e.type == 'price_update')
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PRICE UPDATED',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      e.chat,
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ],
                )
              else
                Text(
                  e.chat,
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: e.type == 'receive' ? Colors.black : Colors.white,
                  ),
                ),
              Text(
                e.time,
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  color: e.type == 'receive' || e.type == 'price_update'
                      ? MainColors.gray500
                      : Colors.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
