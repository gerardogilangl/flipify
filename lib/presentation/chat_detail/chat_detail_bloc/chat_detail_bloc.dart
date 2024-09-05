import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'chat_detail_event.dart';
part 'chat_detail_state.dart';

class ChatDetailBloc extends Bloc<ChatDetailEvent, ChatDetailState> {
  var messageRemoteDatasource = sl<MessageDatasource>();
  LocalDatasource localDatasource;
  ChatDetailBloc({
    required this.localDatasource,
  }) : super(ChatDetailInitial()) {
    on<SendChatMessage>(mapSendChatMessageToState);

    on<FetchChatDetailResources>(mapFetchChatDetailResourcesToState);
  }

  void mapSendChatMessageToState(SendChatMessage event, emit) async {
    emit(SendChatMessageLoading());
    try {
      var firstId = localDatasource.loginData!.pid;
      final firstUsername =
          '${localDatasource.loginData!.firstName} ${localDatasource.loginData!.lastName}';
      final response = await messageRemoteDatasource.insertMessage(
        firstId: firstId,
        firstUsername: firstUsername,
        secondId: event.secondId,
        secondUsername: event.secondUsername,
        productId: event.productId,
        message: event.message,
        chatId: event.chatId,
        offer: event.offer,
      );

      if (response['message'] == 'Success') {
        emit(SendChatMessageSuccess());
      } else {
        emit(SendChatMessageFailure(message: response['message']));
      }
    } catch (e) {
      print(e);
      emit(SendChatMessageFailure(message: e.toString()));
    }
  }

  void mapFetchChatDetailResourcesToState(
      FetchChatDetailResources event, emit) {
    emit(FetchChatDetailResourcesLoading());
    try {
      emit(FetchChatDetailResourcesSuccess(login: localDatasource.loginData));
    } catch (e) {
      emit(FetchChatDetailResourcesFailure(message: e.toString()));
    }
  }
}
