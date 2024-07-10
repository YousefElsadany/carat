import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../core/constants/colors.dart';

class AppLoading {
  showLoading(BuildContext context, String text) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Dialog(
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: customDialog(context, text),
          );
        });
  }

  hideLoading(BuildContext context) {
    Navigator.pop(context);
  }

  customDialog(BuildContext context, String text) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const CircularProgressIndicator(
                strokeWidth: 5,
                valueColor: AlwaysStoppedAnimation(AppColors.primaryColor),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 20),
              ),
              Text(
                text,
                style: const TextStyle(
                    color: AppColors.primaryColor, fontWeight: FontWeight.w600),
              )
            ],
          ),
        ),
      ),
    );
  }
}
