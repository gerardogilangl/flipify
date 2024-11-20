part of 'chat_detail_bloc.dart';

class ChatDetailEvent extends Equatable {
  const ChatDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchChatDetailResources extends ChatDetailEvent {
  final String chatId;
  final String productId;
  final String buyerId;

  const FetchChatDetailResources({
    required this.chatId,
    required this.productId,
    required this.buyerId,
  });

  @override
  List<Object> get props => [];
}

class SendChatMessage extends ChatDetailEvent {
  final String secondId;
  final String secondUsername;
  final String message;
  final String productId;
  final String? chatId;
  final String? offer;
  final String? offerStatus;
  final bool isCreateOffer;

  const SendChatMessage({
    required this.secondId,
    required this.secondUsername,
    required this.message,
    required this.productId,
    required this.isCreateOffer,
    this.chatId,
    this.offer,
    this.offerStatus,
  });

  @override
  List<Object> get props => [
        secondId,
        message,
        productId,
      ];
}

class ResponseOffer extends ChatDetailEvent {
  final String action;
  final String id;

  const ResponseOffer({
    required this.action,
    required this.id,
  });

  @override
  List<Object> get props => [action];
}
