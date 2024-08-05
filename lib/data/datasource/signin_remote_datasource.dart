import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:secondhand_ecommerce/core/utils/api_clients.dart';
import 'package:secondhand_ecommerce/core/utils/remote_exception.dart';

abstract class SigninRemoteDatasource {
  Future<Map<String, dynamic>> requestLogin({
    required String email,
    required String password,
  });

  Future<Map<String, dynamic>> verifyUser({
    required String token,
  });
}

class SigninRemoteDatasourceImpl implements SigninRemoteDatasource {
  @override
  Future<Map<String, dynamic>> requestLogin({
    required String email,
    required String password,
  }) async {
    try {
      print(
        {
          "email": email,
          "password": password,
        },
      );
      final response = await http.post(
        Uri.parse(ApiClients.loginUrl),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
        },
        body: json.encode(
          {
            "email": email,
            "password": password,
          },
        ),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw const RemoteException(message: 'Client Exception');
      }
    } on SocketException {
      throw const RemoteException(message: 'Timeout');
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }

  @override
  Future<Map<String, dynamic>> verifyUser({
    required String token,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiClients.verifyUrl),
        body: json.encode({
          'token': token,
        }),
      );
      if (response.statusCode == 200) {
        return {'mesage': 'success'};
      } else {
        throw const RemoteException(message: 'Verify Failure');
      }
    } catch (e) {
      throw RemoteException(message: e.toString());
    }
  }
}
