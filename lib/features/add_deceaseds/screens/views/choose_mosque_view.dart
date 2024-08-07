import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';
import '../../../../core/constants/themes.dart';
import '../../../../core/models/id_name_model.dart';
import '../../../layout/componants/search_bar_widget.dart';
import '../../../widgets/default_button.dart';
import '../add_funerals_screen.dart';

// ignore: must_be_immutable
class ChooseMosqueView extends StatefulWidget {
  final Function() onTap;
  const ChooseMosqueView({super.key, required this.onTap});

  @override
  State<ChooseMosqueView> createState() => _ChooseMosqueViewState();
}

class _ChooseMosqueViewState extends State<ChooseMosqueView> {
  final List<IdNameModel> _mosques = [
    IdNameModel(
      id: 1,
      value: "الرياض , حافة",
      name: 'مسجد الفاروق',
    ),
    IdNameModel(
      id: 2,
      value: "الرياض , حافة",
      name: "مسجد النور",
    ),
    IdNameModel(
      id: 3,
      value: "الرياض , حافة",
      name: "مسجد المهدي",
    ),
    IdNameModel(
      id: 4,
      value: "الرياض , حافة",
      name: "مسجد الفتح",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SearchBarWidget(isSwitch: false),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewsLabel[0],
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: AppColors.lightTexts),
                ),
                Column(
                  children: List.generate(
                    _mosques.length,
                    (index) => DefaultButton(
                      text: "",
                      radius: 0,
                      height: 84.h,
                      padding: EdgeInsets.only(top: 5.h, bottom: 5.h),
                      buttonColor: AppColors.transparent,
                      isGradient: false,
                      boxShadow: const [],
                      border: const Border(
                          bottom: BorderSide(color: AppColors.border)),
                      onTap: widget.onTap,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 36.h,
                            width: 36.h,
                            margin: EdgeInsets.only(left: 12.w),
                            decoration: BoxDecoration(
                                color: AppColors.lightBlue,
                                borderRadius: BorderRadius.circular(10)),
                            child: Image.asset(AppIcons.location),
                          ),
                          Text(
                            _mosques[index].name ?? '',
                            style: AppTextStyle.textStyleMedium(
                                fontSize: AppFontSize.s14),
                          ),
                          const Spacer(),
                          Text(
                            '${_mosques[index].value}',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(color: AppColors.lightTexts),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
