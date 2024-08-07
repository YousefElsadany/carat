import 'package:cerat/features/auth/screens/enter_phone_num_screen.dart';
import 'package:cerat/features/auth/screens/reset_change_password/change_password.dart';
import 'package:cerat/features/auth/screens/verify_otp_screen.dart';
import 'package:cerat/features/layout/screens/main_screen.dart';
import 'package:flutter/material.dart';

import '../../features/add_deceaseds/screens/add_funerals_screen.dart';
import '../../features/add_deceaseds/screens/added_success_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/profile_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_change_password/reset_password.dart';
import '../../features/funerals/screens/done_screen.dart';
import '../../features/general/general_screens/notifications_screen.dart';
import '../../features/general/general_screens/splash_screen.dart';
import '../../features/funerals/screens/deceased_details_screen.dart';
import '../../features/funerals/screens/funeral_details_screen.dart';
import '../../features/general/general_screens/success_screen.dart';
import '../../features/layout/screens/complanes_screen.dart';
import '../../features/layout/screens/contact_screen.dart';
import '../../features/layout/screens/help_screen.dart';
import '../../features/layout/screens/mosque_details_screen.dart';
import '../../features/layout/screens/saved_mosques_screen.dart';
import '../../features/layout/screens/settings_screen.dart';
import '../../features/layout/screens/share_app_screen.dart';
import '../../features/layout/screens/who_us_screen.dart';
import '../../features/requestes/screens/added_requestes_screen.dart';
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
      case AppRouterNames.changePasswordScreen:
        return MaterialPageRoute(
          builder: (_) => const ChangePasswordScreen(),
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
        final arg = settings.arguments as dynamic;
        return MaterialPageRoute(
          builder: (_) => MainScreen(cucurrentIndex: arg ?? 0),
        );
      case AppRouterNames.funeralDetailsScreen:
        return MaterialPageRoute(
          builder: (_) => const FuneralDetailsScreen(),
        );
      case AppRouterNames.deceasedDetailsScreen:
        final arg = settings.arguments as DeceasedDetailsScreen;
        return MaterialPageRoute(
          builder: (_) =>
              DeceasedDetailsScreen(isOwner: arg.isOwner, status: arg.status),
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
      case AppRouterNames.profileScreen:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        );
      case AppRouterNames.savedMosquesScreen:
        return MaterialPageRoute(
          builder: (_) => const SavedMosquesScreen(),
        );
      case AppRouterNames.shareAppScreen:
        return MaterialPageRoute(
          builder: (_) => const ShareAppScreen(),
        );
      case AppRouterNames.whoUsScreen:
        return MaterialPageRoute(
          builder: (_) => const WhoUsScreen(),
        );
      case AppRouterNames.settingsScreen:
        return MaterialPageRoute(
          builder: (_) => const SettingsScreen(),
        );
      case AppRouterNames.successScreen:
        final arg = settings.arguments as SuccessScreen;
        return MaterialPageRoute(
          builder: (_) =>
              SuccessScreen(onFinishDelay: arg.onFinishDelay, text: arg.text),
        );
      case AppRouterNames.helpScreen:
        return MaterialPageRoute(
          builder: (_) => const HelpScreen(),
        );
      case AppRouterNames.contactScreen:
        return MaterialPageRoute(
          builder: (_) => const ContactScreen(),
        );
      case AppRouterNames.complanesScreen:
        return MaterialPageRoute(
          builder: (_) => const ComplanesScreen(),
        );
      case AppRouterNames.notificationsScreen:
        return MaterialPageRoute(
          builder: (_) => const NotificationsScreen(),
        );
      case AppRouterNames.addFuneralsScreen:
        return MaterialPageRoute(
          builder: (_) => const AddFuneralsScreen(),
        );
      case AppRouterNames.addedSuccessScreen:
        return MaterialPageRoute(
          builder: (_) => const AddedSuccessScreen(),
        );
      case AppRouterNames.addedRequestesScreen:
        return MaterialPageRoute(
          builder: (_) => const AddedRequestesScreen(),
        );
      default:
        return null;
    }
  }
}
