import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/funerals/screens/deceased_details_screen.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';

class DeceasedWidget extends StatelessWidget {
  final int status;
  const DeceasedWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (status == 1) {
          context.goTo(AppRouterNames.funeralDetailsScreen);
        } else {
          context.goTo(AppRouterNames.deceasedDetailsScreen,
              args: DeceasedDetailsScreen(status: status, isOwner: true));
        }
      },
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text("مريم أحمد السليمان",
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall!
                        .copyWith(color: AppColors.darkGrey)),
                Text(' - 76 عام',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(color: AppColors.lightTexts)),
                const Spacer(),
                Container(
                  color: (status == 1
                          ? AppColors.green2
                          : status == 2
                              ? AppColors.yellow
                              : AppColors.red)
                      .withOpacity(0.1),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Image.asset(status == 1
                          ? AppIcons.check
                          : status == 2
                              ? AppIcons.warning1
                              : AppIcons.close2),
                      const SizedBox(width: 5),
                      Text(
                          status == 1
                              ? 'تم القبول'
                              : status == 2
                                  ? 'قيد الانتظار'
                                  : 'تم الرفض',
                          style:
                              Theme.of(context).textTheme.titleSmall!.copyWith(
                                  color: status == 1
                                      ? AppColors.secondColor2
                                      : status == 2
                                          ? AppColors.yellow
                                          : AppColors.red))
                    ],
                  ),
                ),
              ],
            ),
            Text("أرملة / بديع محمد العزبي",
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(color: AppColors.lightTexts)),
            const Divider(color: AppColors.border),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text('مسجد الفاروق',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(color: AppColors.darkGrey)),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: AppColors.lightTexts, size: 14),
                        Text('الرياض ، حافة',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: AppColors.lightTexts)),
                      ],
                    ),
                  ],
                ),
                Container(
                  color: AppColors.secondColor.withOpacity(0.18),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  child: Row(
                    children: [
                      Text('التوقيت :',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .copyWith(color: AppColors.lightTexts)),
                      const SizedBox(width: 5),
                      Text('صلاة الظهر',
                          style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
