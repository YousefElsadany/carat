import 'package:flutter/material.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/general/general_screens/splash_screen.dart';
import '../constants/strings.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRouterNames.rSplash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );
      case AppRouterNames.rLoginScreen:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      default:
        return null;
    }
  }
}
