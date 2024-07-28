import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';
import '../componants/rulings_list_tile.dart';

class FuneralRulingsScreen extends StatefulWidget {
  const FuneralRulingsScreen({super.key});

  @override
  State<FuneralRulingsScreen> createState() => _FuneralRulingsScreenState();
}

class _FuneralRulingsScreenState extends State<FuneralRulingsScreen> {
  final List<String> titles = [
    'تغسيل المتوفي و تكفينه و دفنه',
    'أحكام التعزية',
    'ما يصل للميت من الأعمال',
    'أحكام الوصية'
  ];
  final List<String> routs = [AppRouterNames.prayDescScreen, '', '', ''];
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