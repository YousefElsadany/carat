import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Column(
        children: [
          Image.asset(AppImages.clipPathGroup),
          const SizedBox(height: 35),
          Text('يسعدنا تواصلكم معنا علي',
              style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  openFacebook();
                },
                child: SvgPicture.asset(AppIcons.facebook),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () {
                  launchInstagram();
                },
                child: SvgPicture.asset(AppIcons.instagram),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                onTap: () {
                  openTwitter();
                },
                child: SvgPicture.asset(AppIcons.twitter),
              ),
              SizedBox(width: 10.w),
              GestureDetector(
                  onTap: () {
                    makePhoneCall('01021521904');
                  },
                  child: SvgPicture.asset(AppIcons.support)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                  onTap: () {
                    sendingMails('y@gmail.com');
                  },
                  child: SvgPicture.asset(AppIcons.mail)),
              SizedBox(width: 10.w),
              GestureDetector(
                  onTap: () {
                    whatsapp('01021521904');
                  },
                  child: SvgPicture.asset(AppIcons.whats))
            ],
          ),
          const SizedBox(height: 35),
          secondButton(
              onTap: () {
                context.goTo(AppRouterNames.complanesScreen);
              },
              text: 'نموذج الشكاوي و الاقتراحات',
              width: context.screenWidth(context) / 1.7),
        ],
      ),
    );
  }
}
