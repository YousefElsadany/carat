import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
// import 'package:get/get.dart';

Future<dynamic> customBottomSheet(context,
    {required child, height = 150, required String title}) {
  return showModalBottomSheet(
    backgroundColor: AppColors.white,
    context: context,constraints: BoxConstraints(maxHeight: 700.h),
    shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15))),
    isScrollControlled: true,
    builder: (context) => Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
        color: AppColors.white,
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 25,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  icon: Image.asset(AppIcons.close),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                Text(title, style: Theme.of(context).textTheme.titleLarge),
              ],
            ),
          ),
          Card(
            color: Colors.grey.shade200,
            child: Container(
                height: 0.5,
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                      color: Colors.grey.shade200,
                      spreadRadius: 1.1,
                      blurRadius: 2)
                ])),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    ),
  );
}

Widget bottomSheetItem(context,
        {required Function() onTap,
        required String title,
        Color? colorImage,
        required String icon}) =>
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.lightGray)),
          child: Row(
            children: [
              Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: colorImage ?? const Color(0xfffff2f5),
                      shape: BoxShape.circle),
                  child: SvgPicture.asset(icon)),
              const SizedBox(width: 10),
              Text(title, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ),
    );
