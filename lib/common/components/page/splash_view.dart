import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../../../app/modules/auth/controller/auth_controller.dart';
import '../../../widgets/router.dart';
import '../../theme/colors.dart';
import '../asset/asset.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = AuthController.instance;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      child: GetBuilder<AuthController>(
        init: authController,
        initState: (state) async {
          await Future.delayed(const Duration(seconds: 2));

          // onBoarding check
          final box = GetStorage();
          final hasSeenOnboarding = box.read('hasSeenOnboarding') ?? false;

          if (!hasSeenOnboarding) {
            box.write('hasSeenOnboarding', true);
            return context.go(onboardingRoute);
          }

          final statusCode = await authController.checkAuth();

          switch (statusCode) {
            case 200:
            case 201:
              return context.go(homeRoute);
            case 204:
            case 205:
              return context.go(loginRoute);
            case 401:
              // return context.go(expiredTokenRoute);
            case 403:
              context.go(loginRoute);
              // context.push(otpRoute, extra: true);
              break;
            default:
              if (hasSeenOnboarding) {
                return context.go(loginRoute);
              } else {
                return context.go(onboardingRoute);
              }
          }
        },
        builder: (_) => Scaffold(
          backgroundColor: primaryColor,
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  primaryColor,
                  primaryLigthColor,
                ],
              ),
            ),
            child: Center(
              child: Image.asset(
                Asset.imageLogo,
                filterQuality: FilterQuality.high,
                width: 120,
                height: 120,
              ),
            ),
          ),
        ),
      ),
    );
  }
}