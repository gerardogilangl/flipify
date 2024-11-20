import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/chat_detail_dummies/chat_detail_dummies.dart';

class ChatBubbleWidget extends StatelessWidget {
  final String userId;
  final Map<String, dynamic> e;
  const ChatBubbleWidget({
    super.key,
    required this.e,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: e['firstId'].toString() == userId
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(vertical: 11),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: e['secondId'] == userId && e['offer'] == null
                ? Colors.white
                : e['offer'] != null && e['offerStatus'] == null
                    ? MainColors.purple500
                    : e['offerStatus'].toString() == '1'
                        ? MainColors.red500
                        : MainColors.green500,
          ),
          child: Column(
            crossAxisAlignment: e['secondId'] == userId
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              if (e['offer'] != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      e['secondId'] == userId && e['offerStatus'] == null
                          ? 'OFFER'
                          : e['offerStatus'] == '1'
                              ? 'Rejected'
                              : e['offerStatus'] == '2'
                                  ? 'Accepted'
                                  : 'YOUR OFFER',
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      CurrencyFormatter.formatCurrency.format(
                          int.parse(e['offer'].toString().replaceAll('.', ''))),
                      style: MainFonts.mainFonts.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                )
              // else if (e.type == 'price_update')
              //   Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     children: [
              //       Text(
              //         'PRICE UPDATED',
              //         style: MainFonts.mainFonts.copyWith(
              //           fontSize: 16,
              //           color: Colors.black,
              //         ),
              //       ),
              //       Text(
              //         e.chat,
              //         style: MainFonts.mainFonts.copyWith(
              //           fontSize: 24,
              //           fontWeight: FontWeight.w700,
              //           color: Colors.black,
              //         ),
              //       ),
              //     ],
              //   )
              else
                Text(
                  e['offer'] ?? e['lastMessage'],
                  style: MainFonts.mainFonts.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color:
                        e['secondId'] == userId ? Colors.black : Colors.white,
                  ),
                ),
              Text(
                DateFormat('HH:mm').format(DateTime.fromMillisecondsSinceEpoch(
                    e['timeStamp'].seconds * 1000)),
                style: MainFonts.mainFonts.copyWith(
                  fontSize: 14,
                  color: e['secondId'] == userId && e['offer'] == null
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
