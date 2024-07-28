import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

class RulingsListTile extends StatelessWidget {
  final String title;
  final String route;
  const RulingsListTile({super.key, required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
        title: Text(title, style: Theme.of(context).textTheme.titleSmall),
        onTap: () {
          context.goTo(route);
        },
      ),
    );
  }
}
