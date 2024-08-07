import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/funerals/screens/deceased_details_screen.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/colors.dart';
import '../componants/mosque_info_widget.dart';

class FuneralDetailsScreen extends StatelessWidget {
  const FuneralDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context, isTitle: true),
      body: ListView(
        children: [
          const MosqueInfoWidget(
              imagePath:
                  'https://ig.ft.com/china-mosques/assets/static/desktop-0.6327ed05.jpg',
              name: 'مسجد الفاروق',
              location: 'الرياض ، حافة'),
          Container(
            color: AppColors.lightGray,
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الثلاثاء ، 21 شوال 1445',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium!
                        .copyWith(color: AppColors.lightTexts)),
                Row(
                  children: [
                    Text('التوقيت :',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(color: AppColors.lightTexts)),
                    const SizedBox(width: 5),
                    Text('صلاة الظهر',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16),
            child: Row(
              children: [
                Text('عدد الوفيات : ',
                    style: Theme.of(context).textTheme.headlineMedium),
                Text(' 6',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: AppColors.secondColor)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                genderItem(context),
                genderItem(context),
                genderItem(context),
              ],
            ),
          ),
          const SizedBox(height: 15),
          ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => InkWell(
                    onTap: () {
                      context.goTo(AppRouterNames.deceasedDetailsScreen,
                          args: const DeceasedDetailsScreen(status: 1));
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('ناصر العتيبي ناصر',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium),
                                  const SizedBox(width: 5),
                                  Text('- 76 عام',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall!
                                          .copyWith(
                                              color: AppColors.lightTexts)),
                                ],
                              ),
                              Text('عائلة هيتان',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall!
                                      .copyWith(color: AppColors.lightTexts)),
                            ],
                          ),
                          const Spacer(),
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SvgPicture.asset(AppIcons.chatt),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 7.0),
                                child: Text('94',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall!
                                        .copyWith(
                                            color: AppColors.secondColor)),
                              )
                            ],
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.arrow_forward_ios_rounded,
                              size: 18, color: AppColors.lightTexts)
                        ],
                      ),
                    ),
                  ),
              separatorBuilder: (context, index) =>
                  const Divider(color: AppColors.border, height: 40),
              itemCount: 10)
        ],
      ),
    );
  }

  Widget genderItem(context) => Expanded(
        flex: 2,
        child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
                color: AppColors.lightGreen,
                borderRadius: BorderRadius.circular(5)),
            child: Row(children: [
              Text('ذكور', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(width: 35),
              Text(' 6',
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium!
                      .copyWith(color: AppColors.secondColor))
            ])),
      );
}
