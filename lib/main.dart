import 'package:intro_to_restapi/service/todo_service.dart';
import 'package:material_ui/material_ui.dart';

void main(List<String> args) async {
  await getPost();
  runApp(HomePage());
}

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: FutureBuilder(
            future: getTodo(1),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Container(width: 200, height: 200, color: Colors.red);
              } else if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasData) {
                final todo = snapshot.data!;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(todo.title),
                    Icon(
                      todo.completed ? Icons.check : Icons.close,
                      color: todo.completed ? Colors.green : Colors.red,
                    ),
                  ],
                );
              } else {
                return Text("no data");
              }
            },
          ),
        ),
      ),
    );
  }
}
