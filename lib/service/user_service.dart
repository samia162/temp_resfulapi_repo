import 'package:auth_flow/model/user_model.dart';
import 'package:dio/dio.dart';
import 'package:auth_flow/service/token_storage.dart';

final TokenStorage tokenStorage = TokenStorage();
Future<UserModel> getUser() async {
  Dio dio = Dio();
  final savedToken = await tokenStorage.getToken();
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
