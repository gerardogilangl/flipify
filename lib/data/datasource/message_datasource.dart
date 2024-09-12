import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';

abstract class MessageDatasource {
  Future<Map<String, dynamic>> insertMessage({
    required String firstId,
    required String secondId,
    required String productId,
    required String message,
    required String firstUsername,
    required String secondUsername,
    required String? chatId,
    required String? offer,
  });

  Future<Map<String, dynamic>> fetchMessage();
}

class MessageDatasourceImpl implements MessageDatasource {
  CollectionReference messages =
      FirebaseFirestore.instance.collection('messages');
  @override
  Future<Map<String, dynamic>> insertMessage({
    required String firstId,
    required String secondId,
    required String productId,
    required String message,
    required String firstUsername,
    required String secondUsername,
    required String? chatId,
    required String? offer,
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
        'timeStamp': DateTime.now(),
      }).then((val) {
        var docs = messages.doc(docsId);
        docs.collection('details').add({
          'firstId': firstId,
          'secondId': secondId,
          'lastMessage': message,
          'offer': offer,
          'timeStamp': DateTime.now(),
        }).then((e) {
          return {'message': 'Success'};
        }).catchError((e) {
          print('disini');
          return {'message': 'Failure'};
        });
      }).catchError((e) {
        return {'message': 'Failure'};
      });

      Future.delayed(const Duration(seconds: 1));

      return {'message': 'Failure'};
    } catch (e) {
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
}
