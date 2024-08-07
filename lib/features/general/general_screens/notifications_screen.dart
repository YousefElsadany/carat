import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: ListView.separated(
          padding: const EdgeInsets.all(20),
          itemBuilder: (context, index) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('08/06/2023',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .copyWith(color: AppColors.lightTexts)),
                  Text(
                      'تم نشر صلاة الجنازة من قبل مسجد “ الفاروق” تقام عقب صلاة الظهر',
                      style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
          separatorBuilder: (context, index) =>
              const Divider(height: 30, color: AppColors.border),
          itemCount: 4),
    );
  }
}
