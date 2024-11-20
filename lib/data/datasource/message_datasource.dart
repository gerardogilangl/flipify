// ignore_for_file: invalid_return_type_for_catch_error

import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';

abstract class MessageDatasource {
  Future<Map<String, dynamic>?> insertMessage({
    required String firstId,
    required String secondId,
    required String productId,
    required String message,
    required String firstUsername,
    required String secondUsername,
    required String? chatId,
    required String? offer,
    required String? offerStatus,
  });

  Future<Map<String, dynamic>> fetchMessage();

  Future<Map<String, dynamic>> readMessage(
      {required String type, required String chatId});
}

class MessageDatasourceImpl implements MessageDatasource {
  CollectionReference messages =
      FirebaseFirestore.instance.collection('messages');
  @override
  Future<Map<String, dynamic>?> insertMessage({
    required String firstId,
    required String secondId,
    required String productId,
    required String message,
    required String firstUsername,
    required String secondUsername,
    required String? chatId,
    required String? offer,
    required String? offerStatus,
  }) async {
    try {
      var docsId = chatId ?? '$firstId:$secondId:$productId';

      await messages.doc(docsId).set({
        'firstId': firstId,
        'firstUsername': firstUsername,
        'secondId': secondId,
        'secondUsername': secondUsername,
        'lastMessage': message,
        'productId': productId,
        'offer': offer,
        'isRead': 0,
        'offerStatus': offerStatus,
        'timeStamp': DateTime.now(),
      }).then((val) {
        var docs = messages.doc(docsId);
        docs.collection('details').add({
          'firstId': firstId,
          'secondId': secondId,
          'lastMessage': message,
          'offer': offer,
          'offerStatus': offerStatus,
          'timeStamp': DateTime.now(),
        }).then((e) {
          return {'message': 'Success'};
        }).catchError((e) {
          return {'message': e.toString()};
        });
      }).catchError((e) {
        return {'message': e.toString()};
      });

      return {'message': 'Success'};
    } on SocketException {
      rethrow;
    } catch (e) {
      print(e);
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> fetchMessage() async {
    try {
      final response = await messages.get();
      print(response);
      return {'res': response.docs};
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> readMessage({
    required String type,
    required String chatId,
  }) async {
    try {
      await messages.doc(chatId).update({'isRead': 1});

      return {'res': 'success'};
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
