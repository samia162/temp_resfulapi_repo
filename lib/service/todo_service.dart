import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/post_model.dart';
import 'package:intro_to_restapi/model/todo_model.dart';

Future<PostModel> getPost() async {
  Dio dio = Dio();
  final response = await dio.get(
    "https://jsonplaceholder.typicode.com/posts/1",
  );

  PostModel todo = PostModel.fromMap(response.data);
  return todo;
}

Future<TodoModel> getTodo(int id) async {
  Dio dio1 = Dio();
  final response1 = await dio1.get(
    "https://jsonplaceholder.typicode.com/todos/$id",
  );

  return TodoModel.fromMap(response1.data);
}


