import 'package:fake_store_api/service/auth_service.dart';
import 'package:fake_store_api/service/token_storage.dart';
import 'package:fake_store_api/service/user_service.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<TokenStorage>(() => TokenStorage());

  locator.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://fakestoreapi.com',
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await locator<TokenStorage>().getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );

    return dio;
  });

  locator.registerLazySingleton<AuthService>(
    () => AuthService(
      dio: locator<Dio>(),
      tokenStorage: locator<TokenStorage>(),
    ),
  );

  locator.registerLazySingleton<UserService>(
    () => UserService(
      dio: locator<Dio>(),
    ),
  );
}