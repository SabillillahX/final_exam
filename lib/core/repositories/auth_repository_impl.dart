import 'package:dartz/dartz.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../common/config/api.dart';
import '../../common/utils/error_handler.dart';
import '../../common/utils/error_source.dart';
import '../../common/utils/helpers.dart';
import '../contracts/auth_data_source_contract.dart';
import '../contracts/auth_repository_contract.dart';
import '../data/models/user.dart';

class AuthRepositoryImpl extends AuthRepositoryContract {
  final AuthDataSourceContract authDataSource;
  final GetStorage storage;
  final googleSignIn = GoogleSignIn.instance;

  AuthRepositoryImpl({required this.authDataSource, required this.storage});

  bool _isGoogleSignInInitialized = false;

  // Make sure Google Sign-In is initialized before using it
  Future<void> _ensureGoogleSignInInitialized() async {
    if (!_isGoogleSignInInitialized) {
      await GoogleSignIn.instance.initialize(
        serverClientId: Api.googleClientId,
      );
      _isGoogleSignInInitialized = true;
    }
  }

  // Handle errors and return a user-friendly message
  String _handleError(dynamic error) {
    final errorHandler = ErrorHandler.handle(error);
    return errorHandler.message;
  }

  // Evaluate user status after email login
  String _extractLoginError(int? statusCode, dynamic responseData) {
    if (statusCode == 400 && responseData is Map<String, dynamic>) {
      final errors = responseData['errors'];
      if (errors is Map<String, dynamic>) {
        final emailError = errors['email'];

        if (emailError is List && emailError.isNotEmpty) {
          return emailError.first.toString();
        }

        if (emailError is String && emailError.isNotEmpty) {
          return emailError;
        }
      }
      return 'Terjadi kesalahan pada input email';
    }

    if (statusCode == 401 && responseData is Map<String, dynamic>) {
      return responseData['errors']?['messagge'] ??
          responseData['message'] ??
          'Email atau password tidak valid';
    }

    return ResponseMessage.defaultError;
  }

  @override
  Future<Either<String, User>> fetchUser() async {
    try {
      final response = await authDataSource.fetchUser();

      final Map<String, dynamic> userMap = response.data['data'];
      storage.write('user', userMap);

      return Right(User.fromJson(userMap));
    } catch (error) {
      if (error is DioException) {
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        final message = _extractLoginError(statusCode, responseData);
        if (message != ResponseMessage.defaultError) {
          return Left(message);
        }
      }
      return Left(_handleError(error));
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await authDataSource.loginWithEmail(
        email: email,
        password: password,
      );

      final Map<String, dynamic> userMap = response.data['user'];
      final String storedToken = response.data['token'];

      storage.write('token', storedToken);
      storage.write('email', userMap['email']);
      storage.write('user', userMap);
      storage.write('isLogin', true);

      final result = <String, dynamic>{
        'statusCode': evaluateUserStatusEmailLogin(userMap),
        'user': User.fromJson(userMap),
      };

      return Right(result);
    } catch (error) {
      if (error is DioException) {
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        final message = _extractLoginError(statusCode, responseData);
        if (message != ResponseMessage.defaultError) {
          return Left(message);
        }
      }

      return Left(_handleError(error));
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> googleOAuth() async {
    try {
      await _ensureGoogleSignInInitialized();

      GoogleSignInAccount googleUser;

      try {
        googleUser = await googleSignIn.authenticate(
          scopeHint: const ['email', 'profile'],
        );
      } on GoogleSignInException catch (e) {
        print(
          'GoogleSignInException: code=${e.code}, '
          'name=${e.code.name}, '
          'description=${e.description}, '
          'details=${e.details}',
        );

        final isUserCancel =
            e.code.name == 'canceled' &&
            (e.description == null ||
                e.description!.toLowerCase().contains('cancel'));

        if (isUserCancel) {
          return const Left('Login dengan Google dibatalkan oleh pengguna.');
        } else {
          return Left('Gagal login Google: ${e.description ?? e.code.name}');
        }
      }

      // 3. Ambil idToken dari Google
      final googleAuth = googleUser.authentication;
      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        return const Left('Gagal mendapatkan token dari Google.');
      }

      // 4. (Opsional) deviceId, dipakai saja untuk info ke backend
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;

      // 5. Kirim ke Laravel -> GoogleAuthController@loginWithGoogleToken
      final response = await authDataSource.googleOAuth(
        idToken: idToken,
        deviceId: androidInfo.id,
      );

      // Laravel balikin: ['user' => $user, 'token' => $token]
      final Map<String, dynamic> userMap = Map<String, dynamic>.from(
        response.data['user'],
      );
      final String storedToken = response.data['token'];

      // 6. Simpan session ke GetStorage (pattern sama kayak login email)
      await storage.write('email', userMap['email']);
      await storage.write('token', storedToken);
      await storage.write('user', userMap);
      await storage.write('isLogin', true);
      await storage.write('isGoogleLogin', true);
      await storage.write('isVerified', true);

      // 7. Bungkus hasil buat AuthController
      final result = <String, dynamic>{
        'statusCode': evaluateUserStatusGoogleLogin(userMap),
        'user': User.fromJson(userMap),
      };

      return Right(result);
    } catch (error) {
      if (error is DioException) {
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        // pakai helper error yang sama seperti loginWithEmail
        final message = _extractLoginError(statusCode, responseData);
        if (message != ResponseMessage.defaultError) {
          return Left(message);
        }
      }
      return Left(error.toString());
    }
  }

  @override
  Future<Either<String, String>> signOutGoogle() async {
    try {
      await _ensureGoogleSignInInitialized();

      final googleSignIn = GoogleSignIn.instance;

      await googleSignIn.signOut();
      await storage.erase();

      return Right('Logout success');
    } catch (error) {
      return Left(_handleError(error));
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await authDataSource.registerWithEmail(
        name: name,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
      );

      final Map<String, dynamic> userMap = response.data['user'];
      final String storedToken = response.data['token'];

      storage.write('token', storedToken);
      storage.write('email', userMap['email']);
      storage.write('user', userMap);
      storage.write('isLogin', true);

      final result = <String, dynamic>{
        'email': userMap['email'],
        'user': userMap,
        'token': storedToken,
      };

      return Right(result);
    } catch (error) {
      if (error is DioException) {
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;

        if (statusCode == 400 && responseData is Map<String, dynamic>) {
          final message = parseErrorRegister(responseData['errors'] ?? {});
          return Left(message);
        }
      }
      return Left(_handleError(error));
    }
  }
}
