import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/themes.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/constants/strings.dart';
import '../../../core/global_bloc/internet_cubit/internet_cubit.dart';
import '../../widgets/default_button.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<InternetCubit, InternetState>(
      listener: (context, state) {
        if (state == InternetState.connected) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("تم الإتصال بالإنترنت مجددا"),
              backgroundColor: AppColors.green,
            ),
          );
        }
      },
      child: PopScope(
        canPop: false,
        child: Scaffold(
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppImages.wifi),
                Text(
                  "عفواً ، لا يجد إتصال بالإنترنت ",
                  textAlign: TextAlign.center,
                  style:
                      AppTextStyle.textStyleSemiBold(fontSize: AppFontSize.s16),
                ),
                SizedBox(
                  height: 36.h,
                ),
                DefaultButton(
                  text: "إعادة التحميل",
                  border: Border.all(color: AppColors.primaryColor),
                  margin: EdgeInsets.symmetric(horizontal: 70.w),
                  buttonColor: AppColors.transparent,
                  boxShadow: const [],
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("عفواً ، لا يجد إتصال بالإنترنت "),
                        backgroundColor: AppColors.red,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
