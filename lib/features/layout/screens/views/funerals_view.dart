import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/features/layout/componants/filter_widget.dart';
import 'package:cerat/features/widgets/bottom_sheet/custom_bottom_sheet.dart';

import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/strings.dart';

import '../../componants/mosque_item.dart';

enum PrayState { before, now, after }

class PrayModel {
  final String text;
  final String icon;
  final String icon1;
  final PrayState prayState;

  PrayModel(
      {required this.icon1,
      required this.text,
      required this.icon,
      required this.prayState});
}

List<PrayModel> prayList = [
  PrayModel(
      text: 'بالتوقيت',
      icon: AppIcons.clock,
      icon1: AppIcons.clock,
      prayState: PrayState.after),
  PrayModel(
      text: 'الفجر',
      icon: AppIcons.fajr,
      icon1: AppIcons.fajr1,
      prayState: PrayState.now),
  PrayModel(
      text: 'الظهر',
      icon: AppIcons.duhr,
      icon1: AppIcons.duhr1,
      prayState: PrayState.before),
  PrayModel(
      text: 'العصر',
      icon: AppIcons.asr,
      icon1: AppIcons.asr1,
      prayState: PrayState.before),
  PrayModel(
      text: 'المغرب',
      icon: AppIcons.maghrab,
      icon1: AppIcons.maghrab1,
      prayState: PrayState.before),
  PrayModel(
      text: 'العشاء',
      icon: AppIcons.ishaa,
      icon1: AppIcons.ishaa1,
      prayState: PrayState.before),
];

class FuneralsView extends StatefulWidget {
  const FuneralsView({super.key});

  @override
  State<FuneralsView> createState() => _FuneralsViewState();
}

class _FuneralsViewState extends State<FuneralsView> {
  bool isSwitch = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Image.asset(AppIcons.backSqu),
                  ),
                  secondButton(
                    onTap: () {
                      setState(() {
                        isSwitch = !isSwitch;
                      });
                    },
                    height: 38,
                    child: Text(
                      'البحث بتفاصيل ${isSwitch ? "المسجد" : 'المتوفي'}',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall!
                          .copyWith(color: AppColors.secondColor),
                    ),
                    text: '',
                    width: MediaQuery.of(context).size.width / 2.5,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border),
                  color: AppColors.lightGray),
              child: Row(
                children: [
                  Image.asset(AppIcons.search),
                  const SizedBox(width: 10),
                  Text('ادخل اسم ${!isSwitch ? "المسجد" : 'المتوفي'}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge!
                          .copyWith(color: AppColors.lightTexts)),
                  const Spacer(),
                  Container(color: AppColors.border, width: 1, height: 35),
                  InkWell(
                    onTap: () {
                      customBottomSheet(context,
                          child: const FilterWidget(), title: 'التصفية');
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: Image.asset(AppIcons.filter),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (!isSwitch)
              Padding(
                padding:
                    const EdgeInsetsDirectional.only(start: 20, bottom: 20),
                child: SizedBox(
                  height: 45,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: prayList[index].prayState == PrayState.now
                            ? AppColors.secondColor.withOpacity(0.1)
                            : null,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                            color: AppColors.secondColor, width: 0.5),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            prayList[index].prayState == PrayState.before
                                ? prayList[index].icon1
                                : prayList[index].icon,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            prayList[index].text,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .copyWith(
                                  color: prayList[index].prayState ==
                                          PrayState.before
                                      ? AppColors.lightTexts
                                      : AppColors.secondColor,
                                ),
                          ),
                        ],
                      ),
                    ),
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 5),
                    itemCount: 6,
                  ),
                ),
              ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                color: AppColors.lightGray,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'الثلاثاء ، 21 شوال 1445',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: AppColors.darkGrey),
                        ),
                        const Spacer(),
                        Image.asset(AppIcons.backCir),
                        Image.asset(AppIcons.forward),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            if (isSwitch) {
                              Navigator.pushNamed(
                                context,
                                AppRouterNames.deceasedDetailsScreen,
                              );
                            } else {
                              Navigator.pushNamed(
                                context,
                                AppRouterNames.funeralDetailsScreen,
                              );
                            }
                          },
                          child: isSwitch
                              ? Container(
                                  color: AppColors.white,
                                  padding: const EdgeInsets.all(20.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text("مريم أحمد السليمان",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall!
                                                  .copyWith(
                                                      color:
                                                          AppColors.darkGrey)),
                                          Text(' - 76 عام',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleSmall!
                                                  .copyWith(
                                                      color: AppColors
                                                          .lightTexts)),
                                        ],
                                      ),
                                      Text("أرملة / بديع محمد العزبي",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(
                                                  color: AppColors.lightTexts)),
                                      const Divider(color: AppColors.border),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Text('مسجد الفاروق',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .headlineSmall!
                                                      .copyWith(
                                                          color: AppColors
                                                              .darkGrey)),
                                              Row(
                                                children: [
                                                  const Icon(
                                                      Icons
                                                          .location_on_outlined,
                                                      color:
                                                          AppColors.lightTexts,
                                                      size: 14),
                                                  Text('الرياض ، حافة',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodySmall!
                                                          .copyWith(
                                                              color: AppColors
                                                                  .lightTexts)),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Container(
                                            color: AppColors.secondColor
                                                .withOpacity(0.18),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 8),
                                            child: Row(
                                              children: [
                                                Text('التوقيت :',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall!
                                                        .copyWith(
                                                            color: AppColors
                                                                .lightTexts)),
                                                const SizedBox(width: 5),
                                                Text('صلاة الظهر',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodySmall),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              : const MosqueItem(),
                        ),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 15),
                        itemCount: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
