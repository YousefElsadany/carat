import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';

class HomeAppbar extends StatelessWidget {
  const HomeAppbar({super.key, required GlobalKey<ScaffoldState> scaffoldKey})
      : _key = scaffoldKey;
  final GlobalKey<ScaffoldState> _key;
  @override
  Widget build(BuildContext context) {
    return AppBar(
        toolbarHeight: 80,
        leading: const SizedBox(),
        leadingWidth: 1,
        title: Row(
          children: [
            GestureDetector(
              onTap: () {
                // context.goTo(AppRouterNames.profileScreen);
                _key.currentState!.openDrawer();
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: NetworkImage(
                            'https://upload.wikimedia.org/wikipedia/commons/7/7c/Profile_avatar_placeholder_large.png?20150327203541'))),
              ),
            ),
            const SizedBox(width: 15),
            Column(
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
          ],
        ),
        // bottom: PreferredSize(
        //     preferredSize: const Size.fromHeight(5),
        //     child: Divider(
        //         color: AppColors.lightGray.withOpacity(0.6), thickness: 2)),
        actions: [
          IconButton(
              onPressed: () {
                context.goTo(AppRouterNames.notificationsScreen);
              },
              icon: Image.asset(AppIcons.notification1))
        ]);
  }
}
