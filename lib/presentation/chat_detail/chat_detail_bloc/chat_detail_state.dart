part of 'chat_detail_bloc.dart';

class ChatDetailState extends Equatable {
  const ChatDetailState();

  @override
  List<Object> get props => [];
}

class ChatDetailInitial extends ChatDetailState {}

class SendChatMessageLoading extends ChatDetailState {}

class SendChatMessageFailure extends ChatDetailState {
  final String message;

  const SendChatMessageFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class SendChatMessageSuccess extends ChatDetailState {}

class FetchChatDetailResourcesLoading extends ChatDetailState {}

class FetchChatDetailResourcesFailure extends ChatDetailState {
  final String message;

  const FetchChatDetailResourcesFailure({
    required this.message,
  });

  @override
  List<Object> get props => [message];
}

class FetchChatDetailResourcesSuccess extends ChatDetailState {
  final LoginModels? login;
  final ProductDetailModels? productData;
  final OfferingModels? offeringModels;

  const FetchChatDetailResourcesSuccess({
    required this.login,
    this.productData,
    this.offeringModels,
  });

  @override
  List<Object> get props => [];
}

class ResponseOfferLoading extends ChatDetailState {}

class ResponseOfferFailure extends ChatDetailState {
  final String message;

  const ResponseOfferFailure({
    required this.message,
  });

  @override
  List<Object> get props => [
        message,
      ];
}

class ResponseOfferSuccess extends ChatDetailState {
  final String offerStatus;

  const ResponseOfferSuccess({
    required this.offerStatus,
  });

  @override
  List<Object> get props => [offerStatus];
}
