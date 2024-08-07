import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/colors.dart';

class ChangeViewArrowWidget extends StatelessWidget {
  const ChangeViewArrowWidget({
    super.key,
    required this.pageIndex,
    required this.isBack,
    required this.viewsCount,
    this.size,
  });
  final int pageIndex;
  final int viewsCount;
  final bool isBack;
  final double? size;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: size ?? 30.h,
      width: size ?? 30.h,
      margin:
          EdgeInsets.only(left: isBack ? 12.w : 0, right: isBack ? 0 : 12.w),
      decoration: BoxDecoration(
        color: (isBack ? (pageIndex > 0) : (pageIndex < (viewsCount - 1)))
            ? AppColors.secondColor
            : AppColors.lightGray,
        shape: BoxShape.circle,
      ),
      child: Icon(
        isBack
            ? Icons.arrow_back_ios_new_rounded
            : Icons.arrow_forward_ios_rounded,
        size: 12,
        color: AppColors.white,
      ),
    );
  }
}
