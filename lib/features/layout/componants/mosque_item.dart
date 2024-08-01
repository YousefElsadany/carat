import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import 'image_dialog.dart';

class MosqueItem extends StatelessWidget {
  const MosqueItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6)),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const Dialog(child: ImageDialog());
                      },
                    );
                  },
                  child: const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                        'https://ig.ft.com/china-mosques/assets/static/desktop-0.6327ed05.jpg'),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('مسجد الفاروق',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(color: AppColors.darkGrey)),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: AppColors.lightTexts, size: 14),
                        Text('الرياض ، حافة',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall!
                                .copyWith(color: AppColors.lightTexts)),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 3,
                child: Text('+ متابعة',
                    textAlign: TextAlign.left,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .copyWith(color: AppColors.secondColor)),
              ),
            ],
          ),
          const Divider(color: AppColors.border, height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('عدد الوفيات : 6 ',
                  style: Theme.of(context).textTheme.titleSmall),
              Container(
                color: AppColors.secondColor.withOpacity(0.18),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    Text('التوقيت :',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: AppColors.lightTexts)),
                    const SizedBox(width: 5),
                    Text('صلاة الظهر',
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
