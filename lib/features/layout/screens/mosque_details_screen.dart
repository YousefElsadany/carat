import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../funerals/componants/mosque_info_widget.dart';
import '../../widgets/bottom_sheet/custom_bottom_sheet.dart';
import '../../widgets/custom_appbar.dart';
import '../componants/pray_list_widget.dart';

class MosqueDetailsScreen extends StatelessWidget {
  const MosqueDetailsScreen({super.key});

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
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('عنوان المسجد',
                    style: Theme.of(context).textTheme.displaySmall),
                const SizedBox(height: 10),
                Text('منطقة الرياض ، الرياض ، القادسية , 4890 ',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium!
                        .copyWith(color: AppColors.lightTexts)),
                const SizedBox(height: 15),
                Image.asset(AppImages.map),
                const SizedBox(height: 20),
                Text('صلوات الجنازة',
                    style: Theme.of(context).textTheme.displaySmall),
                const SizedBox(height: 10),
                Text('الثلاثاء ، 21 شوال 1445',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall!
                        .copyWith(color: AppColors.darkGrey)),
                const SizedBox(height: 15),
                timingNumWidget(context, timing: 'صلاة الظهر', numb: '6'),
                const SizedBox(height: 5),
                timingNumWidget(context, timing: 'صلاة العصر', numb: '3'),
                const SizedBox(height: 5),
                timingNumWidget(context, timing: ' 6 مساءاُ', numb: '4'),
                const SizedBox(height: 5),
                secondButton(
                    onTap: () {
                      customBottomSheet(context,
                          child: Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const PrayListWidget(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 26.0),
                                  child: Row(
                                    children: [
                                      Text(
                                        'الثلاثاء ، 21 شوال 1445',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall!
                                            .copyWith(
                                                color: AppColors.darkGrey),
                                      ),
                                      const Spacer(),
                                      Image.asset(AppIcons.backCir),
                                      Image.asset(AppIcons.forward),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20.0),
                                  child: ListView.separated(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, index) =>
                                          timingNumWidget(context,
                                              timing: 'صلاة الظهر', numb: '6'),
                                      separatorBuilder: (context, index) =>
                                          const SizedBox(height: 5),
                                      itemCount: 6),
                                ),
                              ],
                            ),
                          ),
                          title: 'صلوات الجنازة');
                    },
                    text: 'عرض المزيد'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget timingNumWidget(context,
          {required String timing, required String numb}) =>
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(6)),
        child: Row(
          children: [
            Text('عدد الوفيات :  ',
                style: Theme.of(context).textTheme.headlineSmall),
            Text(numb,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall!
                    .copyWith(color: AppColors.secondColor)),
            const Spacer(),
            Container(
              color: AppColors.secondColor.withOpacity(0.1),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  Text('التوقيت :',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall!
                          .copyWith(color: AppColors.lightTexts)),
                  const SizedBox(width: 5),
                  Text(timing, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      );
}
