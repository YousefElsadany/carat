import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/general/general_screens/success_screen.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/strings.dart';
import '../../../widgets/custom_appbar.dart';
import 'views/reset_change_password_widget.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  var formKey = GlobalKey<FormState>();
  var oldPasswordController = TextEditingController();
  var newPasswordController = TextEditingController();
  var reNewPasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: SingleChildScrollView(
        child: ResetAndChangePassword(
          isChangePassword: true,
          submitPressed: () {
            _save(context);
          },
          formKey: formKey,
          newPasswordController: newPasswordController,
          oldPasswordController: oldPasswordController,
          reNewPasswordController: reNewPasswordController,
        ),
      ),
    );
  }

  Future<void> _save(BuildContext context) async {
    // if (formKey.currentState!.validate()) {
      // BlocProvider.of<AuthCubit>(context).resetPassword(
      //     password: oldPasswordController.text,
      //     newPassword: newPasswordController.text,
      //     reNewPassword: reNewPasswordController.text);
      Navigator.of(context).pushNamed(AppRouterNames.successScreen,
          arguments: SuccessScreen(
            text: 'تم إعادة تعيين كلمة المرور بنجاح',
            onFinishDelay: (p0) {
              context.back();
              context.back();
            },
          ));
    // }
  }
}
