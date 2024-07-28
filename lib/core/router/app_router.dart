import 'package:cerat/features/auth/screens/enter_phone_num_screen.dart';
import 'package:cerat/features/auth/screens/verify_otp_screen.dart';
import 'package:cerat/features/layout/screens/main_screen.dart';
import 'package:flutter/material.dart';

import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_change_password/reset_password.dart';
import '../../features/funerals/screens/done_screen.dart';
import '../../features/general/general_screens/splash_screen.dart';
import '../../features/funerals/screens/deceased_details_screen.dart';
import '../../features/funerals/screens/funeral_details_screen.dart';
import '../../features/layout/screens/mosque_details_screen.dart';
import '../../features/rules/screens/funeral_rulings_screen.dart';
import '../../features/rules/screens/pray_desc_screen.dart';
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
      case AppRouterNames.registerScreen:
        return MaterialPageRoute(
          builder: (_) => const SignUpScreen(),
        );
      case AppRouterNames.resetPasswordScreen:
        final isForgetPass = settings.arguments as dynamic ?? false;
        return MaterialPageRoute(
          builder: (_) => ResetPasswordScreen(isForgetPass: isForgetPass),
        );
      case AppRouterNames.enterPhoneNumScreen:
        return MaterialPageRoute(
          builder: (_) => const EnterPhoneNumScreen(),
        );
      case AppRouterNames.verifyOTPScreen:
        return MaterialPageRoute(
          builder: (_) => const VerifyOTPScreen(),
        );
      case AppRouterNames.mainScreen:
        return MaterialPageRoute(
          builder: (_) => const MainScreen(),
        );
      case AppRouterNames.funeralDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const FuneralDetailsScreen(),
        );
      case AppRouterNames.deceasedDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const DeceasedDetailsScreen(),
        );
      case AppRouterNames.mosqueDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const MosqueDetailsScreen(),
        );
      case AppRouterNames.doneScreen:
        return MaterialPageRoute(
          builder: (_) => const DoneScreen(),
        );
      case AppRouterNames.prayDescScreen:
        return MaterialPageRoute(
          builder: (_) => const PrayDescScreen(),
        );
      case AppRouterNames.funeralRulingsScreen:
        return MaterialPageRoute(
          builder: (_) => const FuneralRulingsScreen(),
        );

      default:
        return null;
    }
  }
}
