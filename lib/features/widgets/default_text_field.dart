import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/colors.dart';

class DefaultTextField extends StatelessWidget {
  const DefaultTextField({
    super.key,
    required this.controller,
    this.borderRadius,
    this.suffix,
    this.prefix,
    this.hintText,
    this.onTap,
    this.onChanged,
    this.readOnly,
    this.enabled,
    this.keyboardType,
    this.textInputAction,
    this.textAlign,
    this.textColor,
    this.fontSize,
    this.fontWeight,
    this.unfocusOnTapOutside = false,
    this.obscureText,
    this.maxLines,
    this.maxLength,
    this.width,
    this.height,
    this.hintTextColor,
    this.hintFontSize,
    this.hintFontWeight,
    this.boxShadow,
    this.border,
    this.hintTextHeight,
    this.textHeight,
    this.padding,
    this.inputFormatters,
    this.backgroundColor,
    this.contentPadding,
    this.borderColor,
    this.validator,
  });

  final double? borderRadius;
  final Widget? suffix;
  final Widget? prefix;
  final String? hintText;
  final TextEditingController controller;
  final Function()? onTap;
  final Function(String val)? onChanged;
  final String? Function(String?)? validator;
  final bool? readOnly;
  final bool? enabled;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final TextAlign? textAlign;
  final Color? textColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? hintTextColor;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? hintFontSize;
  final FontWeight? hintFontWeight;
  final bool unfocusOnTapOutside;
  final bool? obscureText;
  final int? maxLines;
  final int? maxLength;
  final double? height;
  final double? width;
  final List<BoxShadow>? boxShadow;
  final BoxBorder? border;
  final double? hintTextHeight;
  final double? textHeight;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onTap: onTap,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters ?? [],
      textAlign: textAlign ?? TextAlign.start,
      textInputAction: textInputAction,
      textAlignVertical: TextAlignVertical.center,
      style: Theme.of(context).textTheme.headlineLarge,
      readOnly: readOnly ?? false,
      enabled: enabled,
      validator: validator,
      obscureText: obscureText ?? false,
      maxLines: maxLines ?? 1,
      maxLength: maxLength,
      onTapOutside: (e) {
        if (unfocusOnTapOutside) {
          FocusManager.instance.primaryFocus?.unfocus();
        }
      },
      onChanged: onChanged,
      decoration: InputDecoration(
        fillColor: AppColors.lightGray,
        filled: true,
        contentPadding: contentPadding ??
            EdgeInsetsDirectional.only(
              start: 11.w,
              top: 6.h,
            ),
        hintText: hintText,
        hintStyle: Theme.of(context)
            .textTheme
            .headlineMedium!
            .copyWith(color: AppColors.lightTexts),
        counterText: "",
        errorText: "",
        prefixIcon: prefix,
        suffixIcon: suffix,
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide:
              BorderSide(width: 1, color: borderColor ?? AppColors.border),
        ),
        focusedBorder: outlineInputBorder,
        focusedErrorBorder: outlineInputBorder,
        disabledBorder: outlineInputBorder,
        enabledBorder: outlineInputBorder,
        border: outlineInputBorder,
      ),
    );
  }
}

OutlineInputBorder outlineInputBorder = OutlineInputBorder(
  borderSide: const BorderSide(width: 1, color: AppColors.border),
  borderRadius: BorderRadius.circular(6),
);
