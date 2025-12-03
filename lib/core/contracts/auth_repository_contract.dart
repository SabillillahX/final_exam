import 'package:dartz/dartz.dart';

import '../data/models/user.dart';

abstract class AuthRepositoryContract {
  Future<Either<String, User>> fetchUser();
  Future<Either<String, Map<String, dynamic>>> loginWithEmail({
    required String email,
    required String password,
  });
  Future<Either<String, Map<String, dynamic>>> googleOAuth();
  Future<Either<String, String>> signOutGoogle();
  Future<Either<String, Map<String, dynamic>>> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String confirmPassword
  });
}
