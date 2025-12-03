import 'package:dio/dio.dart';

abstract class AuthDataSourceContract {
  Future<Response> fetchUser();
  Future<Response> loginWithEmail({
    required String email,
    required String password,
  });
  Future<Response> googleOAuth({
    required String idToken,
    required String deviceId,
  });
  Future<Response> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String confirmPassword
  });
}
