import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/general/general_screens/success_screen.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:cerat/features/widgets/default_text_field.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';

class ComplanesScreen extends StatelessWidget {
  const ComplanesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('اترك تعليقاً',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 15),
            Text(
                'ملاحظاتك مهمة. اسمحوا لنا أن نعرف أفكارك. اقتراحاتك، أو إذا كنت واجهت مشكلة أو خطأ',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 25),
            DefaultTextField(
                controller: TextEditingController(),
                maxLines: 6,
                hintText: 'أكتب هنا ..'),
            const Spacer(),
            DefaultButton(
                onTap: () {
                  context.goTo(AppRouterNames.successScreen,
                      args: SuccessScreen(
                          text: 'تم ارسال رسالتك بنجاح',
                          onFinishDelay: (p0) {
                            context.back();
                            context.back();
                          },));
                },
                text: 'إرسال التعليق'),
          ],
        ),
      ),
    );
  }
}
