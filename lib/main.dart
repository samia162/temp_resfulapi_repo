import 'package:material_ui/material_ui.dart';
import 'package:intro_to_restapi/service/user_service.dart';

void main(List<String> args) {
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
            future: getUsers(),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Container(width: 200, height: 200, color: Colors.red);
              } else if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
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
        ),
      ),
    );
  }
}
