import 'dart:developer';
import 'dart:io';

import 'package:cerat/core/constants/const_methods.dart';
import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/core/constants/strings.dart';
import 'package:cerat/features/widgets/custom_appbar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/themes.dart';
import '../../../core/models/id_name_model.dart';
import '../../widgets/app_text_field_widget.dart';
import '../../widgets/bottom_sheet/custom_bottom_sheet.dart';
import '../../widgets/default_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController phoneController;
  late TextEditingController nameController;
  late TextEditingController cityController;
  late TextEditingController regionController;

  XFile? image;
  final ImagePicker _picker = ImagePicker();
  Uint8List? bytes;
  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
    nameController = TextEditingController();
    cityController = TextEditingController();
    regionController = TextEditingController();
  }

  Future<void> imagePicker({bool isCamera = true}) async {
    final XFile? photo = isCamera
        ? await _picker.pickImage(source: ImageSource.camera)
        : await _picker.pickImage(source: ImageSource.gallery);
    if (photo != null) {
      setState(() {
        image = XFile(photo.path);
        log('image path : $image');
        bytes = File(image!.path).readAsBytesSync();
      });

      Navigator.of(context).pop();
    } else {
      log(' No image selected . ');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(context),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: Column(children: [
          GestureDetector(
            onTap: () {
              chooseImagePickerBottomSheet(context);
            },
            child: Stack(
              alignment: AlignmentDirectional.bottomStart,
              children: [
                Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightGray,
                      image: DecorationImage(
                          image: image == null
                              ? const NetworkImage(
                                  "https://cdn.pixabay.com/photo/2016/08/08/09/17/avatar-1577909_1280.png")
                              : MemoryImage(bytes!) as ImageProvider,
                          fit: BoxFit.cover)),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.white),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: AppColors.secondColor),
                    child: const Icon(Icons.camera_alt_rounded,
                        size: 14, color: AppColors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Align(
              alignment: AlignmentDirectional.bottomStart,
              child: Text('رقم الهاتف',
                  style: AppTextStyle.textStyleRegular(
                      fontSize: AppFontSize.s14))),
          SizedBox(height: 13.h),
          Container(
            width: context.screenWidth(context),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text('01011010111',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium!
                    .copyWith(color: AppColors.secondColor)),
          ),
          SizedBox(height: 13.h),
          AppTextFieldWidget(
              keyboardType: TextInputType.name,
              suffix: 0,
              title: 'الاسم',
              textEditingController: nameController),
          AppTextFieldWidget(
              textEditingController: cityController,
              title: 'المدينة',
              suffix: 1,
              hintText: 'اختر المدينة',
              loading: false,
              keyboardType: TextInputType.text,
              bottomSheetOnTapItem: (value) {
                cityController.text = value.name ?? '';
                setState(() {});
              },
              bottomSheetData: [
                IdNameModel(
                  id: 1,
                  name: 'الرياض',
                ),
              ]),
          AppTextFieldWidget(
              textEditingController: regionController,
              title: 'المنطقة',
              suffix: 1,
              hintText: 'اختر المنطقة',
              loading: false,
              keyboardType: TextInputType.text,
              bottomSheetOnTapItem: (value) {
                regionController.text = value.name ?? '';
                setState(() {});
              },
              bottomSheetData: [
                IdNameModel(
                  id: 1,
                  name: 'الدلم',
                ),
                IdNameModel(
                  id: 2,
                  name: "الزلفي",
                ),
                IdNameModel(
                  id: 3,
                  name: "السيح",
                ),
                IdNameModel(
                  id: 4,
                  name: "تبوك",
                ),
              ]),
          const Spacer(),
          DefaultButton(onTap: () {}, text: 'حفظ التغيرات'),
          TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Dialog(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.topStart,
                            child: TextButton(
                                onPressed: () {
                                  context.back();
                                },
                                child: Image.asset(AppIcons.close)),
                          ),
                          const SizedBox(height: 15),
                          Image.asset(AppImages.warning),
                          const SizedBox(height: 15),
                          Text('هل أنت متأكد ؟',
                              style: Theme.of(context).textTheme.displayMedium),
                          const SizedBox(height: 15),
                          Text('لن تتمكن من التراجع عن هذا',
                              style:
                                  Theme.of(context).textTheme.headlineMedium),
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                secondButton(
                                    onTap: () {},
                                    color: AppColors.lightTexts,
                                    text: 'إلغاء',
                                    width: context.screenWidth(context) / 3.1),
                                DefaultButton(
                                    onTap: () {},
                                    text: 'نعم ، أحذف',
                                    width: context.screenWidth(context) / 3.1),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(AppIcons.remove),
                  const SizedBox(width: 6),
                  Text("مسح الحساب",
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall!
                          .copyWith(color: AppColors.red)),
                ],
              ))
        ]),
      ),
    );
  }

  chooseImagePickerBottomSheet(context) {
    return showModalBottomSheet(
      context: context,
      isDismissible: false,
      constraints: BoxConstraints(maxHeight: 750.h),
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: BoxDecoration(
            color: AppColors.white, borderRadius: BorderRadius.circular(10)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
                padding: const EdgeInsets.all(16),
                child:
                    Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                  IconButton(
                      icon: Image.asset(AppIcons.close),
                      onPressed: () {
                        Navigator.pop(context);
                      }),
                  Text('تغيير الصورة الشخصية',
                      style: Theme.of(context).textTheme.bodyLarge)
                ])),
            Card(
                color: Colors.grey.shade200,
                child: Container(
                    height: 0.5,
                    decoration: BoxDecoration(boxShadow: [
                      BoxShadow(
                          color: Colors.grey.shade200,
                          spreadRadius: 1.1,
                          blurRadius: 2)
                    ]))),
            const SizedBox(height: 15),
            bottomSheetItem(context, onTap: () {
              imagePicker();
            }, title: "كاميرا", icon: AppIcons.camera),
            const SizedBox(height: 10),
            bottomSheetItem(context, onTap: () {
              imagePicker(isCamera: false);
            }, title: "المعرض", icon: AppIcons.camera),
            const SizedBox(height: 10),
            bottomSheetItem(context,
                onTap: () {}, title: "مسح الصورة", icon: AppIcons.remove),
          ],
        ),
      ),
    );
  }
}
