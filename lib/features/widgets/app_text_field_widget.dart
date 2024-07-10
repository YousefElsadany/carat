import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/const_methods.dart';
import '../../core/constants/themes.dart';
import '../../core/models/id_name_model.dart';
import 'bottom_selection_view.dart';
import 'default_text_field.dart';

class AppTextFieldWidget extends StatefulWidget {
  const AppTextFieldWidget({
    super.key,
    required this.textEditingController,
    required this.title,
    this.hintText,
    this.suffix,
    this.suffixIcon,
    this.suffixIconPressed,
    this.onTap,
    this.loading,
    this.maxLines,
    this.content,
    this.keyboardType,
    this.onTapCalender,
    this.readOnly,
    this.onChanged,
    this.bottomSheetEnableSearch,
    this.bottomSheetData,
    this.bottomSheetOnTapItem,
    this.hasError,
    this.validator,
    this.onTapCount,
    this.prefixIcon,
  });

  final TextEditingController textEditingController;
  final String? Function(String?)? validator;

  final String title;
  final String? hintText;

  /// suffix==0 : no suffix, suffix==1 : bottom arrow,
  /// suffix==2 : arrow up down, suffix==3 : calender,
  /// suffix==4 : obscure,suffix==5: custom icon (default is location icon),

  final int? suffix;
  final Widget? suffixIcon;
  final Function()? suffixIconPressed;
  final void Function()? onTap;
  final void Function(String value)? onTapCount;
  final void Function(String value)? onChanged;
  final void Function(DateTime? value)? onTapCalender;
  final bool? loading;
  final bool? readOnly;
  final int? maxLines;
  final Widget? content;
  final Widget? prefixIcon;
  final TextInputType? keyboardType;
  final bool? bottomSheetEnableSearch;
  final List<IdNameModel>? bottomSheetData;
  final void Function(IdNameModel selectionModel)? bottomSheetOnTapItem;
  final bool? hasError;

  @override
  State<AppTextFieldWidget> createState() => _AppTextFieldWidgetState();
}

class _AppTextFieldWidgetState extends State<AppTextFieldWidget> {
  bool visible = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: AppTextStyle.textStyleRegular(fontSize: AppFontSize.s14),
        ),
        SizedBox(
          height: 13.h,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.content ??
                DefaultTextField(
                  controller: widget.textEditingController!,
                  hintText: widget.hintText ?? "",
                  readOnly: widget.readOnly ??
                      widget.suffix == 1 ||
                          widget.suffix == 3 ||
                          widget.suffix == 5,
                  validator: widget.validator,
                  onTap: widget.suffix != 1
                      ? widget.onTap
                      : () {
                          if (widget.loading == false &&
                              widget.bottomSheetData != null &&
                              widget.bottomSheetData!.isNotEmpty) {
                            showModalBottomSheet(
                              context: context,
                              constraints: BoxConstraints(maxHeight: 750.h),
                              isScrollControlled: true,
                              builder: (context) => BottomSelectionView(
                                listItemTitle: widget.title,
                                enableSearch: widget.bottomSheetEnableSearch,
                                data: widget.bottomSheetData ?? [],
                              ),
                            ).then((value) {
                              logSuccess("msggggggg: $value");
                              if (value != null) {
                                widget.bottomSheetOnTapItem!(value);
                              }
                            });
                          }
                        },
                  maxLines: widget.maxLines,
                  keyboardType: widget.keyboardType,
                  obscureText: widget.suffix == 4 ? !visible : null,
                  onChanged: widget.onChanged ??
                      (v) {
                        setState(() {});
                      },
                  prefix: (widget.loading ?? false)
                      ? const Center(child: CircularProgressIndicator())
                      : widget.prefixIcon,
                  suffix: widget.suffix == 0
                      ? null
                      : widget.suffix == 1
                          ? const Icon(
                              Icons.expand_more_rounded,
                              color: AppColors.darkGrey,
                            )
                          : widget.suffix == 2
                              ? Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (widget.textEditingController!.text
                                            .isEmpty) {
                                          widget.textEditingController!.text =
                                              "1";
                                        } else {
                                          int plusValue = int.parse(widget
                                              .textEditingController!.text);
                                          plusValue++;
                                          widget.textEditingController!.text =
                                              "$plusValue";
                                          setState(() {});
                                          if (widget.onTapCount != null) {
                                            widget.onTapCount!(widget
                                                .textEditingController!.text);
                                          }
                                        }
                                      },
                                      child: Container(
                                        height: 25.h,
                                        width: 50.h,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10),
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.expand_less_rounded,
                                          color: AppColors.darkGrey,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        int minusValue = int.parse(
                                            widget.textEditingController!.text);
                                        if (minusValue > 1) {
                                          minusValue--;
                                          widget.textEditingController!.text =
                                              "$minusValue";
                                          setState(() {});
                                          if (widget.onTapCount != null) {
                                            widget.onTapCount!(widget
                                                .textEditingController!.text);
                                          }
                                        }
                                      },
                                      child: Container(
                                        height: 25.h,
                                        width: 50.h,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10),
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.expand_more_rounded,
                                          color: AppColors.darkGrey,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : InkWell(
                                  onTap: widget.suffix == 3
                                      ? () {
                                          showDatePicker(
                                                  context: context,
                                                  firstDate: DateTime(1900),
                                                  lastDate: DateTime(2222),
                                                  initialEntryMode:
                                                      DatePickerEntryMode
                                                          .calendarOnly)
                                              .then((value) {
                                            widget.onTapCalender?.call(value);
                                          });
                                        }
                                      : widget.suffix == 5
                                          ? widget.suffixIconPressed
                                          : () {
                                              setState(() {
                                                visible = !visible;
                                              });
                                            },
                                  child: Container(
                                    height: 50.h,
                                    width: 50.h,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                      ),
                                    ),
                                    child: widget.suffix == 3
                                        ? const Icon(
                                            Icons.calendar_month_rounded,
                                            color: AppColors.darkGrey,
                                          )
                                        : widget.suffix == 5
                                            ? widget.suffixIcon ??
                                                const Icon(
                                                  Icons.location_searching,
                                                  color: AppColors.darkGrey,
                                                )
                                            : Icon(
                                                visible
                                                    ? Icons.visibility_rounded
                                                    : Icons
                                                        .visibility_off_rounded,
                                                color: AppColors.darkGrey,
                                              ),
                                  ),
                                ),
                ),
          ],
        ),
      ],
    );
  }
}
