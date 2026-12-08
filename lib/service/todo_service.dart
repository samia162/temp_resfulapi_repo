import 'package:dio/dio.dart';
import 'package:intro_to_restapi/model/post_model.dart';
import 'package:intro_to_restapi/model/todo_model.dart';
import 'package:material_ui/material_ui.dart';

Future<PostModel> getPost() async {
  Dio dio = Dio();
  final response = await dio.get(
    "https://jsonplaceholder.typicode.com/posts/1",
  );
  print(response.runtimeType);
  print(response.data.runtimeType);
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

// TODO : get user and get Todos from these url

// TODO: https://jsonplaceholder.typicode.com/todos/1
// TODO: https://jsonplaceholder.typicode.com/users/1
// TODO: https://jsonplaceholder.typicode.com/users/
