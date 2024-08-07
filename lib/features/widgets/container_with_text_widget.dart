import 'package:cerat/core/constants/const_methods.dart';
import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';
import '../add_deceaseds/componants/men_women_details.dart';

Widget condolencesType(BuildContext context,
        {required CondolencesTypeModel model, bool enable = false}) =>
    Container(
      width: context.screenWidth(context) / 3.5,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: enable
            ? AppColors.secondColor.withOpacity(0.1)
            : AppColors.lightGray,
        border: Border.all(
            color: enable ? AppColors.secondColor : AppColors.border),
      ),
      child: Center(
        child: Text(model.title,
            style: Theme.of(context)
                .textTheme
                .titleMedium!
                .copyWith(color: enable ? AppColors.secondColor : null)),
      ),
    );
