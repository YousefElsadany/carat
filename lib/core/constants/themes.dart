import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'colors.dart';

const String _themeFont = 'cairo';

class AppFontWeight {
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

class AppFontSize {
  static const double s10 = 10.0;
  static const double s12 = 12.0;
  static const double s14 = 14.0;
  static const double s16 = 16.0;
  static const double s17 = 17.0;
  static const double s18 = 18.0;
  static const double s20 = 20.0;
  static const double s22 = 22.0;

  static const double s24 = 24.0;
  static const double s27 = 27.0;
  static const double s25 = 25.0;
  static const double s30 = 30.0;
  static const double s35 = 35.0;
  static const double s40 = 40.0;
}

class AppTextStyle {
  static TextStyle textStyleLight({required fontSize}) => TextStyle(
      fontSize: fontSize,
      fontFamily: _themeFont,
      color: AppColors.darkGrey,
      fontWeight: AppFontWeight.light,
      height: 1.7.sp);
  static TextStyle textStyleRegular({required fontSize}) => TextStyle(
      fontSize: fontSize,
      fontFamily: _themeFont,
      color: AppColors.darkGrey,
      fontWeight: AppFontWeight.regular,
      height: 1.7.sp);
  static TextStyle textStyleMedium({required fontSize}) => TextStyle(
      fontSize: fontSize,
      fontFamily: _themeFont,
      color: AppColors.darkGrey,
      fontWeight: AppFontWeight.medium,
      height: 2.1.sp);
  static TextStyle textStyleSemiBold({required fontSize}) => TextStyle(
      fontSize: fontSize,
      fontFamily: _themeFont,
      color: AppColors.darkGrey,
      fontWeight: AppFontWeight.semiBold,
      height: 2.1.sp);
  static TextStyle textStyleBold({required fontSize}) => TextStyle(
      fontSize: fontSize,
      color: AppColors.darkGrey,
      fontFamily: _themeFont,
      fontWeight: AppFontWeight.bold,
      height: 2.1.sp);
}

class AppThemes {
  ThemeData arLightTheme(context) => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(primary: AppColors.primaryColor),
        chipTheme: const ChipThemeData(checkmarkColor: AppColors.primaryColor),
        scaffoldBackgroundColor: AppColors.white,
        primarySwatch: AppColors.primarySwatch,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: _themeFont,
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ButtonStyle(
          backgroundColor:
              WidgetStateProperty.all<Color>(AppColors.primaryColor),
          textStyle: WidgetStateProperty.all<TextStyle>(
            Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(color: AppColors.white),
          ),
        )),
        textButtonTheme: TextButtonThemeData(
          style: ButtonStyle(
            textStyle: WidgetStateProperty.all<TextStyle>(
              Theme.of(context)
                  .textTheme
                  .displaySmall!
                  .copyWith(color: AppColors.primaryColor),
            ),
          ),
        ),
        textTheme: TextTheme(
          displayLarge: AppTextStyle.textStyleBold(fontSize: 18.0),
          displayMedium: AppTextStyle.textStyleBold(fontSize: 16.0),
          displaySmall: AppTextStyle.textStyleBold(fontSize: 14.0),
          headlineLarge: AppTextStyle.textStyleSemiBold(fontSize: 16.0),
          headlineMedium: AppTextStyle.textStyleSemiBold(fontSize: 14.0),
          headlineSmall: AppTextStyle.textStyleSemiBold(fontSize: 12.0),
          titleLarge: AppTextStyle.textStyleMedium(fontSize: 16.0),
          titleMedium: AppTextStyle.textStyleMedium(fontSize: 14.0),
          titleSmall: AppTextStyle.textStyleMedium(fontSize: 12.0),
          bodyLarge: AppTextStyle.textStyleRegular(fontSize: 14.0),
          bodyMedium: AppTextStyle.textStyleRegular(fontSize: 12.0),
          bodySmall: AppTextStyle.textStyleRegular(fontSize: 10.0),
          labelLarge: AppTextStyle.textStyleLight(fontSize: 16.0),
          labelMedium: AppTextStyle.textStyleLight(fontSize: 14.0),
          labelSmall: AppTextStyle.textStyleLight(fontSize: 12.0),
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: AppColors.primaryColor,
        ),
        appBarTheme: AppBarTheme(
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: AppColors.black.withOpacity(0.4),
            statusBarIconBrightness: Brightness.light,
          ),
          // elevation: 0.0,
          toolbarHeight: 80,
          // backgroundColor: AppColors.transparent,
        ),
      );
}
