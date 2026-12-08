import 'package:material_ui/material_ui.dart';

import 'package:intro_to_restapi/service/todo_service.dart';
import 'package:intro_to_restapi/service/user_service.dart';

void main(List<String> args) {
  runApp(const MaterialApp(home: HomePage()));
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Tasks')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MaterialButton(
              color: Colors.blueGrey,
              height: 30,
              padding: EdgeInsets.all(20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TodoScreen()),
                );
              },
              child: Text("Task 1"),
            ),
            const SizedBox(height: 12),

            MaterialButton(
              color: Colors.blueGrey,
              height: 30,
              padding: EdgeInsets.all(20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => UserScreen()),
                );
              },
              child: Text("Task 2"),
            ),
            const SizedBox(height: 12),

            MaterialButton(
              color: Colors.blueGrey,
              height: 30,
              padding: EdgeInsets.all(20),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => UsersListScreen()),
                );
              },
              child: Text("Task 3"),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo')),
      body: FutureBuilder(
        future: getTodo(1),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Container(width: 200, height: 200, color: Colors.red);
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final todo = snapshot.data!;
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(todo.title),
                  Icon(
                    todo.completed ? Icons.check : Icons.close,
                    color: todo.completed ? Colors.green : Colors.red,
                  ),
                ],
              ),
            );
          } else {
            return Text("no data");
          }
        },
      ),
    );
  }
}

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User')),
      body: FutureBuilder(
        future: getUser(5),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Container(width: 200, height: 200, color: Colors.red);
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final user = snapshot.data!;
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Name: ${user.name}'),
                  Text('Email: ${user.email}'),
                  Text('Phone: ${user.phone}'),
                  Text('City: ${user.address.city}'),
                  Text('Company: ${user.company.name}'),
                ],
              ),
            );
          } else {
            return Text("no data");
          }
        },
      ),
    );
  }
}

class UsersListScreen extends StatelessWidget {
  const UsersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Users List')),
      body: FutureBuilder(
        future: getUsers(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Container(width: 200, height: 200, color: Colors.red);
          } else if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData) {
            final users = snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: EdgeInsetsDirectional.all(7),
                  child: ListTile(
                    title: Text(user.name),
                    subtitle: Text(user.email),
                  ),
                );
              },
            );
          } else {
            return Text("no data");
          }
        },
      ),
    );
  }
}
