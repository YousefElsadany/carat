import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/colors.dart';
import '../../componants/custom_date_selector.dart';
import '../add_funerals_screen.dart';

class DateOption {
  final String id;
  final String text;
  final String icon;

  DateOption({required this.id, required this.text, required this.icon});
}

class DateTimeView extends StatefulWidget {
  const DateTimeView({super.key});

  @override
  State<DateTimeView> createState() => _DateTimeViewState();
}

class _DateTimeViewState extends State<DateTimeView> {
  bool isSwitch = false;
  int selectedDayIndex = 0;
  int selectedHourIndex = 0;
  int selectedMinuteIndex = 0;
  int selectedPeriodIndex = 0;

  final List<String> days = ['اليوم', 'غداً'];
  final List<String> hours =
      List.generate(12, (index) => (index + 1).toString().padLeft(2, '0'));
  final List<String> minutes =
      List.generate(60, (index) => index.toString().padLeft(2, '0'));
  final List<String> periods = ['صباحًا', 'مساءً'];
  String _formatDateTime() {
    // String day = days[selectedDayIndex];
    String hour = hours[selectedHourIndex];
    String minute = minutes[selectedMinuteIndex];
    String period = periods[selectedPeriodIndex];
    return "$minute : $hour $period";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          children: [
            Text(viewsLabel[1],
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(color: AppColors.lightTexts)),
            const SizedBox(height: 15),
            Text('تحديد التاريخ',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 15),
            CustomDateSelector(
              options: [
                DateOption(id: '1', text: 'اليوم ( 21 شوال 1445 )', icon: ''),
                DateOption(id: '2', text: 'غداً ( 22 شوال 1445 )', icon: ''),
              ],
              onSelected: (p0) {},
            ),
            const SizedBox(height: 15),
            Text('قم بإختيار موعد',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                secondButton(
                  onTap: () {
                    setState(() {
                      isSwitch = !isSwitch;
                    });
                  },
                  text: '',
                  width: context.screenWidth(context) / 2.4,
                  color: !isSwitch ? AppColors.secondColor : AppColors.border,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppIcons.prayTimes,
                          color: !isSwitch
                              ? AppColors.secondColor
                              : AppColors.lightTexts),
                      const SizedBox(width: 10),
                      Text('بمواعيد الصلاة',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(
                                  color: !isSwitch
                                      ? AppColors.secondColor
                                      : AppColors.lightTexts)),
                    ],
                  ),
                ),
                secondButton(
                  onTap: () {
                    setState(() {
                      isSwitch = !isSwitch;
                    });
                  },
                  text: '',
                  width: context.screenWidth(context) / 2.4,
                  color: isSwitch ? AppColors.secondColor : AppColors.border,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(AppIcons.time,
                          color: isSwitch
                              ? AppColors.secondColor
                              : AppColors.lightTexts),
                      const SizedBox(width: 10),
                      Text('بالوقت',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(
                                  color: isSwitch
                                      ? AppColors.secondColor
                                      : AppColors.lightTexts)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Text('قم بإختيار موعد',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 15),
            if (!isSwitch)
              CustomDateSelector(
                options: [
                  DateOption(
                      id: '1', text: 'عقب صلاة الفجر', icon: AppIcons.fajr1),
                  DateOption(
                      id: '2', text: "عقب صلاة الظهر", icon: AppIcons.duhr1),
                  DateOption(
                      id: '3', text: "عقب صلاة العصر", icon: AppIcons.asr1),
                  DateOption(
                      id: '4',
                      text: "عقب صلاة المغرب",
                      icon: AppIcons.maghrab1),
                  DateOption(
                      id: '5', text: "عقب صلاة العشاء", icon: AppIcons.ishaa1),
                ],
                onSelected: (p0) {},
              )
            else
              Container(
                height: MediaQuery.of(context).copyWith().size.height / 3,
                color: Colors.white,
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      decoration: const BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(6),
                              topRight: Radius.circular(6))),
                      child: Center(
                        child: Text(
                          _formatDateTime(),
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(color: AppColors.white),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                            color: AppColors.lightGray,
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(6),
                                bottomRight: Radius.circular(6))),
                        child: Row(
                          children: [
                            Expanded(
                              child: CupertinoPicker(
                                itemExtent: 32.0,
                                onSelectedItemChanged: (int index) {
                                  setState(() {
                                    selectedDayIndex = index;
                                  });
                                },
                                children: days
                                    .map((day) => Center(
                                        child: Text(day,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium)))
                                    .toList(),
                              ),
                            ),
                            Expanded(
                              child: CupertinoPicker(
                                itemExtent: 32.0,
                                onSelectedItemChanged: (int index) {
                                  setState(() {
                                    selectedMinuteIndex = index;
                                  });
                                },
                                children: minutes
                                    .map((minute) => Center(
                                        child: Text(minute,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium)))
                                    .toList(),
                              ),
                            ),
                            Expanded(
                              child: CupertinoPicker(
                                itemExtent: 32.0,
                                onSelectedItemChanged: (int index) {
                                  setState(() {
                                    selectedHourIndex = index;
                                  });
                                },
                                children: hours
                                    .map((hour) => Center(
                                        child: Text(hour,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium)))
                                    .toList(),
                              ),
                            ),
                            Expanded(
                              child: CupertinoPicker(
                                itemExtent: 32.0,
                                onSelectedItemChanged: (int index) {
                                  setState(() {
                                    selectedPeriodIndex = index;
                                  });
                                },
                                children: periods
                                    .map((period) => Center(
                                        child: Text(period,
                                            style: Theme.of(context)
                                                .textTheme
                                                .displayMedium)))
                                    .toList(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
