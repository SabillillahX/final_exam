import 'package:dio/dio.dart';

import '../../contracts/auth_data_source_contract.dart';
import '../../../common/config/api.dart';

class AuthDataSourceImpl extends AuthDataSourceContract {
  final Dio dio;

  AuthDataSourceImpl({required this.dio});

  @override
  Future<Response> fetchUser() {
    return dio.get(Api.getUser);
  }

  @override
  Future<Response> loginWithEmail({
    required String email,
    required String password,
  }) {
    return dio.post(Api.login, data: {'email': email, 'password': password});
  }

  @override
  Future<Response> googleOAuth({
    required String idToken,
    required String deviceId,
  }) async {
    return await dio.post(
      Api.googleAuth,
      data: {'id_token': idToken, 'device_name': deviceId},
    );
  }

  @override
  Future<Response> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String confirmPassword
  }) async {
    return await dio.post(
      Api.register,
      data: {'name': name, 'email': email, 'password': password, 'password_confirmation': confirmPassword},
    );
  }
}
