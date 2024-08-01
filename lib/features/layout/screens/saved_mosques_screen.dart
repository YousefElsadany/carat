import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SavedMosquesScreen extends StatelessWidget {
  const SavedMosquesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
                onTap: () {
                  context.goTo(AppRouterNames.mainScreen,args: 2);
                },
                child: Lottie.asset(AppImages.plus,
                    width: 120, height: 120, fit: BoxFit.cover)),
            Text('لا يوجد مساجد محفوظة في الوقت الحالي',
                style: Theme.of(context).textTheme.titleSmall),
            Text('يمكنك اضافة مسجد بالضغط علي زر الاضافة',
                style: Theme.of(context).textTheme.displaySmall),
          ],
        ),
      ),
      // ListView.separated(
      //     padding: const EdgeInsets.all(20),
      //     itemBuilder: (context, index) => Container(
      //           padding:
      //               const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      //           decoration: BoxDecoration(
      //               color: AppColors.white,
      //               border: Border.all(color: AppColors.border),
      //               borderRadius: BorderRadius.circular(6)),
      //           child: Row(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: [
      //               Expanded(
      //                 flex: 2,
      //                 child: GestureDetector(
      //                   onTap: () {
      //                     showDialog(
      //                       context: context,
      //                       builder: (BuildContext context) {
      //                         return const Dialog(child: ImageDialog());
      //                       },
      //                     );
      //                   },
      //                   child: const CircleAvatar(
      //                     radius: 22,
      //                     backgroundImage: NetworkImage(
      //                         'https://ig.ft.com/china-mosques/assets/static/desktop-0.6327ed05.jpg'),
      //                   ),
      //                 ),
      //               ),
      //               const SizedBox(width: 15),
      //               Expanded(
      //                 flex: 8,
      //                 child: Column(
      //                   crossAxisAlignment: CrossAxisAlignment.start,
      //                   children: [
      //                     Text('مسجد الفاروق',
      //                         style: Theme.of(context)
      //                             .textTheme
      //                             .headlineSmall!
      //                             .copyWith(color: AppColors.darkGrey)),
      //                     Row(
      //                       children: [
      //                         const Icon(Icons.location_on_outlined,
      //                             color: AppColors.lightTexts, size: 14),
      //                         Text('الرياض ، حافة',
      //                             style: Theme.of(context)
      //                                 .textTheme
      //                                 .bodySmall!
      //                                 .copyWith(color: AppColors.lightTexts)),
      //                       ],
      //                     ),
      //                   ],
      //                 ),
      //               ),
      //               Expanded(
      //                 flex: 3,
      //                 child: Row(
      //                   children: [
      //                     Image.asset(AppIcons.check),
      //                     SizedBox(width: 5),
      //                     Text('متابع',
      //                         textAlign: TextAlign.left,
      //                         style: Theme.of(context)
      //                             .textTheme
      //                             .displaySmall!
      //                             .copyWith(color: AppColors.secondColor)),
      //                   ],
      //                 ),
      //               ),
      //             ],
      //           ),
      //         ),
      //     separatorBuilder: (context, index) => const SizedBox(height: 10),
      //     itemCount: 3),
    );
  }
}
