part of 'chat_bloc.dart';

class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object> get props => [];
}

class ChatInitial extends ChatState {}

class FetchChatResourcesLoading extends ChatState {}

class FetchChatResourcesFailure extends ChatState {
  final String message;

  const FetchChatResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchChatResourcesSuccess extends ChatState {
  final LoginModels? login;
  const FetchChatResourcesSuccess({
    required this.login,
  });

  @override
  List<Object> get props => [];
}

class FetchChatDetailLoading extends ChatState {}

class FetchChatDetailFailure extends ChatState {
  final String message;

  const FetchChatDetailFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchChatDetailSuccess extends ChatState {
  final ProductDetailModels productData;
  final String chatId;
  final String secondId;
  final String productId;
  final String secondUsername;

  const FetchChatDetailSuccess({
    required this.productData,
    required this.chatId,
    required this.secondId,
    required this.productId,
    required this.secondUsername,
  });

  @override
  List<Object> get props => [productData];
}
