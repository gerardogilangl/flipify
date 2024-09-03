import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';

abstract class MessageDatasource {
  Future<Map<String, dynamic>> insertMessage();
}

class MessageDatasourceImpl implements MessageDatasource {
  CollectionReference messages =
      FirebaseFirestore.instance.collection('messages');
  @override
  Future<Map<String, dynamic>> insertMessage() async {
    try {
      await messages.doc('1-2-2').set({
        'firstId': 1,
        'secondId': 2,
        'lastMessage': 'insertTest',
        'productId': 12,
        'timeStamp': DateTime.now(),
      }).then((val) {
        return {'message': 'Success'};
      }).catchError((e) {
        return {'message': 'Failure'};
      });
      return {'message': 'Failure'};
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
