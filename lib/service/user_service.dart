import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/user_model.dart';
import 'package:material_ui/material_ui.dart';

Future<UserModel> getUser(int id) async {
  Dio dio2 = Dio();
  final response = await dio2.get(
    'https://jsonplaceholder.typicode.com/users/$id',
  );
  return UserModel.fromMap(response.data);
}
