import 'package:cerat/features/rules/componants/rulings_list_tile.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/strings.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: const Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            RulingsListTile(title: 'تواصل معنا', route: AppRouterNames.contactScreen),
            RulingsListTile(title: 'الأسئلة الأكثر شيوعاً', route: ''),
          ],
        ),
      ),
    );
  }
}