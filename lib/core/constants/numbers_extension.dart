// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

extension NumberExtension on num {
  double get pxToDp =>
      this /
      MediaQueryData.fromView(
        WidgetsBinding.instance.window,
      ).devicePixelRatio;
}
