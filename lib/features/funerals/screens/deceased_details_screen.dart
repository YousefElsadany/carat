import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/funerals/componants/rejected_dialod.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../widgets/custom_appbar.dart';
import '../componants/deceased_bottom_sheet.dart';
import '../componants/mosque_info_widget.dart';

class DeceasedDetailsScreen extends StatefulWidget {
  final bool isOwner;
  final int status;
  const DeceasedDetailsScreen(
      {super.key, this.isOwner = false, required this.status});

  @override
  State<DeceasedDetailsScreen> createState() => _DeceasedDetailsScreenState();
}

class _DeceasedDetailsScreenState extends State<DeceasedDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.status == 3) {
        showRejectedDialog(context: context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: customAppBar(context, isTitle: true),
      body: ListView(
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.all(20.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text("مريم أحمد السليمان",
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall!
                                .copyWith(color: AppColors.darkGrey)),
                        const SizedBox(width: 15),
                        if (widget.isOwner)
                          Container(
                            color: (widget.status == 2
                                    ? AppColors.yellow
                                    : AppColors.red)
                                .withOpacity(0.1),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              children: [
                                Image.asset(widget.status == 2
                                    ? AppIcons.warning1
                                    : AppIcons.close2),
                                const SizedBox(width: 5),
                                Text(
                                    widget.status == 2
                                        ? 'قيد الانتظار'
                                        : 'تم الرفض',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall!
                                        .copyWith(
                                            color: widget.status == 2
                                                ? AppColors.yellow
                                                : AppColors.red))
                              ],
                            ),
                          ),
                      ],
                    ),
                    Text("أرملة / بديع محمد العزبي",
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: AppColors.lightTexts)),
                  ],
                ),
                const Spacer(),
                GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                        widget.isOwner ? AppIcons.menu : AppIcons.share)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.border),
                color: AppColors.white),
            child: Column(
              children: [
                deceacedInfo(context, title: 'العمر', value: '95 عام'),
                const Divider(color: AppColors.border),
                deceacedInfo(context, title: 'العائلة', value: 'دهشان'),
                const Divider(color: AppColors.border),
                deceacedInfo(context, title: 'النوع', value: 'أنثي'),
              ],
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.only(bottom: 15.0, left: 20.0, right: 20.0),
            child: Text('صلاة الجنازة',
                style: Theme.of(context).textTheme.displaySmall),
          ),
          InkWell(
            onTap: () {
              context.goTo(AppRouterNames.mosqueDetailsScreen);
            },
            child: deceacedInfoItem(context,
                imagePath:
                    'https://ig.ft.com/china-mosques/assets/static/desktop-0.6327ed05.jpg',
                name: 'مسجد الفاروق',
                date: 'الثلاثاء ، 21 شوال 1445',
                location: 'الرياض ، حافة'),
          ),
          Padding(
              padding: const EdgeInsets.all(20),
              child: Text("الدفن",
                  style: Theme.of(context).textTheme.displaySmall)),
          deceacedInfoItem(context,
              imagePath: '',
              name: 'مقبرة عائلة دهشان',
              date: 'الثلاثاء ، 21 شوال 1445',
              isTiming: false,
              location: 'الرياض ، حافة ،9 ش 5 م'),
          Padding(
              padding: const EdgeInsets.all(20),
              child: Text("عزاء الرجال",
                  style: Theme.of(context).textTheme.displaySmall)),
          deceacedInfoItem(context,
              imagePath: '',
              name: 'عزاء الرجال',
              date: '21 شوال - 23 شوال 1445',
              isTiming: false,
              location: 'المقبرة'),
          Padding(
              padding: const EdgeInsets.all(20),
              child: Text('عزاء الإناث',
                  style: Theme.of(context).textTheme.displaySmall)),
          deceacedInfoItem(context,
              imagePath: '',
              name: 'عزاء الإناث',
              date: '21 شوال - 23 شوال 1445',
              isTiming: false,
              isPhone: true,
              location: 'هاتفياً'),
          if (widget.isOwner) ...[
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('إستقبال التعزيات من المستخدمين',
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(width: 15),
                  SizedBox(
                      height: 35,
                      child: FittedBox(
                          fit: BoxFit.fill,
                          child: Switch(value: true, onChanged: (value) {})))
                ],
              ),
            ),
          ] else ...[
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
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
                                .copyWith(color: AppColors.secondColor)),
                      )
                    ],
                  ),
                  const SizedBox(width: 15),
                  Text('إرسال تعذية لأهل المتوفي',
                      style: Theme.of(context).textTheme.displaySmall),
                ],
              ),
            ),
            Container(
              color: AppColors.white,
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: DefaultButton(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: AppColors.white,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(15))),
                          isScrollControlled: true,
                          builder: (context) => const DeceasedBottomSheet(),
                        );
                      },
                      text: 'تقديم تعذية',
                    ),
                  ),
                  const Divider(color: AppColors.border, height: 30),
                  ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) => Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 16),
                            child: Row(
                              children: [
                                Expanded(
                                    flex: 1,
                                    child: Image.asset(AppIcons.hands)),
                                const SizedBox(width: 15),
                                Expanded(
                                  flex: 8,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('محمد منصور اللوغاني',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .headlineSmall!
                                                  .copyWith(
                                                      color: AppColors
                                                          .primaryColor)),
                                          Text('الثلاثاء ، 21 شوال 1445',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall!
                                                  .copyWith(
                                                      color: AppColors
                                                          .lightTexts)),
                                        ],
                                      ),
                                      Text(
                                          'إن لله ما أخذ وله ما أعطي وكل شيء عنده بأجل مسمي فلتصبر ولتحتسب',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: AppColors.darkGrey)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                      separatorBuilder: (context, index) =>
                          const Divider(color: AppColors.border, height: 30),
                      itemCount: 6),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget deceacedInfo(context,
          {required String title, required String value}) =>
      Row(
        children: [
          Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium!
                  .copyWith(color: AppColors.lightTexts)),
          const SizedBox(width: 10),
          Text(value,
              style: Theme.of(context)
                  .textTheme
                  .titleSmall!
                  .copyWith(color: AppColors.darkGrey)),
        ],
      );

  Widget deceacedInfoItem(context,
          {required String imagePath,
          required String name,
          required String date,
          bool isTiming = true,
          bool isPhone = false,
          required String location}) =>
      Container(
        color: AppColors.white,
        child: Column(
          children: [
            MosqueInfoWidget(
                isPhone: isPhone,
                imagePath: imagePath,
                name: name,
                location: location),
            const Divider(color: AppColors.border),
            Padding(
              padding: const EdgeInsets.only(
                  bottom: 20.0, left: 20.0, right: 20.0, top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(date,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium!
                          .copyWith(color: AppColors.darkGrey)),
                  if (isTiming)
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
          ],
        ),
      );
}
