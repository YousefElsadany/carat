import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/strings.dart';
import '../../componants/mosque_item.dart';
import '../../componants/pray_list_widget.dart';
import '../../componants/search_bar_widget.dart';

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
            SearchBarWidget(isSwitch: isSwitch),
            const SizedBox(height: 20),
            if (!isSwitch) const PrayListWidget(),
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
                                AppRouterNames.mosqueDetailsScreen,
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
