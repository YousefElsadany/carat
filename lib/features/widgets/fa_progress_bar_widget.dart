import 'package:flutter/material.dart';
import 'package:flutter_animation_progress_bar/flutter_animation_progress_bar.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/strings.dart';

// ignore: must_be_immutable
class FaProgressBarWidget extends StatefulWidget {
  double currentBarValue;
  FaProgressBarWidget({super.key, required this.currentBarValue});

  @override
  State<FaProgressBarWidget> createState() => _FaProgressBarWidgetState();
}

class _FaProgressBarWidgetState extends State<FaProgressBarWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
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
                progressColor: AppColors.primaryColor,
                backgroundColor: AppColors.lightGray,
                currentValue: widget.currentBarValue,
              ),
            ),
          ),
          const SizedBox(),
        ],
      ),
    );
  }
}
