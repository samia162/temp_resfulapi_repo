import 'package:material_ui/material_ui.dart';
import 'package:fake_store_api/locator.dart';
import 'package:fake_store_api/service/auth_service.dart';
import 'package:fake_store_api/model/user_model.dart';
import "package:fake_store_api/service/user_service.dart";
import "package:fake_store_api/service/token_storage.dart";
import 'package:dio/dio.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();

  final savedToken = await locator<TokenStorage>().getToken();

  final hasToken = savedToken != null && savedToken.isNotEmpty;
  final savedUserId = hasToken
      ? locator<AuthService>().extractUserIdFromToken(savedToken)
      : null;
  runApp(MyApp(hasToken: hasToken, initialUserId: savedUserId));
}

class MyApp extends StatelessWidget {
  final bool hasToken;
  final int? initialUserId;
  new({super.key, required this.hasToken, this.initialUserId,});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: hasToken ? UserInfoPage(userId: initialUserId) : LogInPage());
  }
}

class LogInPage extends StatelessWidget {
  new({super.key});

  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();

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
                try {
                    final userId = await locator<AuthService>().login(
                      username.text.trim(),
                      password.text,
                    );

                    if (!context.mounted) return;

                    if (userId != null) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserInfoPage(userId: userId),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Couldn\'t read user ID from token'),
                        ),
                      );
                    }
                  } catch (e) {
                    if (!context.mounted) return;
                    final message = e is DioException
                        ? 'Invalid username or password (${e.response?.statusCode ?? 'Network error'})'
                        : 'Login failed: $e';

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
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
  final int? userId;
  const new({super.key,this.userId});
  Future<UserModel> _loadUser() async {
    int? targetId = userId;
    if (targetId == null) {
      final token = await locator<TokenStorage>().getToken();
      if (token != null && token.isNotEmpty) {
        targetId = locator<AuthService>().extractUserIdFromToken(token);
      }
    }
    if (targetId == null) {
      throw Exception('User ID not found');
    }
    return locator<UserService>().getUser(targetId);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<UserModel>(
          future: _loadUser(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            }
            if (snapshot.hasError) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Error: ${snapshot.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () async {
                      await locator<AuthService>().logout();
                      if (!context.mounted) return;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogInPage()),
                      );
                    },
                    child: const Text('Back to Login'),
                  ),
                ],
              );
            }
            if (snapshot.hasData) {
              final user = snapshot.data!;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Name: ${user.name}'),
                  Text('Email: ${user.email}'),
                  Text('Phone: ${user.phone}'),
                  Text('City: ${user.city}'),
                  
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () async {
                      await locator<AuthService>().logout();
                      if (!context.mounted) return;
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LogInPage()),
                      );
                    },
                    child: Text("logout"),
                  ),
                ],
              );
            } 
            return const CircularProgressIndicator();
          },
        ),
      ),
    );
  }
}
