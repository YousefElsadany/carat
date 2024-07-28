import 'package:flutter/material.dart';

import '../../../../core/constants/strings.dart';
import '../../../rules/componants/rulings_list_tile.dart';

class RulingsView extends StatefulWidget {
  const RulingsView({super.key});

  @override
  State<RulingsView> createState() => _RulingsViewState();
}

class _RulingsViewState extends State<RulingsView> {
  final List<String> titles = [
    'صفة صلاة الجنازة',
    'أحكام الجنائز',
    'الرعاة',
    'مغاسل الموتى'
  ];
  final List<String> routs = [
    AppRouterNames.prayDescScreen,
    AppRouterNames.funeralRulingsScreen,
    '',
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
