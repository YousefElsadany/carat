import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/themes.dart';
import 'default_button.dart';

class NoComponentView extends StatelessWidget {
  const NoComponentView(
      {super.key,
      this.image,
      this.content,
      this.btnExists,
      this.buttonTitle,
      this.buttonOnTap});

  final String? image;
  final String? content;
  final bool? btnExists;
  final String? buttonTitle;
  final void Function()? buttonOnTap;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(right: 40.w, left: 40.w, bottom: 50.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(image ?? AppImages.empty),
            Text(
              content ?? "لا يوجد أي عناصر",
              style: AppTextStyle.textStyleSemiBold(fontSize: AppFontSize.s16),
            ),
            if (btnExists ?? false)
              SizedBox(
                height: 36.h,
              ),
            if (btnExists ?? false)
              DefaultButton(
                buttonColor: AppColors.primaryColor,
                text: buttonTitle ?? "+ إضافة",
                onTap: buttonOnTap ?? () {},
              ),
          ],
        ),
      ),
    );
  }
}
