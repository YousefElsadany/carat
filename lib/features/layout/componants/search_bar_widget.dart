import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../widgets/bottom_sheet/custom_bottom_sheet.dart';
import 'filter_widget.dart';

// ignore: must_be_immutable
class SearchBarWidget extends StatefulWidget {
  bool isSwitch;
  SearchBarWidget({super.key, required this.isSwitch});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text('ادخل اسم ${!widget.isSwitch ? "المسجد" : 'المتوفي'}',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge!
                  .copyWith(color: AppColors.lightTexts)),
          const Spacer(),
          Container(color: AppColors.border, width: 1, height: 35),
          InkWell(
            onTap: () {
              customBottomSheet(context,
                  child: FilterWidget(isSwitch: widget.isSwitch),
                  title: 'التصفية');
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Image.asset(AppIcons.filter),
            ),
          ),
        ],
      ),
    );
  }
}
