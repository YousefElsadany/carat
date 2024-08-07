import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../widgets/app_text_field_widget.dart';
import '../../widgets/container_with_text_widget.dart';

class CondolencesTypeModel {
  final int id;
  final String title;

  CondolencesTypeModel({required this.id, required this.title});
}

class MenWomenDetails extends StatefulWidget {
  final bool isMen;
  const MenWomenDetails({super.key, required this.isMen});

  @override
  State<MenWomenDetails> createState() => _MenWomenDetailsState();
}

class _MenWomenDetailsState extends State<MenWomenDetails> {
  List<CondolencesTypeModel> condolencesTypeList = [
    CondolencesTypeModel(id: 1, title: 'المقبرة'),
    CondolencesTypeModel(id: 2, title: 'المنزل'),
    CondolencesTypeModel(id: 3, title: 'هاتفية'),
  ];
  late CondolencesTypeModel currentModel;
  @override
  void initState() {
    super.initState();
    currentModel = condolencesTypeList[0];
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      shape: const Border(),
      iconColor: AppColors.secondColor,
      collapsedIconColor: AppColors.secondColor,
      title: Text(
        '+ إدخال تفاصيل العزاء ${widget.isMen ? "لرجال" : "لإناث"}',
        style: Theme.of(context)
            .textTheme
            .displaySmall!
            .copyWith(color: AppColors.secondColor),
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('اختر نوع العزاء',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 10),
        Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              condolencesTypeList.length,
              (index) => GestureDetector(
                onTap: () {
                  setState(() {
                    currentModel = condolencesTypeList[index];
                  });
                },
                child: condolencesType(context,
                    model: condolencesTypeList[index],
                    enable: currentModel.id == condolencesTypeList[index].id),
              ),
            )),
        const SizedBox(height: 25),
        if (currentModel.id == 1)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: AppColors.lightGray,
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Image.asset(AppIcons.error),
                const SizedBox(width: 10),
                Text('تأكد من إدخال تفاصيل المقبرة في تفاصيل الدفن',
                    style: Theme.of(context).textTheme.headlineSmall),
              ],
            ),
          )
        else if (currentModel.id == 2)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('تحديد موقع المقبرة علي الخريطة *',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 10),
              Image.asset(AppImages.mapp),
            ],
          )
        else
          Column(
            children: [
              AppTextFieldWidget(
                  textEditingController: TextEditingController(),
                  title: 'رقم الهاتف',
                  hintText: 'ادخل رقم الهاتف',
                  suffix: 0,
                  loading: false,
                  keyboardType: TextInputType.phone),
              AppTextFieldWidget(
                  textEditingController: TextEditingController(),
                  title: 'رقم الواتس أب',
                  hintText: 'ادخل رقم الواتس أب',
                  suffix: 0,
                  loading: false,
                  keyboardType: TextInputType.phone),
            ],
          ),
      ],
    );
  }
}
