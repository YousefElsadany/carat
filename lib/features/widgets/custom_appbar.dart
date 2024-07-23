import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';

AppBar customAppBar(BuildContext context, {bool isTitle = false}) => AppBar(
      title: isTitle ? Image.asset(AppImages.appbarImage) : null,
      centerTitle: true,
      leading: IconButton(
          onPressed: () {
            context.back();
          },
          icon: Image.asset(AppIcons.backSqu)),
    );
