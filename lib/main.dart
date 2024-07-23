import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/constants/const_methods.dart';
import 'core/constants/strings.dart';
import 'core/constants/themes.dart';
import 'core/global_bloc/app_cubit/app_cubit.dart';
import 'core/global_bloc/bloc_observer.dart';
import 'core/global_bloc/internet_cubit/internet_cubit.dart';
import 'core/localization/app_strings_extension.dart';
import 'core/router/app_router.dart';
import 'core/services/cache_helper.dart';
import 'core/services/dio_helper.dart';
import 'core/services/network_checker_helper.dart';
import 'core/services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await runZonedGuarded(
    () async {
      Bloc.observer = MyBlocObserver();
      await NotificationService.initialize();
      await CacheHelper.init();
      NetworkCheckerHelper.init();
      DioHelper.init();
      runApp(const MyApp());
    },
    (error, stackTrace) async {
      logError("Global Error: $error");
      logError("Global StackTrace: $stackTrace");
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AppCubit()..initAppCubit(),
          lazy: false,
        ),
        BlocProvider(
          create: ((context) => InternetCubit(Connectivity())),
        ),
      ],
      child: BlocBuilder<AppCubit, AppState>(builder: (context, state) {
        final cubit = AppCubit.get(context);
        return ScreenUtilInit(
          designSize: const Size(390, 844),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              locale: cubit.locale,
              supportedLocales: supportedLocales,
              localizationsDelegates: localizationDelegates,
              onGenerateRoute: AppRouter.onGenerateRoutes,
              themeMode: cubit.themeMode,
              initialRoute: AppRouterNames.rSplash,
              theme: AppThemes().arLightTheme(context),
              title: '',
            );
          },
        );
      }),
    );
  }
}
