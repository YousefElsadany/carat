import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/app_text_field_widget.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/const_methods.dart';
import '../../../core/models/id_name_model.dart';
import '../../widgets/default_button.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countriesController = TextEditingController();
  final _citiesController = TextEditingController();
  final _passwordController = TextEditingController();
  final _rePasswordController = TextEditingController();
  List<IdNameModel> countries = [
    IdNameModel(id: 1, name: 'السعودية'),
    IdNameModel(id: 2, name: 'مصر'),
    IdNameModel(id: 3, name: 'الاردن'),
    IdNameModel(id: 4, name: 'السودان'),
    IdNameModel(id: 5, name: 'لبنان'),
  ];
  List<IdNameModel> cities = [
    IdNameModel(id: 1, name: 'الرياض'),
    IdNameModel(id: 2, name: 'جده'),
    IdNameModel(id: 3, name: 'مكة'),
    IdNameModel(id: 4, name: 'تبوك'),
    IdNameModel(id: 5, name: 'الدمام'),
  ];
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
                    child: Text('إنشاء حساب جديد',
                        style: Theme.of(context).textTheme.displayLarge),
                  ),
                  const SizedBox(height: 15),
                  AppTextFieldWidget(
                      textEditingController: _nameController,
                      suffix: 0,
                      title: 'الاسم',
                      hintText: "أدخل الاسم",
                      keyboardType: TextInputType.name),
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
                          ]))),
                  AppTextFieldWidget(
                      textEditingController: _countriesController,
                      validator: (v) {
                        return AppValidators.validateName(v, text: 'الدولة');
                      },
                      title: 'الدولة',
                      hintText: 'اختر الدولة',
                      suffix: 1,
                      maxLines: 1,
                      loading: false,
                      bottomSheetEnableSearch: true,
                      bottomSheetData: countries,
                      bottomSheetOnTapItem: (value) {
                        _countriesController.text = value.name ?? '';
                        setState(() {});
                      }),
                  AppTextFieldWidget(
                      textEditingController: _citiesController,
                      validator: (v) {
                        return AppValidators.validateName(v, text: 'المدينة');
                      },
                      title: 'المدينة',
                      hintText: 'اختر المدينة',
                      suffix: 1,
                      maxLines: 1,
                      loading: false,
                      bottomSheetEnableSearch: true,
                      bottomSheetData: cities,
                      bottomSheetOnTapItem: (value) {
                        _citiesController.text = value.name ?? '';
                        setState(() {});
                      }),
                  AppTextFieldWidget(
                    textEditingController: _passwordController,
                    title: 'كلمة المرور',
                    hintText: 'أدخل كلمة المرور',
                    keyboardType: TextInputType.visiblePassword,
                  ),
                  AppTextFieldWidget(
                    textEditingController: _rePasswordController,
                    title: 'تأكيد كلمة المرور',
                    hintText: 'أدخل كلمة المرور',
                    keyboardType: TextInputType.visiblePassword,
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
                          .pushReplacementNamed(AppRouterNames.rLoginScreen);
                    },
                    text: 'إنشاء حساب جديد'),
                SizedBox(height: 15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('لدي حساب بالفعل ؟ ',
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        context.back();
                      },
                      child: Text('تسجيل دخول',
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
