import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../screens/views/date_time_view.dart';

class CustomDateSelector extends StatefulWidget {
  final List<DateOption> options;
  final Function(String) onSelected;

  const CustomDateSelector(
      {super.key, required this.options, required this.onSelected});

  @override
  State<CustomDateSelector> createState() => _CustomDateSelectorState();
}

class _CustomDateSelectorState extends State<CustomDateSelector> {
  String _selectedId = '';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widget.options.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedId == widget.options[index].id;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedId = widget.options[index].id;
                });
                widget.onSelected(widget.options[index].id);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 16.0, horizontal: 20.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color:
                        isSelected ? AppColors.secondColor : AppColors.border,
                  ),
                ),
                child: Row(
                  children: [
                    if (widget.options[index].icon.isNotEmpty)
                      Image.asset(widget.options[index].icon,
                          color: isSelected
                              ? AppColors.secondColor
                              : AppColors.lightTexts),
                    const SizedBox(width: 10),
                    Text(widget.options[index].text,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(
                                color: isSelected
                                    ? AppColors.secondColor
                                    : AppColors.lightTexts)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      // Column(
      //   mainAxisAlignment: MainAxisAlignment.center,
      //   children: widget.options.map((option) {
      //     bool isSelected = _selectedId == option.id;
      //     return Padding(
      //       padding: const EdgeInsets.only(bottom: 12.0),
      //       child: InkWell(
      //         onTap: () {
      //           setState(() {
      //             _selectedId = option.id;
      //           });
      //           widget.onSelected(option.id);
      //         },
      //         child: Container(
      //           padding: const EdgeInsets.symmetric(
      //               vertical: 16.0, horizontal: 20.0),
      //           decoration: BoxDecoration(
      //             borderRadius: BorderRadius.circular(8.0),
      //             border: Border.all(
      //               color:
      //                   isSelected ? AppColors.secondColor : AppColors.border,
      //             ),
      //           ),
      //           child: Row(
      //             children: [
      //               if (option.icon.isNotEmpty)
      //                 Image.asset(option.icon,
      //                     color: isSelected
      //                         ? AppColors.secondColor
      //                         : AppColors.lightTexts),
      //               const SizedBox(width: 10),
      //               Text(option.text,
      //                   style: Theme.of(context)
      //                       .textTheme
      //                       .titleMedium!
      //                       .copyWith(
      //                           color: isSelected
      //                               ? AppColors.secondColor
      //                               : AppColors.lightTexts)),
      //             ],
      //           ),
      //         ),
      //       ),
      //     );
      //   }).toList(),
      // ),
    );
  }
}
