import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../core/constants/colors.dart';
import '../../widgets/custom_appbar.dart';
import '../../widgets/default_button.dart';

class VerifyOTPScreen extends StatefulWidget {
  const VerifyOTPScreen({
    super.key,
  });

  @override
  State<VerifyOTPScreen> createState() => _VerifyOTPScreenState();
}

class _VerifyOTPScreenState extends State<VerifyOTPScreen> {
  final _otpNotifier = ValueNotifier<String>("");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('إدخال رمز التحقق',
                style: Theme.of(context).textTheme.displayLarge),
            SizedBox(height: 10.h),
            Text(
                "أدخل رمز التحقق الذي أرسلناه للتو على رقم الهاتف المدخل سابقاً",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: AppColors.lightTexts)),
            SizedBox(height: 20.h),
            Center(
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: SizedBox(
                  width: context.screenWidth(context) / 1.4,
                  child: PinCodeTextField(
                    appContext: context,
                    length: 4,
                    onChanged: (val) {
                      setState(() {
                        _otpNotifier.value = val;
                      });
                    },
                    onCompleted: (val) {},
                    showCursor: true,
                    cursorColor: AppColors.darkGrey,
                    pinTheme: PinTheme(
                      activeColor: AppColors.secondColor,
                      disabledColor: const Color.fromARGB(255, 54, 57, 64),
                      errorBorderColor: AppColors.darkGrey,
                      selectedColor: AppColors.darkGrey,
                      inactiveColor: AppColors.darkGrey,
                      borderRadius: BorderRadius.circular(4.r),
                      borderWidth: 0.80,
                      inactiveBorderWidth: 0.80,
                      selectedBorderWidth: 0.80,
                      errorBorderWidth: 0.80,
                      activeBorderWidth: 0.80,
                      disabledBorderWidth: 0.80,
                      shape: PinCodeFieldShape.box,
                      fieldWidth: 50.w,
                      fieldHeight: 50.w,
                    ),
                    textStyle: Theme.of(context)
                        .textTheme
                        .bodyLarge!
                        .copyWith(fontSize: 18, fontFamily: ''),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('لم يتم الإرسال ؟',
                      style: Theme.of(context).textTheme.headlineMedium),
                  GestureDetector(
                    onTap: () {},
                    child: Text('اعادة ارسال',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(color: AppColors.secondColor)),
                  ),
                ],
              ),
            ),
            const Spacer(),
            DefaultButton(
                onTap: _otpNotifier.value.isEmpty
                    ? () {}
                    : () {
                        context.goTo(AppRouterNames.resetPasswordScreen);
                      },
                text: 'تأكيد'),
          ],
        ),
      ),
    );
  }
}
