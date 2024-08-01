import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/strings.dart';

class ShareAppScreen extends StatefulWidget {
  const ShareAppScreen({super.key});

  @override
  State<ShareAppScreen> createState() => _ShareAppScreenState();
}

class _ShareAppScreenState extends State<ShareAppScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
                onTap: () {
                  context.goTo(AppRouterNames.mainScreen, args: 2);
                },
                child: Image.asset(AppImages.share)),
            const SizedBox(height: 25),
            Text('ارسل لصديقك الكود لمشركة لتطبيق',
                style: Theme.of(context).textTheme.titleSmall),
            Text('الدال علي الخير كفاعله',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 30),
            secondButton(
                onTap: () {},
                text: '',width: context.screenWidth(context)/1.7,
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(AppIcons.sharee),const SizedBox(width: 15),
                    Text('مشاركة الكود',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall!
                            .copyWith(color: AppColors.secondColor)),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
