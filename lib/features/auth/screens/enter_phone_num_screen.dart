import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../widgets/app_text_field_widget.dart';
import '../../widgets/default_button.dart';

class EnterPhoneNumScreen extends StatefulWidget {
  const EnterPhoneNumScreen({super.key});

  @override
  State<EnterPhoneNumScreen> createState() => _EnterPhoneNumScreenState();
}

class _EnterPhoneNumScreenState extends State<EnterPhoneNumScreen> {
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                children: [
                  Text('نسيت كلمة المرور؟',
                      style: Theme.of(context).textTheme.displayLarge),
                  SizedBox(height: 10.h),
                  Text("أدخل رقم الهاتف ، و سنرسل رمزًا للتحقق من رقم",
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: AppColors.lightTexts)),
                  SizedBox(height: 10.h),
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
                ],
              ),
            ),
            DefaultButton(
                onTap: () {
                  Navigator.of(context)
                      .pushNamed(AppRouterNames.verifyOTPScreen);
                },
                text: "ارسال رمز التحقق"),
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
      ),
    );
  }
}
