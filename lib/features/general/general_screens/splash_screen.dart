import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/const_methods.dart';
import '../../../core/constants/strings.dart';
import '../../../core/services/cache_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool? isWelcome;
  @override
  void initState() {
    isWelcome =
        CacheHelper.getDataFromSharedPreference(key: CacheKeys.ckOnBoarding);
    logSuccess(
        CacheHelper.getDataFromSharedPreference(key: CacheKeys.ckApiToken)
            .toString());
    Future.delayed(const Duration(seconds: 2)).then((value) {
      // if (isWelcome == null) {
      //   context.goToClearStack(AppRouterNames.onBoardingScreen);
      // } else if (CacheHelper.getDataFromSharedPreference(
      //         key: CacheKeys.ckApiToken) !=
      //     null) {
      //   context.goToClearStack(AppRouterNames.rHome);
      // } else {
      //   context.goToClearStack(AppRouterNames.loginScreen);
      // }
      context.goToClearStack(AppRouterNames.rLoginScreen);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      color: AppColors.primaryColor,
      alignment: Alignment.center,
      child: Image.asset(AppImages.logo),
    ));
  }
}
