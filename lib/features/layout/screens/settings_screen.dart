import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6)),
              child: ListTile(
                trailing: SizedBox(
                  height: 35,
                  child: FittedBox(
                    fit: BoxFit.fill,
                    child: Switch(
                      value: true,
                      onChanged: (value) {},
                    ),
                  ),
                ),
                title: Text('الاشعارات',
                    style: Theme.of(context).textTheme.headlineMedium),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 15),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6)),
              child: ListTile(
                trailing: Text('العربية',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(color: AppColors.secondColor)),
                title: Text('اللغة',
                    style: Theme.of(context).textTheme.headlineMedium),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 15),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(6)),
              child: ListTile(
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                title: Text('تسجيل الدخول و الأمان',
                    style: Theme.of(context).textTheme.headlineMedium),
                onTap: () {
                  context.goTo(AppRouterNames.changePasswordScreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
