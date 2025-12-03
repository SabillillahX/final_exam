import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:go_router/go_router.dart';

import '../app/modules/auth/controller/auth_controller.dart';
import '../app/modules/auth/view/login_view.dart';
import '../app/modules/auth/view/register_view.dart';
import '../app/modules/home/home.dart';
import '../common/components/page/onboarding.dart';
import '../common/components/page/splash_view.dart';
import 'service_locator.dart';

const loginRoute = '/login';
const registerRoute = '/register';
const splashRoute = '/splash';
const homeRoute = '/home';
const onboardingRoute = '/onboarding';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: loginRoute,
  redirect: (context, state) {
    final storage = sl.get<GetStorage>();

    const publicRoutes = {
      splashRoute,
      // onboardingRoute,
      // loginRoute,
      // otpRoute,
      // otpForgotPasswordRoute,
      // expiredTokenRoute,
      registerRoute,
    };
    if (publicRoutes.contains(state.matchedLocation)) {
      return null;
    }

    final authController = AuthController.instance;
  },
  routes: [
    GoRoute(path: loginRoute, builder: (context, state) => const LoginView()),
    GoRoute(
      path: registerRoute,
      builder: (context, state) => const RegisterView(),
    ),
    GoRoute(path: splashRoute, builder: (context, state) => const SplashView()),
    GoRoute(
      path: onboardingRoute,
      builder: (context, state) => const OnboardingView(),
    ),
    GoRoute(path: homeRoute, builder: (context, state) => const Home()),
  ],
);
