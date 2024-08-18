import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';

class ChatCardWidget extends StatelessWidget {
  final ChatDummies data;
  final Function() onTap;
  const ChatCardWidget({
    super.key,
    required this.data,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 48,
                        child: Stack(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(right: 8),
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: data.isBlocked
                                    ? Border.all(
                                        color: MainColors.red700,
                                      )
                                    : null,
                                color: MainColors.gray300,
                                image: DecorationImage(
                                  image: NetworkImage(
                                    data.profilePic,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            if (data.isBlocked)
                              Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: MainColors.red700,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      'Blocked',
                                      style: MainFonts.mainFonts.copyWith(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.name,
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width / 1.8,
                            child: Text(
                              data.chat,
                              overflow: TextOverflow.ellipsis,
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: data.backgroundOffer,
                            ),
                            child: Text(
                              'Offered you ${data.offer}',
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: data.offerTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        data.time,
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        child: Image.asset(
                          data.productImage,
                          width: 48,
                          height: 48,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: MainColors.gray300,
            ),
          ],
        ),
      ),
    );
  }
}
