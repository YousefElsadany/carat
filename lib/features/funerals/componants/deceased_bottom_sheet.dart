import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../widgets/default_button.dart';

class DeceasedBottomSheet extends StatefulWidget {
  const DeceasedBottomSheet({super.key});

  @override
  State<DeceasedBottomSheet> createState() => _DeceasedBottomSheetState();
}

class _DeceasedBottomSheetState extends State<DeceasedBottomSheet> {
  String? _selectedValue = '1';
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                icon: Image.asset(AppIcons.close),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              Text('تقديم التعذية ل ',
                  style: Theme.of(context).textTheme.titleMedium),
              Text('مريم أحمد السليمان',
                  style: Theme.of(context).textTheme.displaySmall),
            ],
          ),
        ),
        Card(
          color: Colors.grey.shade200,
          child: Container(
              height: 0.5,
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 1.1,
                    blurRadius: 2)
              ])),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              customRadioTile(
                'انا لله و انا اليه راجعون',
                '1',
              ),
              customRadioTile(
                'أعظم الله أجركم،وأحسن عزاءكم ، وغفر لميتكم',
                '2',
              ),
              const SizedBox(height: 80),
              DefaultButton(
                  onTap: () {
                    context.back();
                    context.goTo(AppRouterNames.doneScreen);
                  },
                  text: 'تقديم التعذية'),
            ],
          ),
        )
      ],
    );
  }

  Widget customRadioTile(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(
          color: _selectedValue == value
              ? AppColors.secondColor
              : AppColors.border,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: RadioListTile<String>(
        title: Text(title, style: Theme.of(context).textTheme.headlineMedium),
        value: value,
        groupValue: _selectedValue,
        onChanged: (String? newValue) {
          setState(() {
            _selectedValue = newValue;
          });
        },
        activeColor: AppColors.secondColor,
      ),
    );
  }
}
