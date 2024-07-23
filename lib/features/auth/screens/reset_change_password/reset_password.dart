import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'views/reset_change_password_widget.dart';

class ResetPasswordScreen extends StatefulWidget {
  final bool isForgetPass;
  const ResetPasswordScreen({Key? key, this.isForgetPass = false})
      : super(key: key);

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  var formKey = GlobalKey<FormState>();
  var newPasswordController = TextEditingController();
  var reNewPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: ResetAndChangePassword(
        isChangePassword: false,
        submitPressed: () {
          _save(context);
        },
        formKey: formKey,
        newPasswordController: newPasswordController,
        reNewPasswordController: reNewPasswordController,
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      // BlocProvider.of<AuthCubit>(context).forgetPassword(
      //     password: newPasswordController.text,
      //     passwordConfirm: reNewPasswordController.text);
      context.goToReplace(AppRouterNames.rLoginScreen);
    }
  }
}
