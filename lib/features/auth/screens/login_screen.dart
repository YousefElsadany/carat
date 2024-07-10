import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/app_text_field_widget.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text('تسجيل الدخول',
                style: Theme.of(context).textTheme.displayLarge),
            const SizedBox(height: 15),
            AppTextFieldWidget(
              textEditingController: TextEditingController(),
              title: 'رقم الهاتف',
              prefixIcon: Row(children: [
                Image.asset(AppIcons.flag),
                const SizedBox(width: 5),
                const Text('+966')
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
