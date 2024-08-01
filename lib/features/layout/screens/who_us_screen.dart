import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';
import '../../rules/componants/rulings_list_tile.dart';

class WhoUsScreen extends StatefulWidget {
  const WhoUsScreen({super.key});

  @override
  State<WhoUsScreen> createState() => _WhoUsScreenState();
}

class _WhoUsScreenState extends State<WhoUsScreen> {final List<String> titles = [
    'تعرف علينا',
    'مشاركة التطبيق',
    'سياسة الخصوصية'
  ];
  final List<String> routs = [
    '',
    AppRouterNames.shareAppScreen,
    ''
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topStart,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Image.asset(AppIcons.backSqu),
              ),
            ),
            const SizedBox(height: 25),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: titles.length,
              itemBuilder: (context, index) {
                return RulingsListTile(
                    title: titles[index], route: routs[index]);
              },
            ),
          ],
        ),
      )),
    );
  }
}