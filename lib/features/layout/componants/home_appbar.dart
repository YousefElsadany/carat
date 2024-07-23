import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        toolbarHeight: 80,
        leading: const SizedBox(),
        leadingWidth: 15,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('موقعي',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall!
                    .copyWith(color: AppColors.mediumGrey, fontSize: 12)),
            Row(children: [
              Text('الرياض , جدة',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(width: 5),
              const Icon(Icons.keyboard_arrow_down_outlined, size: 18)
            ]),
          ],
        ),
        // bottom: PreferredSize(
        //     preferredSize: const Size.fromHeight(5),
        //     child: Divider(
        //         color: AppColors.lightGray.withOpacity(0.6), thickness: 2)),
        actions: [
          IconButton(
              onPressed: () {}, icon: Image.asset(AppIcons.notification1))
        ]);
  }
}
