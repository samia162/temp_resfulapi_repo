import 'package:dio/dio.dart';
import 'package:auth_flow/service/token_storage.dart';
String token= "";
final TokenStorage tokenStorage = TokenStorage();
Future<bool> login(String username,String password)async{
Dio dio = Dio();
try {
  Response response =await dio.post("https://dummyjson.com/auth/login",data: {
  "username":username,
  "password":password
});
token=response.data['accessToken'];
print(response.data);

await tokenStorage.saveToken(token);


return true;
} catch (e) {
  print(e);
  return false;
}

}