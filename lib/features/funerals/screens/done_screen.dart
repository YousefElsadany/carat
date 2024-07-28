import 'package:cerat/core/constants/colors.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DoneScreen extends StatefulWidget {
  const DoneScreen({super.key});

  @override
  State<DoneScreen> createState() => _DoneScreenState();
}

class _DoneScreenState extends State<DoneScreen> with TickerProviderStateMixin{
late  AnimationController _controller;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(width: 195,height: 195,
              AppImages.hands,
              controller: _controller,
              onLoaded: (composition) {
                _controller
                  ..duration = composition.duration
                  ..forward().whenComplete(() =>context.back());
              },
            ),
            Text('جزاكم الله خيراً',
                  style: Theme.of(context).textTheme.displaySmall),
            Text('و لا يريكم الله مكروهاً في عزيزاً لديكم',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(color: AppColors.darkGrey)),
          ],
        ),
      ),
    );
  }
}
