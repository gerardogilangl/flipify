import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  LocalDatasource localDatasource;
  var messageRemoteDatasource = sl<MessageDatasource>();
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  ChatBloc({
    required this.localDatasource,
  }) : super(ChatInitial()) {
    on<FetchChatResources>(mapFetchChatResourcesToState);

    on<FetchChatDetail>(mapFetchChatDetailToState);
  }

  void mapFetchChatResourcesToState(FetchChatResources event, emit) async {
    emit(FetchChatResourcesLoading());
    try {
      emit(FetchChatResourcesSuccess(login: localDatasource.loginData));
    } catch (e) {
      emit(FetchChatResourcesFailure(message: e.toString()));
    }
  }

  void mapFetchChatDetailToState(FetchChatDetail event, emit) async {
    // emit(FetchChatDetailLoading());
    // try {
    print(event.isReceiver);
    if (event.isReceiver) {
      messageRemoteDatasource.readMessage(type: "1", chatId: event.chatId);
    }
    final productDataRes = await productRemoteDatasource.fetchProductDetail(
        productId: event.productId, buyerId: null);

    emit(FetchChatDetailSuccess(
      productData: ProductDetailModels.fromJson(productDataRes),
      chatId: event.chatId,
      secondId: event.secondId,
      productId: event.productId,
      secondUsername: event.secondUsername,
    ));
    // } catch (e) {
    //   emit(FetchChatDetailFailure(message: e.toString()));
    // }
  }
}
