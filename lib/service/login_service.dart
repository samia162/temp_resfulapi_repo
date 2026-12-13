import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';


String token= "";
Future<bool> login(String username,String password)async{
Dio dio = Dio();
try {
  Response response =await dio.post("https://dummyjson.com/auth/login",data: {
  "username":username,
  "password":password
});
token=response.data['accessToken'];
print(response.data);
token = response.data['accessToken'];

final preference = await SharedPreferences.getInstance();
await preference.setString('token', token);

return true;
} catch (e) {
  print(e);
  return false;
}

}