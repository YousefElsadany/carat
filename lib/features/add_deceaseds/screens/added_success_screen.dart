import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../funerals/screens/deceased_details_screen.dart';
import '../../general/general_screens/success_screen.dart';
import '../../widgets/show_dialog_for_messages.dart';

class AddedSuccessScreen extends StatefulWidget {
  const AddedSuccessScreen({super.key});

  @override
  State<AddedSuccessScreen> createState() => _AddedSuccessScreenState();
}

class _AddedSuccessScreenState extends State<AddedSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        onBackPressed: () {
          context.back();
          context.back();
        },
      ),
      body: Center(
        child: SizedBox(
          width: context.screenWidth(context) / 1.5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(AppImages.success),
              const SizedBox(height: 25),
              Text(
                  'تم إضافة صلاة الجنازة بنجاح ، توضيحاً بأن مدة عرض الجنازة علي التطبيق 3 أيام',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 25),
              secondButton(
                  onTap: () {
                    context.goTo(AppRouterNames.deceasedDetailsScreen,
                        args: const DeceasedDetailsScreen(
                            status: 2, isOwner: true));
                  },
                  text: 'عرض صلاة الجنازة'),
              const SizedBox(height: 15),
              TextButton(
                  onPressed: () {
                    showCeratDialog(
                      context: context,
                      title: 'هل أنت متأكد ؟',
                      subTitle: 'لن تتمكن من التراجع عن هذا',
                      confirmText: 'نعم ، أحذف',
                      cancelText: 'إلغاء',
                      onConfirmPressed: () {
                        context.back();
                        Navigator.of(context).pushNamed(
                            AppRouterNames.successScreen,
                            arguments: SuccessScreen(
                              text: 'تم مسح صلاة الجنازة',
                              onFinishDelay: (p0) {
                                context
                                    .goToClearStack(AppRouterNames.mainScreen);
                              },
                            ));
                      },
                    );
                  },
                  child: Text('مسح صلاة الجنازة',
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium!
                          .copyWith(color: AppColors.red))),
            ],
          ),
        ),
      ),
    );
  }
}
