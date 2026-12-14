import 'package:fake_store_api/service/token_storage.dart';
import 'package:dio/dio.dart';

import 'dart:convert';

class AuthService {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthService({
    required Dio dio,
    required TokenStorage tokenStorage,
  })  : _dio = dio,
        _tokenStorage = tokenStorage;

  Future<int?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        'https://fakestoreapi.com/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );

      final accessToken = response.data['token'] as String?;
      if (accessToken == null || accessToken.isEmpty) {
        return null;
      }

      await _tokenStorage.saveToken(accessToken);
      return extractUserIdFromToken(accessToken);
    } catch (e) {
      print(e);
      rethrow;
    }
  }
  
  int? extractUserIdFromToken(String token) {
    final parts = token.split('.');
    if (parts.length != 3) {
      return null;
    }

    final normalized = base64Url.normalize(parts[1]);
    final decoded = utf8.decode(base64Url.decode(normalized));
    final payload = jsonDecode(decoded);

    if (payload is! Map<String, dynamic>) {
      return null;
    }
    final rawId = payload['sub'] ?? payload['id'] ?? payload['userId'];
    if (rawId is int) {
      return rawId;
    }
    if (rawId != null) {
      return int.tryParse(rawId.toString());
    }
    return null;
  }
  
  
  
  

  Future<void> logout() async {
    await _tokenStorage.deleteToken();
  }
}