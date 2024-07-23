import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../../core/constants/themes.dart';
import '../../core/models/id_name_model.dart';
import 'default_button.dart';
import 'default_text_field.dart';

class BottomSelectionView extends StatelessWidget {
  BottomSelectionView({
    super.key,
    required this.listItemTitle,
    // required this.index,
    this.enableSearch,
    required this.data,
  });

  // final int index;
  final bool? enableSearch;
  final String listItemTitle;

  final List<IdNameModel> data;

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 700.h,
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 86.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(
                    Icons.cancel_outlined,
                    size: 30.h,
                  ),
                ),
                SizedBox(
                  width: 12.w,
                ),
                Text(
                  listItemTitle,
                  style:
                      AppTextStyle.textStyleMedium(fontSize: AppFontSize.s16),
                ),
              ],
            ),
          ),
          if (enableSearch ?? true)
            DefaultTextField(
              controller: _searchController,
              border: Border.all(color: AppColors.lightDarkGrey),
              prefix: const Icon(
                Icons.search,
              ),
              borderColor: AppColors.lightDarkGrey,
              hintText: "ابحث عن $listItemTitle",
            ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: List.generate(
                  data.length,
                  (index) => DefaultButton(
                    text: "",
                    radius: 0,
                    height: 84.h,
                    padding: EdgeInsets.only(
                        top: index == 0 ? 0 : 24.h, bottom: 24.h),
                    buttonColor: AppColors.transparent,
                    isGradient: false,
                    boxShadow: const [],
                    border: const Border(
                        bottom: BorderSide(color: AppColors.lightGray)),
                    onTap: () {
                      Navigator.pop(context, data[index]);
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 36.h,
                          width: 36.h,
                          margin: EdgeInsets.only(left: 12.w),
                          decoration: BoxDecoration(
                              color: AppColors.lightBlue,
                              borderRadius: BorderRadius.circular(10)),
                          child: Image.asset(AppIcons.location),
                        ),
                        Text(
                          data[index].name ?? '',
                          style: AppTextStyle.textStyleMedium(
                              fontSize: AppFontSize.s14),
                        ),
                        const Spacer(),
                        if (data[index].value != null)
                          Text(
                            '${data[index].value} أيام',
                            style: AppTextStyle.textStyleMedium(
                                fontSize: AppFontSize.s16),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
