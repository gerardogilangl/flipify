part of 'chat_detail_bloc.dart';

class ChatDetailEvent extends Equatable {
  const ChatDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchChatDetailResources extends ChatDetailEvent {}

class SendChatMessage extends ChatDetailEvent {
  final String secondId;
  final String secondUsername;
  final String message;
  final String productId;
  final String? chatId;
  final String? offer;

  const SendChatMessage({
    required this.secondId,
    required this.secondUsername,
    required this.message,
    required this.productId,
    this.chatId,
    this.offer,
  });

  @override
  List<Object> get props => [
        secondId,
        message,
        productId,
      ];
}
