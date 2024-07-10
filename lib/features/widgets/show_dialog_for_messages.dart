import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/colors.dart';

showMessageDialog({
  required BuildContext context,
  Widget? title,
  required String subTitle,
  required String confirmText,
  required String cancelText,
  required onConfirmPressed,
  required width,
}) {
  return showAdaptiveDialog(
      context: context,
      builder: (context) {
        return AlertDialog.adaptive(
          title: title,
          content: Text(
            subTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          actions: <Widget>[
            adaptiveAction(
              context: context,
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(cancelText,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: AppColors
                            .red, //AppColors.darkGrey.withOpacity(0.6),
                      )),
            ),
            adaptiveAction(
              context: context,
              onPressed: onConfirmPressed,
              child: Text(confirmText,
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium!
                      .copyWith(color: AppColors.darkGrey)),
            ),
          ],
        );
      });
}

Widget adaptiveAction(
    {required BuildContext context,
    required VoidCallback onPressed,
    required Widget child}) {
  final ThemeData theme = Theme.of(context);
  switch (theme.platform) {
    case TargetPlatform.android:
      return TextButton(onPressed: onPressed, child: child);
    case TargetPlatform.fuchsia:
    case TargetPlatform.linux:
    case TargetPlatform.windows:
      return TextButton(onPressed: onPressed, child: child);
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return CupertinoDialogAction(onPressed: onPressed, child: child);
  }
}

// buildSecurityDialog(context,
//     {required press, required passwordController, required formKey}) {
//   return showAdaptiveDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog.adaptive(
//           title: Text('enterPass'.tr),
//           icon: const Icon(
//             Icons.lock,
//             color: SmartColors.primaryColor,
//           ),
//           content: Form(
//             key: formKey,
//             child: CustomTextFeild(
//                 controller: passwordController,
//                 inputType: TextInputType.visiblePassword,
//                 isPassword: true,
//                 validate: (value) {
//                   if (value!.isEmpty) {
//                     return "passwordReq".tr;
//                   }
//                   return null;
//                 },
//                 title: '************',
//                 prefixIcon: Icons.lock_outline_rounded),
//           ),
//           actions: <Widget>[
//             adaptiveAction(
//               context: context,
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: Text('cancel'.tr,
//                   style: Theme.of(context)
//                       .textTheme
//                       .headlineSmall!
//                       .copyWith(color: SmartColors.primaryColor)),
//             ),
//             adaptiveAction(
//               context: context,
//               onPressed: press,
//               child: Text('enter'.tr,
//                   style: Theme.of(context)
//                       .textTheme
//                       .titleMedium!
//                       .copyWith(color: SmartColors.primaryColor)),
//             ),
//           ],
//         );
//       });
// }
