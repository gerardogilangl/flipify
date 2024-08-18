import 'package:flutter/material.dart';
import 'package:secondhand_ecommerce/core/theme/main_colors.dart';

class ChatDummies {
  final String profilePic;
  final String name;
  final String chat;
  final String offer;
  final Color backgroundOffer;
  final Color offerTextColor;
  final String time;
  final String productImage;
  final String type;
  final bool isBlocked;

  const ChatDummies({
    required this.profilePic,
    required this.name,
    required this.chat,
    required this.offer,
    required this.backgroundOffer,
    required this.offerTextColor,
    required this.time,
    required this.productImage,
    required this.type,
    required this.isBlocked,
  });

  static List<ChatDummies> listChats() {
    return [
      const ChatDummies(
        profilePic:
            'https://images.unsplash.com/photo-1468218457742-ee484fe2fe4c?q=80&w=3273&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        name: 'Jimmy',
        chat: 'thank you',
        offer: 'Rp4.900.000',
        backgroundOffer: MainColors.blue50,
        offerTextColor: MainColors.blue700,
        time: '15:17',
        productImage: 'assets/shop/racket.png',
        type: 'make-offer',
        isBlocked: false,
      ),
      const ChatDummies(
        profilePic:
            'https://images.unsplash.com/photo-1471864167314-e5f7e37e404c?q=80&w=3270&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        name: 'Gina',
        chat: 'is it still available?',
        offer: 'Rp4.900.000',
        backgroundOffer: MainColors.yellow50,
        offerTextColor: MainColors.yellow700,
        time: '23/08/23',
        productImage: 'assets/shop/racket.png',
        type: 'receive-offer',
        isBlocked: false,
      ),
      const ChatDummies(
        profilePic:
            'https://images.unsplash.com/photo-1471864167314-e5f7e37e404c?q=80&w=3270&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        name: 'Jhon',
        chat: 'can you send more picture in details',
        offer: 'Rp4.000.000',
        backgroundOffer: MainColors.red50,
        offerTextColor: MainColors.red700,
        time: '23/08/23',
        productImage: 'assets/shop/racket.png',
        type: 'receive-offer',
        isBlocked: false,
      ),
      const ChatDummies(
        profilePic:
            'https://images.unsplash.com/photo-1471864167314-e5f7e37e404c?q=80&w=3270&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
        name: 'Chris',
        chat: 'can you send more picture in details',
        offer: 'Rp4.000.000',
        backgroundOffer: MainColors.red50,
        offerTextColor: MainColors.red700,
        time: '23/08/23',
        productImage: 'assets/shop/racket.png',
        type: 'receive-offer',
        isBlocked: true,
      ),
    ];
  }
}
