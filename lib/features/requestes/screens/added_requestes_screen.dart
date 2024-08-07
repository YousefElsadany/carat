import 'package:cerat/features/layout/componants/deceased_widget.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../add_deceaseds/componants/men_women_details.dart';

class AddedRequestesScreen extends StatefulWidget {
  const AddedRequestesScreen({super.key});

  @override
  State<AddedRequestesScreen> createState() => _AddedRequestesScreenState();
}

class _AddedRequestesScreenState extends State<AddedRequestesScreen> {
  List<CondolencesTypeModel> condolencesTypeList = [
    CondolencesTypeModel(id: 1, title: 'الكل'),
    CondolencesTypeModel(id: 2, title: 'تم القبول'),
    CondolencesTypeModel(id: 3, title: 'قيد الانتظار'),
    CondolencesTypeModel(id: 4, title: 'تم الرفض'),
  ];
  late CondolencesTypeModel currentModel;
  @override
  void initState() {
    super.initState();
    currentModel = condolencesTypeList[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      appBar: customAppBar(context),
      body: ListView(
        children: [
          Container(
            color: AppColors.white,
            height: 65,
            child: ListView.separated(
                padding:
                    const EdgeInsetsDirectional.only(start: 16, bottom: 20),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => GestureDetector(
                      onTap: () {
                        setState(() {
                          currentModel = condolencesTypeList[index];
                        });
                      },
                      child: Container(
                        width: 115,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color:
                              currentModel.id == condolencesTypeList[index].id
                                  ? AppColors.secondColor.withOpacity(0.1)
                                  : AppColors.lightGray,
                          border: Border.all(
                              color: currentModel.id ==
                                      condolencesTypeList[index].id
                                  ? AppColors.secondColor
                                  : AppColors.border),
                        ),
                        child: Center(
                          child: Text(condolencesTypeList[index].title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(
                                      color: currentModel.id ==
                                              condolencesTypeList[index].id
                                          ? AppColors.secondColor
                                          : null)),
                        ),
                      ),
                    ),
                separatorBuilder: (context, index) => const SizedBox(width: 5),
                itemCount: condolencesTypeList.length),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('مدة عرض الجنازة علي التطبيق 3 أيام',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 15),
                ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) =>
                        DeceasedWidget(status: [1, 2, 3][index]),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: 3)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
