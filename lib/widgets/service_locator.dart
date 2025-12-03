import 'package:dio/dio.dart';
import 'package:final_exam/core/contracts/auth_data_source_contract.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:get_storage/get_storage.dart';

import '../app/modules/auth/controller/auth_controller.dart';
import '../core/contracts/auth_repository_contract.dart';
import '../common/config/api.dart';
import '../core/data/data_sources/auth_data_source_impl.dart';
import '../core/repositories/auth_repository_impl.dart';

final sl = GetIt.instance;

void dependencyInjection() {
  sl.registerLazySingleton<GetStorage>(() => GetStorage());
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        headers: const {'Accept': 'application/json'},
        baseUrl: Api.domain,
        connectTimeout: const Duration(seconds: 10),
      ),
    );

    final backendHost = Uri.parse(Api.domain).host;

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final isBackendHost = options.uri.host == backendHost;

          final merged = <String, dynamic>{};
          if (options.headers.isNotEmpty) merged.addAll(options.headers);

          // if (isBackendHost && options.path == Api.uploadPhoto) {
          //   merged['Accept'] = 'multipart/form-data';
          // }

          if (isBackendHost) {
            final token = sl.get<GetStorage>().read<String>('token');
            if (token != null && token.toString().isNotEmpty) {
              merged['Authorization'] = 'Bearer $token';
            }
          }

          options.headers = merged;
          return handler.next(options);
        },

        onResponse: (response, handler) {
          // final authController = AuthController.instance;

          if (kDebugMode) {
            // print('Is Token Valid (Auth) : ${authController.isTokenValid}');
          }

          switch (response.requestOptions.path) {
            case Api.login:
              break;
          }

          return handler.next(response);
        },

        onError: (error, handler) async {
          // final authController = AuthController.instance;

          if (kDebugMode) {
            // debugPrint(
            //   'Is Token Valid (Auth) : ${authController.isTokenValid}',
            // );
          }

          if (error.response?.statusCode == 401) {
            // authController.isTokenValid = false;
            // authController.update([discoveryRoute, 'deep-link-view']);
          }

          return handler.next(error);
        },
      ),
    );

    return dio;
  });

  sl
    ..registerLazySingleton<AuthDataSourceContract>(
        () => AuthDataSourceImpl(dio: sl.get()))
    ..registerLazySingleton<AuthRepositoryContract>(
        () => AuthRepositoryImpl(authDataSource: sl.get(), storage: sl.get()))
    ..registerLazySingleton<AuthController>(
        () => AuthController(authRepository: sl.get(), storage: sl.get()));
}
