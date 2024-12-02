import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:http/http.dart';
import 'package:injectable/injectable.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/message_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/offering_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/datasource/product_remote_datasource.dart';
import 'package:secondhand_ecommerce/data/entities/login_models/login_models.dart';
import 'package:secondhand_ecommerce/data/entities/offering_models/offering_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_detail_models/product_detail_models.dart';
import 'package:secondhand_ecommerce/data/entities/product_models/product_models.dart';
import 'package:secondhand_ecommerce/injection/injection_container.dart';

part 'chat_detail_event.dart';
part 'chat_detail_state.dart';

class ChatDetailBloc extends Bloc<ChatDetailEvent, ChatDetailState> {
  var messageRemoteDatasource = sl<MessageDatasource>();
  var productRemoteDatasource = sl<ProductRemoteDatasource>();
  var offeringRemoteDatasource = sl<OfferingRemoteDatasource>();
  LocalDatasource localDatasource;
  ChatDetailBloc({
    required this.localDatasource,
  }) : super(ChatDetailInitial()) {
    on<SendChatMessage>(mapSendChatMessageToState);

    on<FetchChatDetailResources>(mapFetchChatDetailResourcesToState);

    on<ResponseOffer>(mapResponseOfferToState);
  }

  void mapSendChatMessageToState(SendChatMessage event, emit) async {
    emit(SendChatMessageLoading());
    try {
      var firstId = localDatasource.loginData!.user.id;
      bool sendMessage = true;
      if (event.offer != null && event.isCreateOffer) {
        final resOfferSubmit = await offeringRemoteDatasource.createOffer(
          value: event.offer.toString(),
          productId: event.productId,
          chatId: event.chatId.toString(),
          buyerId: firstId,
        );

        if (resOfferSubmit['status'] == false) {
          sendMessage = false;
          emit(SendChatMessageFailure(message: resOfferSubmit['message']));
        }
      }

      if (sendMessage) {
        final firstUsername =
            '${localDatasource.loginData!.user.firstName} ${localDatasource.loginData!.user.lastName}';
        final response = await messageRemoteDatasource.insertMessage(
          firstId: firstId,
          firstUsername: firstUsername,
          secondId: event.secondId,
          secondUsername: event.secondUsername,
          productId: event.productId,
          message: event.message,
          chatId: event.chatId,
          offer: event.offer,
          offerStatus: event.offerStatus,
        );

        if (response != null) {
          if (response['message'] == 'Success') {
            emit(SendChatMessageSuccess());
          } else {
            emit(SendChatMessageFailure(message: response['message']));
          }
        }
      }
    } catch (e) {
      emit(SendChatMessageFailure(message: e.toString()));
    }
  }

  void mapFetchChatDetailResourcesToState(
      FetchChatDetailResources event, emit) async {
    emit(FetchChatDetailResourcesLoading());
    try {
      OfferingModels? offeringModels;
      var chat = await FirebaseFirestore.instance
          .collection('messages')
          .doc(event.chatId)
          .get();
      Map<String, dynamic> productResponse = {};

      productResponse = await productRemoteDatasource.fetchProductDetail(
          productId: event.productId,
          buyerId: event.buyerId,
          chatId: event.chatId);

      final offeringResponse = await offeringRemoteDatasource.fetchOffer(
        chatId: event.chatId.toString(),
      );

      // if (offeringResponse['offer_price'] != null) {
      offeringModels = OfferingModels.fromJson(offeringResponse);
      // }

      emit(
        FetchChatDetailResourcesSuccess(
          login: localDatasource.loginData,
          productData: ProductDetailModels.fromJson(productResponse),
          offeringModels: offeringModels,
        ),
      );
    } catch (e) {
      emit(FetchChatDetailResourcesFailure(message: e.toString()));
    }
  }

  void mapResponseOfferToState(ResponseOffer event, emit) async {
    emit(ResponseOfferLoading());
    try {
      final response = await offeringRemoteDatasource.counterOffer(
          status: event.action, id: event.id);

      if (response['status'] == true) {
        emit(ResponseOfferSuccess(
          offerStatus: event.action,
        ));
      } else {
        emit(ResponseOfferFailure(message: response['message']));
      }
    } catch (e) {
      emit(ResponseOfferFailure(message: e.toString()));
    }
  }
}
