import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/data/datasource/local_datasource.dart';

abstract class OfferingRemoteDatasource {
  Future<Map<String, dynamic>> createOffer({
    required String firebaseId,
    required String offer,
    required String productId,
  });

  Future<Map<String, dynamic>> fetchOffer({
    required String firebaseId,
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
    required String firebaseId,
    required String offer,
    required String productId,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      final response = await http.post(
        Uri.parse(ApiClients.negotiationNewUrl),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: "application/json",
        },
        body: json.encode({
          "firebase_id": firebaseId,
          "offer": int.parse(offer),
          "product_id": int.parse(productId),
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
    required String firebaseId,
  }) async {
    try {
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      print('${ApiClients.negotiationUrl}/$firebaseId');

      final response = await http.get(
          Uri.parse('${ApiClients.negotiationUrl}/$firebaseId'),
          headers: {HttpHeaders.authorizationHeader: 'Bearer $token'});

      return json.decode(response.body) != null
          ? json.decode(response.body) as Map<String, dynamic>
          : {};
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
      var token = localDatasource.loginData != null
          ? localDatasource.loginData!.token
          : '';

      final response = await http.post(
        Uri.parse('${ApiClients.negotiationUrl}/$id/do'),
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $token',
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
        body: json.encode({
          "status": status,
        }),
      );

      // "Accepted/Declined"

      return json.decode(response.body) as Map<String, dynamic>;
    } catch (e) {
      rethrow;
    }
  }
}
