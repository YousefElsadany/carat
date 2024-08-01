import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';

class ImageDialog extends StatelessWidget {
  final bool isMore;
  const ImageDialog({super.key, this.isMore = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Image(
            image: NetworkImage(
                'https://ig.ft.com/china-mosques/assets/static/desktop-0.6327ed05.jpg')),
        isMore
            ? GestureDetector(
                onTap: () {
                  context.goTo(AppRouterNames.mosqueDetailsScreen);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  color: AppColors.white,
                  width: double.infinity,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppIcons.warning),
                      const SizedBox(width: 10),
                      Text('معرفة المزيد',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: AppColors.secondColor)),
                    ],
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
