import 'package:auth_flow/service/token_storage.dart';
import 'package:dio/dio.dart';

class AuthService {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthService({
    required Dio dio,
    required TokenStorage tokenStorage,
  })  : _dio = dio,
        _tokenStorage = tokenStorage;

  Future<bool> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );

      final accessToken = response.data['accessToken'] as String?;
      if (accessToken == null || accessToken.isEmpty) {
        return false;
      }

      await _tokenStorage.saveToken(accessToken);
      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> logout() async {
    await _tokenStorage.deleteToken();
  }
}