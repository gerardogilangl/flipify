import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  LocalDatasource localDatasource;
  var messageRemoteDatasource = sl<MessageDatasource>();
  ChatBloc({
    required this.localDatasource,
  }) : super(ChatInitial()) {
    on<FetchChatResources>(mapFetchChatResourcesToState);
  }

  void mapFetchChatResourcesToState(FetchChatResources event, emit) async {
    emit(FetchChatResourcesLoading());
    try {
      emit(FetchChatResourcesSuccess(login: localDatasource.loginData));
    } catch (e) {
      emit(FetchChatResourcesFailure(message: e.toString()));
    }
  }
}
