import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../widgets/router.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Onboarding'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go(loginRoute);
          },
        ),
      ),
    );
  }
}
