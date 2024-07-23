// ignore_for_file: prefer_typing_uninitialized_variables, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../core/constants/const_methods.dart';
import '../../../../../core/constants/strings.dart';
import '../../../../widgets/default_button.dart';
import '../../../../widgets/default_text_field.dart';

class ResetAndChangePassword extends StatefulWidget {
  final bool isChangePassword;
  final submitPressed;
  final formKey;
  final oldPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController reNewPasswordController;
  const ResetAndChangePassword({
    Key? key,
    required this.isChangePassword,
    required this.submitPressed,
    required this.formKey,
    this.oldPasswordController,
    required this.newPasswordController,
    required this.reNewPasswordController,
  }) : super(key: key);

  @override
  _ResetAndChangePasswordState createState() => _ResetAndChangePasswordState();
}

class _ResetAndChangePasswordState extends State<ResetAndChangePassword> {
  bool _isShowOldPass = true;

  void _changePasswordIcon() {
    setState(() {
      _isShowOldPass = !_isShowOldPass;
      _suffinxOld = _isShowOldPass
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined;
    });
  }

  bool _isShowNewPass = true;

  void _changeNewPasswordIcon() {
    setState(() {
      _isShowNewPass = !_isShowNewPass;
      _suffinxNew = _isShowNewPass
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined;
    });
  }

  bool _isShowReNewPass = true;

  void _changeReNewPasswordIcon() {
    setState(() {
      _isShowReNewPass = !_isShowReNewPass;
      _suffinxReNew = _isShowReNewPass
          ? Icons.visibility_off_outlined
          : Icons.visibility_outlined;
    });
  }

  IconData _suffinxOld = Icons.visibility_off_outlined;
  IconData _suffinxNew = Icons.visibility_off_outlined;
  IconData _suffinxReNew = Icons.visibility_off_outlined;

  snackBar(text) => SnackBar(
        content: Text(text),
        duration: const Duration(seconds: 3),
        backgroundColor: AppColors.red,
      );
  @override
  Widget build(BuildContext context) {
    var formKey = widget.formKey;
    var oldPasswordController =
        widget.oldPasswordController ?? TextEditingController();
    var newPasswordController = widget.newPasswordController;
    var reNewPasswordController = widget.reNewPasswordController;
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('اعادة تعيين كلمة المرور',
                style: Theme.of(context).textTheme.displayLarge),
            SizedBox(height: 10.h),
            Text("قم بتعيين كلمة مرور جديدة مختلفة عن السابقة",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: AppColors.lightTexts)),
            SizedBox(height: 10.h),
            Expanded(
              child: ListView(
                children: [
                  widget.isChangePassword == false
                      ? Container()
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              Text("كلمة السر القديمة",
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge),
                              SizedBox(height: 10.h),
                              DefaultTextField(
                                  suffix: IconButton(
                                    onPressed: () => _changePasswordIcon(),
                                    icon: Icon(_suffinxOld,
                                        color: AppColors.darkGrey, size: 22),
                                  ),
                                  obscureText: _isShowOldPass,
                                  controller: oldPasswordController,
                                  keyboardType: TextInputType.visiblePassword,
                                  hintText: "ادخل كلمة السر القديمة"),
                            ]),
                  SizedBox(height: 10.h),
                  Text("كلمة السر الجديدة",
                      style: Theme.of(context).textTheme.headlineLarge),
                  SizedBox(height: 10.h),
                  DefaultTextField(
                      suffix: IconButton(
                        onPressed: () => _changeNewPasswordIcon(),
                        icon: Icon(_suffinxNew,
                            color: AppColors.darkGrey, size: 22),
                      ),
                      obscureText: _isShowNewPass,
                      validator: (val) {
                        return AppValidators.validatePw(val);
                      },
                      controller: newPasswordController,
                      keyboardType: TextInputType.visiblePassword,
                      hintText: "ادخل كلمة السر الجديدة"),
                  SizedBox(height: 10.h),
                  Text("تأكيد كلمة السر الجديدة",
                      style: Theme.of(context).textTheme.headlineLarge),
                  SizedBox(height: 10.h),
                  DefaultTextField(
                      suffix: IconButton(
                        onPressed: () => _changeReNewPasswordIcon(),
                        icon: Icon(_suffinxReNew,
                            color: AppColors.darkGrey, size: 22),
                      ),
                      validator: (val) {
                        return AppValidators.validateRePw(
                            val, newPasswordController.text);
                      },
                      obscureText: _isShowReNewPass,
                      controller: reNewPasswordController,
                      keyboardType: TextInputType.visiblePassword,
                      hintText: "تأكيد كلمة السر الجديدة"),
                ],
              ),
            ),
            DefaultButton(onTap: widget.submitPressed, text: "إعادة التعيين"),
            if (widget.isChangePassword == true)
              Center(
                child: TextButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                          AppRouterNames.resetPasswordScreen,
                          arguments: true);
                      // Navigator.of(context)
                      //     .pushNamed(AppRouterNames.forgetPassRequestScreen);
                    },
                    child: Text("نسيت كلمة السر",
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(color: AppColors.secondColor))),
              ),
          ],
        ),
      ),
    );
  }
}
