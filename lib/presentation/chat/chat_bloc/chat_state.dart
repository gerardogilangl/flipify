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
