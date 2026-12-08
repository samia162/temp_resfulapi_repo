import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/user_model.dart';

Future<UserModel> getUser(int id) async {
  Dio dio2 = Dio();
  final response = await dio2.get(
    'https://jsonplaceholder.typicode.com/users/$id',
  );
  return UserModel.fromMap(response.data);
}

Future<List<UserModel>> getUsers() async {
  final Dio dio3 = Dio();
  final response3 = await dio3.get(
    'https://jsonplaceholder.typicode.com/users/',
  );
  final List<dynamic> data = response3.data as List<dynamic>;
  return data
      .map((item) => UserModel.fromMap(item as Map<String, dynamic>))
      .toList();
}
