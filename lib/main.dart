import 'package:auth_flow/service/login_service.dart';
import 'package:auth_flow/service/user_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preference = await SharedPreferences.getInstance();
  final savedToken = preference.getString('token');
  final hasToken = savedToken != null && savedToken.isNotEmpty;
  runApp(MyApp(hasToken: hasToken));
}

class MyApp extends StatelessWidget {
  final bool hasToken;
  const new({super.key, required this.hasToken});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: hasToken ? UserInfoPage() : LogInPage());
  }
}

class LogInPage extends StatelessWidget {
  new({super.key});

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(controller: username),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(controller: password),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (await login(username.text, password.text)) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => UserInfoPage()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("There is an Error")),
                    );
                  }
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class UserInfoPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: getUser(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(snapshot.data!.email),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      final preference = await SharedPreferences.getInstance();
                      await preference.remove('token');

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogInPage()),
                      );
                    },
                    child: Text("logout"),
                  ),
                ],
              );
            } else {
              return CircularProgressIndicator();
            }
          },
        ),
      ),
    );
  }
}
