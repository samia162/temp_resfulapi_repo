import 'package:auth_flow/model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:auth_flow/service/token_storage.dart';

final TokenStorage tokenStorage = TokenStorage();


class UserService {
  final Dio _dio;

  UserService({required Dio dio}) : _dio = dio;

  Future<UserModel> getUser() async {
    try {
      final response = await _dio.get('/auth/me');
      return UserModel.fromMap(response.data);
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
