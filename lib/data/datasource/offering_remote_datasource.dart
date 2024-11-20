import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class OfferingRemoteDatasource {
  Future<Map<String, dynamic>> createOffer({
    required String chatId,
    required String value,
    required String productId,
    required String buyerId,
  });

  Future<Map<String, dynamic>> fetchOffer({
    required String chatId,
  });

  Future<Map<String, dynamic>> counterOffer({
    required String status,
    required String id,
  });
}

class OfferingRemoteDatasourceImpl implements OfferingRemoteDatasource {
  LocalDatasource localDatasource = LocalDatasource();
  @override
  Future<Map<String, dynamic>> createOffer({
    required String chatId,
    required String value,
    required String productId,
    required String buyerId,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      final response = await http.post(
        Uri.parse(ApiClients.offeringUrl),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: "application/json",
        },
        body: json.encode({
          "chat_id": chatId,
          "value": int.parse(value),
          "buyer_id": buyerId,
          "product_id": productId
        }),
      );

      print(response.body);

      return json.decode(response.body) as Map<String, dynamic>;
    } on SocketException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> fetchOffer({
    required String chatId,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      final response = await http.get(
        Uri.parse('${ApiClients.offeringUrl}?chat_id=$chatId'),
        headers: {HttpHeaders.authorizationHeader: 'Bearer $token'},
      );

      print(response.body);

      return json.decode(response.body);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> counterOffer({
    required String status,
    required String id,
  }) async {
    try {
      /// OFFERING STATUS
      /// 0 : Pending
      /// 1 : Rejected
      /// 2 : Approved
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      print(json.encode({
        "status": int.parse(status),
      }));

      final response = await http.put(
        Uri.parse('${ApiClients.offeringUrl}/$id'),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
        body: json.encode({
          "status": int.parse(status),
        }),
      );

      // "Accepted/Declined"

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
