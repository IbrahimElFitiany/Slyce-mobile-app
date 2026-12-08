import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:slyce/shared/storage/token_storage.dart';

final apiClientProvider = Provider<Dio>((ref) {

  final tokenStorage = ref.watch(tokenStorageProvider);
  
  final dio = Dio(BaseOptions(
    baseUrl:  dotenv.env['API_BASE_URL']!,
    connectTimeout: const Duration(seconds: 10),
  ));

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {

        final isAuthRoute = options.path == '/auth/login' || options.path == '/auth/refresh';

        if (!isAuthRoute) {
          final accessToken = await tokenStorage.readAccess();
          if (accessToken != null && accessToken.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $accessToken';
          }
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        final path = error.requestOptions.path;
        final isAuthRoute = path == '/auth/login' || path == '/auth/refresh';

        if (error.response?.statusCode == 401 && !isAuthRoute) {
          // refresh logic will go here
        }

        handler.next(error);
      }
    ),
  );

  return dio;
});