import 'package:cerat/features/widgets/default_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animation_progress_bar/flutter_animation_progress_bar.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';

class PrayDescScreen extends StatefulWidget {
  const PrayDescScreen({super.key});

  @override
  State<PrayDescScreen> createState() => _PrayDescScreenState();
}

class _PrayDescScreenState extends State<PrayDescScreen> {
  final PageController _controller = PageController(initialPage: 0);
  late double currentBarValue;
  @override
  void initState() {
    super.initState();
    currentBarValue = (1 / 11) * 100;
  }

  void _scrollToIndex(int index, int isNext) {
    if (isNext == 0) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      setState(() {
        currentBarValue = ((index + 1) / 11) * 100;
      });
    } else {
      _controller.previousPage(
          duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      setState(() {
        currentBarValue = ((index - 1) / 11) * 100;
      });
    }
  }

  List images = [
    AppImages.funeralPrayer1,
    AppImages.funeralPrayer4,
    AppImages.funeralPrayer5,
    AppImages.funeralPrayer4,
    AppImages.funeralPrayer5,
    AppImages.funeralPrayer4,
    AppImages.funeralPrayer5,
    AppImages.funeralPrayer4,
    AppImages.funeralPrayer5,
    AppImages.funeralPrayer3,
    AppImages.funeralPrayer2
  ];
  List title(index) => [
        '( $index / 11 ) النية',
        '( $index / 11 ) التكبيرة الاولي',
        '( $index / 11 ) سورة الفاتحة',
        '( $index / 11 ) التكبيرة الثانية',
        '( $index / 11 ) الصلاة علي النبي ﷺ',
        '( $index / 11 ) التكبيرة الثالثة',
        '( $index / 11 ) الدعاء لمتوفي',
        '( $index / 11 ) التكبيرة الرابعة',
        '( $index / 11 ) الدعاء لنفس و للأمة',
        '( $index / 11 ) التسليم 1',
        '( $index / 11 ) التسليم 2 '
      ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(AppIcons.backSqu),
                ),
                SizedBox(
                  width: 190,
                  height: 5,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.identity()..scale(-1.0, 1.0),
                    child: FAProgressBar(
                      progressColor: AppColors.secondColor,
                      backgroundColor: AppColors.lightGray,
                      currentValue: currentBarValue,
                    ),
                  ),
                ),
                const SizedBox(),
              ],
            ),
          ),
          const SizedBox(height: 25),
          Expanded(
            child: PageView(
              scrollDirection: Axis.horizontal,
              controller: _controller,
              children: List.generate(
                title(0).length,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      Text(title(index + 1)[index],
                          style: Theme.of(context).textTheme.displaySmall),
                      const SizedBox(height: 25),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(images[index]),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (index != 0) {
                                    _scrollToIndex(index + 1, 1);
                                  }
                                },
                                child: nextPreviusArrows(
                                    icon: Icons.arrow_back_ios,
                                    enable: index != 0),
                              ),
                              GestureDetector(
                                  onTap: () {
                                    if (index != images.length - 1) {
                                      _scrollToIndex(index + 1, 0);
                                    }
                                  },
                                  child: nextPreviusArrows(
                                      icon: Icons.arrow_forward_ios,
                                      enable: index != images.length - 1))
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      Text(
                          'بعد أداء الوضوء، توجه نحو القبلة وقف بشكل مستقيم بحيث يكون هناك فجوة لا تقل عن أربعة أصابع بين قدميك و اجعل عينك في موضع السجود ، و تنوي الصلاة علي المتوفي .',
                          style: Theme.of(context).textTheme.headlineMedium),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: secondButton(
                            onTap: () {},
                            text: '',
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                      color: AppColors.secondColor
                                          .withOpacity(0.1),
                                      shape: BoxShape.circle),
                                  child: Image.asset(AppIcons.video),
                                ),
                                const SizedBox(width: 10),
                                Text('مشاهدة فيديو توضيحي ',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall!
                                        .copyWith(
                                            color: AppColors.secondColor)),
                              ],
                            )),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      )),
    );
  }

  Widget nextPreviusArrows({required IconData icon, bool enable = true}) =>
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            color: enable ? AppColors.secondColor.withOpacity(0.1) : null,
            shape: BoxShape.circle),
        child: Icon(icon,
            color: enable ? AppColors.secondColor : AppColors.border, size: 18),
      );
}
