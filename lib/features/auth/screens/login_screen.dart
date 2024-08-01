import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/app_text_field_widget.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/colors.dart';
import '../../widgets/default_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, isTitle: false),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text('تسجيل الدخول',
                        style: Theme.of(context).textTheme.displayLarge),
                  ),
                  const SizedBox(height: 15),
                  AppTextFieldWidget(
                    textEditingController: _phoneController,
                    suffix: 0,
                    title: 'رقم الهاتف',
                    hintText: 'أدخل رقم هاتف',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Image.asset(AppIcons.flag),
                        const SizedBox(width: 5),
                        Text('+966',
                            style: Theme.of(context).textTheme.bodyLarge)
                      ]),
                    ),
                  ),
                  AppTextFieldWidget(
                    textEditingController: _passwordController,
                    title: 'كلمة المرور',
                    hintText: 'أدخل كلمة المرور',
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: InkWell(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            AppRouterNames.enterPhoneNumScreen,
                          );
                        },
                        child: Text('نسيت كلمة المرور؟',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: AppColors.secondColor))),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                DefaultButton(
                    onTap: () {
                      Navigator.of(context)
                          .pushReplacementNamed(AppRouterNames.mainScreen,arguments: 0);
                    },
                    text: 'تسجيل دخول'),
                SizedBox(height: 15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('ليس لديك حساب ؟ ',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .pushNamed(AppRouterNames.registerScreen);
                      },
                      child: Text('إنشاء حساب جديد',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: AppColors.secondColor)),
                    )
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
