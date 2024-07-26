import 'package:cerat/core/constants/numbers_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/colors.dart';

// if you wanna button with a gradient color, use isGradient parameter .
class DefaultButton extends StatelessWidget {
  const DefaultButton({
    super.key,
    required this.onTap,
    this.buttonColor = AppColors.primaryColor,
    required this.text,
    this.child,
    this.textStyle,
    this.textColor,
    this.height = 50,
    this.width,
    this.radius,
    this.boxShadow,
    this.border,
    this.margin,
    this.padding,
    this.alignment,
    this.isGradient = true,
  });

  final Function() onTap;
  final Color buttonColor;
  final String text;
  final bool isGradient;
  final Widget? child;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? height;
  final double? width;
  final double? radius;
  final BoxBorder? border;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final List<BoxShadow>? boxShadow;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: isGradient == false ? buttonColor : null,
        borderRadius: BorderRadius.circular(radius ?? 8),
        border: border,
        gradient: isGradient == false
            ? null
            : const LinearGradient(
                colors: AppColors.linearColor,
                begin: FractionalOffset(0.0, 0.5),
                end: FractionalOffset(1.0, 0.5),
                stops: [0.0, 1.0],
                tileMode: TileMode.clamp),
      ),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          child: LayoutBuilder(builder: (context, constraints) {
            return Container(
              padding: padding,
              height: height ?? 6.pxToDp.h,
              width: width ?? double.infinity,
              alignment: alignment ?? Alignment.center,
              child: child ??
                  Text(text,
                      style: textStyle ??
                          Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: textColor ?? AppColors.white)),
            );
          }),
        ),
      ),
    );
  }
}

Widget secondButton(
        {required Function() onTap,
        required text,
        double? width,
        double? height,
        Widget? child,
        color = AppColors.secondColor}) =>
    DefaultButton(
        onTap: onTap,
        text: text,
        height: height ?? 50,
        isGradient: false,
        width: width ?? double.infinity,
        border: Border.all(color: color),
        buttonColor: AppColors.transparent,
        textColor: color,
        child: child);

Widget circleIconButton(
        {required pressed, required icon, borderColor = AppColors.lightGray}) =>
    GestureDetector(
      onTap: pressed,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(5),
        width: 45,
        height: 45,
        decoration: BoxDecoration(
            shape: BoxShape.circle, border: Border.all(color: borderColor)),
        child: Image.asset(icon),
      ),
    );
