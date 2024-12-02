import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
import 'package:secondhand_ecommerce/core/utils/currency_formatter.dart';
import 'package:secondhand_ecommerce/data/entities/chat_dummies/chat_dummies.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';

class ChatCardWidget extends StatelessWidget {
  final ChatDummies? data;
  final QueryDocumentSnapshot<Map<String, dynamic>> chat;
  final Function() onTap;
  final LoginModels login;
  const ChatCardWidget({
    super.key,
    required this.data,
    required this.onTap,
    required this.chat,
    required this.login,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: login.user.id == chat['secondId'] && chat['isRead'] == 0
            ? Colors.green[100]
            : Colors.white,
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
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                // border: Border.all(
                                //   color: MainColors.red700,
                                // ),
                                color: MainColors.gray300,
                                image: DecorationImage(
                                  image: NetworkImage(
                                    'https://static-00.iconduck.com/assets.00/profile-default-icon-2048x2045-u3j7s5nj.png',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            // if (data.isBlocked)
                            //   Column(
                            //     mainAxisAlignment: MainAxisAlignment.end,
                            //     children: [
                            //       Container(
                            //         padding: const EdgeInsets.symmetric(
                            //           horizontal: 4,
                            //           vertical: 2,
                            //         ),
                            //         decoration: BoxDecoration(
                            //           color: MainColors.red700,
                            //           borderRadius: BorderRadius.circular(4),
                            //         ),
                            //         child: Text(
                            //           'Blocked',
                            //           style: MainFonts.mainFonts.copyWith(
                            //               fontSize: 10,
                            //               fontWeight: FontWeight.w700,
                            //               color: Colors.white),
                            //         ),
                            //       ),
                            //     ],
                            //   ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chat['firstId'] == login.user.id
                                ? chat['secondUsername']
                                : chat['firstUsername'],
                            style: MainFonts.mainFonts.copyWith(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width / 1.8,
                            child: Text(
                              chat['lastMessage'],
                              overflow: TextOverflow.ellipsis,
                              style: MainFonts.mainFonts.copyWith(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          if (chat.data().containsKey('offer') &&
                              chat.data()['offer'] != null)
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: MainColors.blue50,
                              ),
                              child: Text(
                                'Offered you ${CurrencyFormatter.formatCurrency.format(int.parse(chat.data()['offer'].toString().split('.').first))}',
                                style: MainFonts.mainFonts.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: MainColors.blue700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        DateFormat('HH:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                                chat['timeStamp'].seconds * 1000)),
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                        ),
                      ),
                      // if (login.user.id == chat['secondId'] &&
                      //     chat['isRead'] == 0)
                      //   Container(
                      //     width: 15,
                      //     height: 15,
                      //     margin: const EdgeInsets.only(top: 10),
                      //     decoration: const BoxDecoration(
                      //       shape: BoxShape.circle,
                      //       color: MainColors.green400,
                      //     ),
                      //   ),
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        child: Image.network(
                          'https://images.tokopedia.net/img/cache/700/VqbcmM/2023/11/7/8effe035-c2e0-4785-8f60-60079ff785ab.jpg',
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
