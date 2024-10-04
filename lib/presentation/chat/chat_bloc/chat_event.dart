part of 'chat_bloc.dart';

class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object> get props => [];
}

class FetchChatResources extends ChatEvent {}

class FetchChatDetail extends ChatEvent {
  final String chatId;
  final String secondId;
  final String productId;
  final String secondUsername;

  const FetchChatDetail({
    required this.chatId,
    required this.secondId,
    required this.productId,
    required this.secondUsername,
  });

  @override
  List<Object> get props => [
        chatId,
        secondId,
        productId,
        secondUsername,
      ];
}
