import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/add_deceaseds/screens/views/choose_mosque_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/const_methods.dart';
import '../../../core/constants/strings.dart';
import '../../../core/constants/themes.dart';
import '../../widgets/change_views_arrow_widget.dart';
import '../../widgets/default_button.dart';
import '../../widgets/fa_progress_bar_widget.dart';
import '../../widgets/show_dialog_for_messages.dart';
import 'views/date_time_view.dart';
import 'views/deceased_info_view.dart';

class AddFuneralsScreen extends StatefulWidget {
  const AddFuneralsScreen({super.key});

  @override
  State<AddFuneralsScreen> createState() => _AddFuneralsScreenState();
}

List<String> viewsLabel = [
  "قم بإختيار المسجد لصلاة الجنازة",
  "قم بتحديد موعد صلاة الجنازة",
  "قم بإدخال بيانات المتوفي"
];

class _AddFuneralsScreenState extends State<AddFuneralsScreen> {
  // List<GlobalKey<FormState>> viewsFormKey = [
  //   GlobalKey<FormState>(),
  //   GlobalKey<FormState>(),
  //   GlobalKey<FormState>(),
  // ];
  List<Widget> views = [];

  List<bool> viewsChecked = [
    true,
    false,
    false,
  ];
  int pageIndex = 0;
  late double currentBarValue;
  @override
  void initState() {
    currentBarValue = (1 / viewsLabel.length) * 100;
    views = [
      ChooseMosqueView(onTap: () {
        pageIndex++;
        currentBarValue = ((pageIndex + 1) / viewsLabel.length) * 100;
        viewsChecked[0] = true;
        setState(() {});
      }),
      const DateTimeView(),
      const DeceasedInfoView(),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            FaProgressBarWidget(currentBarValue: currentBarValue),
            Expanded(child: views[pageIndex]),
            SizedBox(height: 10.h),
            if (pageIndex != 0)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DefaultButton(
                      text: "",
                      height: 50.h,
                      width: 150.w,
                      buttonColor: AppColors.transparent,
                      isGradient: false,
                      boxShadow: const [],
                      onTap: () {
                        setState(() {
                          if (pageIndex > 0) {
                            viewsChecked[pageIndex] = false;
                            pageIndex--;
                            currentBarValue =
                                ((pageIndex + 1) / views.length) * 100;
                          }
                        });
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ChangeViewArrowWidget(
                            pageIndex: pageIndex,
                            viewsCount: views.length,
                            isBack: true,
                          ),
                          Text(
                            "السابق",
                            style: AppTextStyle.textStyleBold(
                                    fontSize: AppFontSize.s16)
                                .copyWith(
                              color: pageIndex > 0
                                  ? AppColors.secondColor
                                  : AppColors.lightGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    DefaultButton(
                      text: pageIndex == 2 ? "نشر" : "",
                      height: 50.h,
                      width: 150.w,
                      isGradient: pageIndex == 2,
                      buttonColor: pageIndex == 2
                          ? AppColors.secondColor
                          : AppColors.transparent,
                      boxShadow: pageIndex == 2 ? null : [],
                      onTap: pageIndex == 2
                          ? () {
                              showCeratDialog(
                                context: context,
                                title: 'هل أنت متأكد من نشر صلاة الجنازة ؟',
                                subTitle:
                                    'تأكد من عدد الوفيات المدخلة و بياناتهم',
                                confirmText: 'نعم ، نشر',
                                cancelText: 'إلغاء',
                                onConfirmPressed: () {
                                  context.back();
                                  context
                                      .goTo(AppRouterNames.addedSuccessScreen);
                                },
                              );
                            }
                          : () {
                              if (pageIndex != 2
                                  // &&
                                  //     viewsFormKey[pageIndex]
                                  //         .currentState!
                                  //         .validate()
                                  ) {
                                //   if (pageIndex == 0 &&
                                //       (EstateCubit.get(context).estate.latitude ==
                                //           null)) {
                                //     "برجاء اختيار الموقع من الخريطة"
                                //         .toToastWarning();
                                //     return;
                                //   } else {
                                setState(() {
                                  if (pageIndex < 2) {
                                    pageIndex++;
                                    currentBarValue =
                                        ((pageIndex + 1) / views.length) * 100;
                                  }
                                  viewsChecked[pageIndex] = true;
                                });
                                //   }
                                // } else if (pageIndex == 2) {
                                //   logSuccess(
                                //       "klklklklk-----------${EstateCubit.get(context).estate.mainImage}");
                                //   logSuccess(
                                //       "klklklklk-----------${EstateCubit.get(context).estate.images?.isEmpty}");
                                //   if (EstateCubit.get(context).estate.mainImage ==
                                //       null) {
                                //     "برجاء اختيار صورة رئيسية للعقار"
                                //         .toToastWarning();
                                //     return;
                                //   } else if (EstateCubit.get(context)
                                //               .estate
                                //               .images ==
                                //           null ||
                                //       EstateCubit.get(context)
                                //           .estate
                                //           .images!
                                //           .isEmpty) {
                                //     "برجاء اختيار صور العقار".toToastWarning();
                                //     return;
                                //   } else {
                                //     pageIndex++;
                                //     viewsChecked[pageIndex] = true;
                                //     setState(() {});
                                //   }
                              } else {
                                logSuccess("klklklklk-----------++++++");
                              }
                            },
                      child: pageIndex == 2
                          ? null
                          : Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "التالي",
                                  style: AppTextStyle.textStyleBold(
                                          fontSize: AppFontSize.s16)
                                      .copyWith(
                                    color: pageIndex < 3
                                        ? AppColors.secondColor
                                        : AppColors.lightGray,
                                  ),
                                ),
                                ChangeViewArrowWidget(
                                  pageIndex: pageIndex,
                                  viewsCount: views.length,
                                  isBack: false,
                                ),
                              ],
                            ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
