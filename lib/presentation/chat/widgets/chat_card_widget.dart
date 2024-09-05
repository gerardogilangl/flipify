import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';
import 'package:secondhand_ecommerce/core/theme/main_fonts.dart';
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
                                border: Border.all(
                                  color: MainColors.red700,
                                ),
                                color: MainColors.gray300,
                                image: const DecorationImage(
                                  image: NetworkImage(
                                    'https://images.unsplash.com/photo-1468218457742-ee484fe2fe4c?q=80&w=3273&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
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
                            chat['firstId'] == login.pid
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

                          // Container(
                          //   margin: const EdgeInsets.only(top: 5),
                          //   padding: const EdgeInsets.symmetric(
                          //       horizontal: 12, vertical: 4),
                          //   decoration: BoxDecoration(
                          //     borderRadius: BorderRadius.circular(8),
                          //     color: data.backgroundOffer,
                          //   ),
                          //   child: Text(
                          //     'Offered you ${data.offer}',
                          //     style: MainFonts.mainFonts.copyWith(
                          //       fontSize: 14,
                          //       fontWeight: FontWeight.bold,
                          //       color: data.offerTextColor,
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        DateFormat('HH:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                                chat['timeStamp'].seconds * 1000)),
                        style: MainFonts.mainFonts.copyWith(
                          fontSize: 14,
                        ),
                      ),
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
