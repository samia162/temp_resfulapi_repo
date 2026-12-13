import 'package:auth_flow/model/user_model.dart';
import 'package:auth_flow/service/login_service.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<UserModel> getUser() async {
  Dio dio = Dio();
  final preference = await SharedPreferences.getInstance();
  final savedToken = preference.getString('token');
  try {
    Response response = await dio.get("https://dummyjson.com/auth/me",
    
    options: Options(
      headers: {
        "Authorization": "Bearer $savedToken"
      }
    )
    );
    UserModel user = UserModel.fromMap(response.data);
    return user;
  } catch (e) {
    print(e);
    rethrow;
  }
}
