import 'package:fake_store_api/model/user_model.dart';
import 'package:dio/dio.dart';


class UserService {
  final Dio _dio;

  UserService({required Dio dio}) : _dio = dio;

  Future<UserModel> getUser(int userId) async {
    try {
      final response = await _dio.get('https://fakestoreapi.com/users/$userId');
      return UserModel.fromMap(response.data);
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
