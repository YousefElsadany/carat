import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/models/pray_model.dart';

class PrayListWidget extends StatefulWidget {
  const PrayListWidget({super.key});

  @override
  State<PrayListWidget> createState() => _PrayListWidgetState();
}

class _PrayListWidgetState extends State<PrayListWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 20, bottom: 20),
      child: SizedBox(
        height: 45,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: prayList[index].prayState == PrayState.now
                  ? AppColors.secondColor.withOpacity(0.1)
                  : null,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                  color: prayList[index].prayState == PrayState.before
                      ? AppColors.border
                      : AppColors.secondColor,
                  width: 0.5),
            ),
            child: Row(
              children: [
                Image.asset(
                  prayList[index].prayState == PrayState.before
                      ? prayList[index].icon1
                      : prayList[index].icon,
                ),
                const SizedBox(width: 5),
                Text(
                  prayList[index].text,
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: prayList[index].prayState == PrayState.before
                            ? AppColors.lightTexts
                            : AppColors.secondColor,
                      ),
                ),
              ],
            ),
          ),
          separatorBuilder: (context, index) => const SizedBox(width: 5),
          itemCount: 6,
        ),
      ),
    );
  }
}
