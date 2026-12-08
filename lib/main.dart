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
            future: getUser(5),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Container(width: 200, height: 200, color: Colors.red);
              } else if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasData) {
                final user = snapshot.data!;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Name: ${user.name}'),
                    Text('Email: ${user.email}'),
                    Text('Phone: ${user.phone}'),
                    Text('City: ${user.address.city}'),
                    Text('Company: ${user.company.name}'),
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
