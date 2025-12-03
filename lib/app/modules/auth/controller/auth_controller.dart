import 'package:flutter/widgets.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/state_manager.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../common/components/custom_dialog.dart';
import '../../../../core/contracts/auth_repository_contract.dart';
import '../../../../core/data/models/user.dart';

class AuthController extends GetxController {
  static AuthController get instance => Get.find();

  AuthController({required this.authRepository, required this.storage});

  final AuthRepositoryContract authRepository;
  final GetStorage storage;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  late User currentUser;
  var authStatusCode = 0;
  var forgotPasswordStatusCode = 0;
  var isLoading = false;
  var isError = false;
  var isTokenValid = true;

  Future<int> checkAuth() async {
    final isLogin = storage.read('isLogin') ?? false;
    final isVerified = storage.read('isVerified') ?? false;

    if (!isLogin && !isVerified) return 404;
    if (isLogin && !isVerified) return 403;
    await fetchUser();
    if (!isTokenValid) return 401;
    return 200;
  }

  Future<void> fetchUser() async {
    final Map<String, dynamic>? userMap = storage.read('user');
    if (userMap != null) {
      currentUser = User.fromJson(userMap);
    }
    isLoading = true;
    isTokenValid = true;
    final result = await authRepository.fetchUser();

    result.fold((fail) {
      if (fail == '401') return isTokenValid = false;
      errorSnackBar(fail);
    }, (user) => currentUser = user);
    isLoading = false;
  }

  Future<void> readUserFromStorage() async {
    final Map<String, dynamic>? userMap = storage.read('user');
    if (userMap == null) return;

    currentUser = User.fromJson(userMap);
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    final result = await authRepository.loginWithEmail(
      email: email,
      password: password,
    );

    result.fold((fail) => errorSnackBar(fail), (success) {
      currentUser = success['user'];
      authStatusCode = success['statusCode'];
    });
  }

  Future<bool> registerWithEmail({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    authStatusCode = 0;
    final result = await authRepository.registerWithEmail(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );

    return result.fold(
      (fail) {
        errorSnackBar(fail);
        return false;
      },
      (success) {
        authStatusCode = 201;
        return true;
      },
    );
  }

  Future<void> googleOAuth() async {
    final result = await authRepository.googleOAuth();

    result.fold((fail) => errorSnackBar(fail), (success) {
      currentUser = success['user'];
      authStatusCode = success['statusCode'];
      print('GOOGLE OAUTH USER: ${currentUser.email}');
    });
  }

  Future<void> signOutGoogle() async {
    authStatusCode = 0;
    final result = await authRepository.signOutGoogle();

    result.fold((l) => errorSnackBar(l), (r) => authStatusCode = 210);
  }
}
