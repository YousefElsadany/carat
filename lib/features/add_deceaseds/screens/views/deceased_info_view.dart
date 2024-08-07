import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/models/id_name_model.dart';
import '../../../widgets/app_text_field_widget.dart';
import '../../componants/men_women_details.dart';
import '../add_funerals_screen.dart';

class DeceasedInfoView extends StatefulWidget {
  const DeceasedInfoView({super.key});

  @override
  State<DeceasedInfoView> createState() => _DeceasedInfoViewState();
}

class _DeceasedInfoViewState extends State<DeceasedInfoView> {
  List<TextEditingController> controllersList = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController()
  ];
  List<String> listTitle = [
    "الاسم*",
    "اسم العائلة*",
    "العمر*",
    "النوع*",
  ];
  List<String> hintList = [
    "ادخل الاسم",
    "ادخل اسم العائلة",
    "اختر العمر",
    "اختر النوع",
  ];
  bool isSwitch = true;
  List<TextInputType> listInputType = [
    ...List.generate(4, (index) => TextInputType.text)
  ];
  List<int> listSuffix = [0, 0, 2, 1];
  List<bool> listLoading = List.generate(4, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          children: [
            Text(viewsLabel[2],
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(color: AppColors.lightTexts)),
            const SizedBox(height: 15),
            Text('هوية المتوفي *',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 15),
            GridView.count(
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 10.w,
              childAspectRatio: 1.45,
              children: List.generate(
                4,
                (index) => AppTextFieldWidget(
                  textEditingController: controllersList[index],
                  title: listTitle[index],
                  hintText: hintList[index],
                  suffix: listSuffix[index],
                  loading: listLoading[index],
                  keyboardType: listInputType[index],
                  bottomSheetData: [
                    IdNameModel(id: 1, name: 'ذكر'),
                    IdNameModel(id: 2, name: "انثي"),
                  ],
                  bottomSheetOnTapItem: (value) {
                    controllersList[index].text = value.name ?? '';
                    setState(() {});
                  },
                  onChanged: (value) {},
                  onTapCount: (value) {},
                ),
              ),
            ),
            AppTextFieldWidget(
                textEditingController: controllersList[4],
                title: 'الحالة الإجتماعية ( إختياري )',
                hintText: 'اختر الحالة الإجتماعية',
                suffix: 1,
                loading: false,
                keyboardType: TextInputType.name,
                bottomSheetOnTapItem: (value) {
                  controllersList[4].text = value.name ?? '';
                  setState(() {});
                },
                bottomSheetData: [
                  IdNameModel(id: 1, name: 'اعزب'),
                  IdNameModel(id: 2, name: "متزوج"),
                  IdNameModel(id: 3, name: "مطلق"),
                  IdNameModel(id: 4, name: "ارمل")
                ]),
            AppTextFieldWidget(
                textEditingController: controllersList[5],
                title: 'اسم الزوج ( إختياري )',
                hintText: 'ادخل اسم الزوج',
                suffix: 0,
                loading: false,
                keyboardType: TextInputType.name),
            const Divider(height: 20, color: AppColors.border),
            const SizedBox(height: 15),
            RichText(
                text: TextSpan(
                    text:
                        'تستطيع إدخال تفاصيل الدفن والعزاء لمرافقة في مصاب أهل المتوفي بفقدان أحبائهم ،',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium!
                        .copyWith(color: AppColors.lightTexts),
                    children: <TextSpan>[
                  TextSpan(
                      text: ' ولكن هذا إختياري',
                      style: Theme.of(context).textTheme.headlineMedium)
                ])),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              shape: const Border(),
              iconColor: AppColors.secondColor,
              collapsedIconColor: AppColors.secondColor,
              title: Text(
                '+ إدخال تفاصيل الدفن',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall!
                    .copyWith(color: AppColors.secondColor),
              ),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppTextFieldWidget(
                    textEditingController: controllersList[6],
                    title: "اسم المقبرة *",
                    hintText: 'ادخل اسم المقبرة',
                    suffix: 0,
                    loading: false,
                    keyboardType: TextInputType.name),
                Text('تحديد موقع المقبرة علي الخريطة *',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 10),
                Image.asset(AppImages.mapp),
              ],
            ),
            const MenWomenDetails(isMen: true),
            const MenWomenDetails(isMen: false),
            const Divider(height: 20, color: AppColors.border),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('إستقبال التعزيات من المستخدمين',
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(width: 15),
                SizedBox(
                    height: 35,
                    child: FittedBox(
                        fit: BoxFit.fill,
                        child: Switch(
                            value: isSwitch,
                            onChanged: (value) {
                              setState(() {
                                isSwitch = value;
                              });
                            })))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
