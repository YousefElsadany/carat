import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../general/general_screens/success_screen.dart';
import '../../widgets/default_button.dart';
import '../../widgets/show_dialog_for_messages.dart';

showRejectedDialog({required BuildContext context}) {
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: AlignmentDirectional.topStart,
            child: TextButton(
                onPressed: () {
                  context.back();
                  context.back();
                },
                child: Image.asset(AppIcons.close)),
          ),
          const SizedBox(height: 20),
          Image.asset(AppImages.error),
          const SizedBox(height: 15),
          Text('تم فرض عرض الجنازة',
              style: Theme.of(context).textTheme.displayMedium),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildReasonChip('المعاد المحدد لجنازة غير مناسب'),
              _buildReasonChip('بيانات المتوفي غير واضحة'),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                secondButton(
                    onTap: () {
                      showCeratDialog(
                        context: context,
                        title: 'هل أنت متأكد ؟',
                        subTitle: 'لن تتمكن من التراجع عن هذا',
                        confirmText: 'نعم ، أحذف',
                        cancelText: 'إلغاء',
                        onConfirmPressed: () {
                          context.back();
                          Navigator.of(context)
                              .pushNamed(AppRouterNames.successScreen,
                                  arguments: SuccessScreen(
                                    text: 'تم مسح صلاة الجنازة',
                                    onFinishDelay: (p0) {
                                      context.goToClearStack(
                                          AppRouterNames.mainScreen);
                                    },
                                  ));
                        },
                      );
                    },
                    color: AppColors.red,
                    text: '',
                    width: context.screenWidth(context) / 3.1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.delete, color: AppColors.red),
                        const SizedBox(width: 10),
                        Text('مسح الطلب',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: AppColors.red)),
                      ],
                    )),
                DefaultButton(
                    onTap: () {
                      context.goTo(AppRouterNames.addedSuccessScreen);
                    },
                    text: '',
                    width: context.screenWidth(context) / 3.1,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.replay_outlined,
                            color: AppColors.white),
                        const SizedBox(width: 10),
                        Text('إعادة الطلب',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall!
                                .copyWith(color: AppColors.white)),
                      ],
                    )),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildReasonChip(String label) {
  return Container(
    padding: const EdgeInsets.all(8),
    color: Colors.green[50],
    child:
        Text(label, style: const TextStyle(color: Colors.black, fontSize: 10)),
  );
}
