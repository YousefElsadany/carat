import 'package:cerat/core/constants/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SuccessScreen extends StatefulWidget {
  final String text;
  final Function(dynamic) onFinishDelay;
  const SuccessScreen(
      {super.key, required this.text, required this.onFinishDelay});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2)).then(widget.onFinishDelay);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppImages.success),
            const SizedBox(height: 25),
            Text(widget.text, style: Theme.of(context).textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}
