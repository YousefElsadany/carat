import 'package:cerat/core/constants/const_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/colors.dart';
import '../../../core/models/id_name_model.dart';
import '../../widgets/app_text_field_widget.dart';
import '../../widgets/default_button.dart';

class FilterWidget extends StatefulWidget {
  const FilterWidget({super.key});

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  TextEditingController cityController = TextEditingController();
  TextEditingController regionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: AppTextFieldWidget(
              textEditingController: cityController,
              title: 'المدينة',
              suffix: 1,
              hintText: 'اختر المدينة',
              loading: false,
              keyboardType: TextInputType.text,
              bottomSheetOnTapItem: (value) {
                cityController.text = value.name ?? '';
                setState(() {});
              },
              bottomSheetData: [
                IdNameModel(
                  id: 1,
                  name: 'الرياض',
                ),
              ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: AppTextFieldWidget(
              textEditingController: regionController,
              title: 'المنطقة',
              suffix: 1,
              hintText: 'اختر المنطقة',
              loading: false,
              keyboardType: TextInputType.text,
              bottomSheetOnTapItem: (value) {
                regionController.text = value.name ?? '';
                setState(() {});
              },
              bottomSheetData: [
                IdNameModel(
                  id: 1,
                  name: 'الدلم',
                ),
                IdNameModel(
                  id: 2,
                  name: "الزلفي",
                ),
                IdNameModel(
                  id: 3,
                  name: "السيح",
                ),
                IdNameModel(
                  id: 4,
                  name: "تبوك",
                ),
              ]),
        ),
        const Divider(color: AppColors.border),
        Container(
          width: double.infinity,
          color: AppColors.white,
          padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DefaultButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  text: 'تطبيق التصفية',
                  width: context.screenWidth(context) / 2.3),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('مسح الكل',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .copyWith(color: AppColors.secondColor)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
