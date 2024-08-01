import 'dart:developer';
import 'dart:io';

import 'package:cerat/core/constants/enums.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'colors.dart';

void logError(String msg) => debugPrint(
      '\x1B[31m$msg\x1B[0m',
    );

void logSuccess(String msg) => debugPrint(
      '\x1B[32m$msg\x1B[0m',
    );

void logWarning(String msg) => debugPrint(
      '\x1B[33m$msg\x1B[0m',
    );

extension StringExtension on String {
  bool isValidEmail() {
    return RegExp(
      r'^(([^<>()[\]\\.,;:\s@"]+(\.[^<>()[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$',
    ).hasMatch(this);
  }

  Future<void> toToastError() async {
    try {
      final message = isEmpty ? "error" : this;

      await Fluttertoast.cancel();

      showToast(message, ToastState.error);
    } catch (e) {
      logError("toToastError error $e");
    }
  }

  Future<void> toToastSuccess() async {
    try {
      final message = isEmpty ? "success" : this;

      await Fluttertoast.cancel();

      showToast(message, ToastState.success);
    } catch (e) {
      logError("toToastSuccess error: $e");
    }
  }

  Future<void> toToastWarning() async {
    try {
      final message = isEmpty ? "warning" : this;

      await Fluttertoast.cancel();

      showToast(message, ToastState.warning);
    } catch (e) {
      logError("toToastWarning error: $e");
    }
  }
}

showToast(String text, ToastState state) async {
  await Fluttertoast.cancel();
  final backgroundColor = state == ToastState.success
      ? AppColors.green
      : state == ToastState.error
          ? AppColors.red
          : AppColors.yellow;
  final textColor = state == ToastState.success
      ? AppColors.white
      : state == ToastState.error
          ? AppColors.white
          : AppColors.black;
  Fluttertoast.showToast(
    msg: text,
    timeInSecForIosWeb: 1,
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.BOTTOM,
    fontSize: 16,
    backgroundColor: backgroundColor,
    textColor: textColor,
  );
}

extension Dimensions on BuildContext {
  double screenHeight(context) => MediaQuery.of(context).size.height;
  double screenWidth(context) => MediaQuery.of(context).size.width;
  double heightPercentage(context, double percentage) =>
      screenHeight(context) * percentage / 100;
  double widthPercentage(context, double percentage) =>
      screenWidth(context) * percentage / 100;

  double fontSize(context, double percentage) =>
      screenHeight(context) * percentage / 100;
  double radius(context, double percentage) =>
      screenHeight(context) * percentage / 100;
}

final _imagePicker = ImagePicker();

Future pickImage({
  required ImageSource source,
  required Function(XFile image) onImageSelect,
}) async {
  XFile? image = await _imagePicker.pickImage(
    source: source,
    maxHeight: 1024,
    maxWidth: 1024,
    imageQuality: 50,
  );
  if (image != null) {
    logSuccess("PickedImage: ${image.path}");
    onImageSelect(image);
  }
}

class AppValidators {
  /// REG EXP \\\
  static final RegExp regExpEmail = RegExp(
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$');
  static final RegExp regExpPw = RegExp(r'^(?=.*?[a-z])(?=.*?[0-9]).{6,}$');
  static final RegExp regexImage =
      RegExp(r"(http(s?):)([/|.|\w|\s|-])*\.(?:jpg|gif|png)");
  static final RegExp regExpPhone = RegExp(r'(^(?:[+0]9)?[0-9]{10,12}$)');
  static final RegExp regExpName = RegExp(
    '[a-zA-Z]',
  );
  static final RegExp conditionEegExp =
      RegExp(r'[!@#<>?":_`~;[\]\\|=+)(*&^%0-9-]');
  static final RegExp numberRegExp = RegExp(r'\d');
  static final RegExp langEnRegExp = RegExp('[a-zA-Z]');
  static final RegExp langEnArRegExp = RegExp('[a-zA-Zء-ي]');
  static final RegExp langArRegExp = RegExp('[ء-ي]');
  static final RegExp yearRegExp = RegExp(r'^(\d{4}$)');
  static final RegExp arabicRegExp =
      RegExp("[\u0600-\u06ff]|[\u0750-\u077f]|[\ufb50-\ufc3f]|[\ufe70-\ufefc]");

  static String? validateName(String? v, {required String text}) {
    return !v!.contains(langEnArRegExp)
        ? '${'من فضلك ادخل'} "$text" ${"بشكل صحيح"}'
        : null;
  }

  static String? validateNumber(String? v, {required String text}) {
    return !v!.contains(numberRegExp)
        ? '${'من فضلك ادخل'} "$text" ${"بشكل صحيح"}'
        : null;
  }

  static String? validateEmail(String? v) {
    return !v!.contains(regExpEmail) ? 'من فضلك ادخل البريد بشكل صحيح' : null;
  }

  static String? validateYear(String? v) {
    return !v!.contains(yearRegExp) ? 'Please enter the year correctly' : null;
  }

  static String? validateEmailAndPhone(String? v) {
    return !v!.contains(regExpEmail) && !v.contains(regExpPhone)
        ? 'ادخل البريد الالكتروني او رقم الهاتف'
        : null;
  }

  static String? validatePhone(String? v) {
    if (!v!.contains(regExpPhone)) {
      return 'يرجى إدخال رقم الهاتف بشكل صحيح';
    } else if (v.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    return null;
  }

  static String? validatePw(String? v) {
    if (!v!.contains(regExpPw)) {
      return "*طول 6 حروف على الأقل ولكن 12 حرفا أو أكثر أفضل.\n*تحتوي على حرف صغير واحد على الأقل.\n*تحتوي على رقم واحد على الأقل.";
      //  "شروط كلمة السر : ادخل حرف واحد كبير علي الاقل , ويجب ان يحتوي علي "
      // 'الرجاء إدخال كلمة المرور بشكل صحيح';
    } else if (v.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    return null;
  }

  static String? validateRePw(String? v, String? v2) {
    if (!v!.contains(regExpPw)) {
      return "*طول 6 حروف على الأقل ولكن 12 حرفا أو أكثر أفضل.\n*تحتوي على حرف صغير واحد على الأقل.\n*تحتوي على رقم واحد على الأقل.";
    } else if (v.isEmpty) {
      return 'كلمة المرور مطلوبة';
    } else if (v2 != v) {
      return 'كلمتين المرور غير متطابقتين';
    }
    return null;
  }

  static String? validateAnyText(String? v, title) {
    return !v!.contains(regExpPw) ? '${'برجاء ادخال'} $title' : null;
  }
}

String dateTimeFormat(originalDateString) {
  // String originalDateString = '2024-05-14'; // Assuming the format is yyyy-MM-dd

  // Parse the original date string
  DateTime originalDate = DateTime.parse(originalDateString);

  // Format the date to the desired format
  String formattedDateString = DateFormat('dd/MM/yyyy').format(originalDate);
  return formattedDateString;
}

Future<void> makePhoneCall(String phoneNumber) async {
  final Uri launchUri = Uri(
    scheme: 'tel',
    path: phoneNumber,
  );
  if (await canLaunchUrl(launchUri)) {
    await launchUrl(launchUri);
  } else {
    throw 'Could not launch ${launchUri.data}';
  }
}

Future<void> whatsapp(String num) async {
  String contact = "20$num";
  String text = 'hi';
  String androidUrl = "whatsapp://send?phone=$contact&text=$text";
  String iosUrl = "https://wa.me/$contact?text=${Uri.parse(text)}";

  String webUrl = 'https://api.whatsapp.com/send/?phone=$contact&text=hi';

  try {
    if (Platform.isIOS) {
      if (await canLaunchUrl(Uri.parse(iosUrl))) {
        await launchUrl(Uri.parse(iosUrl));
      }
    } else {
      if (await canLaunchUrl(Uri.parse(androidUrl))) {
        await launchUrl(Uri.parse(androidUrl));
      } else {
        throw 'Could not launch $androidUrl';
      }
    }
  } catch (e) {
    log('object');
    await launchUrl(Uri.parse(webUrl), mode: LaunchMode.externalApplication);
  }
}

Future<void> sendingMails(String email) async {
  Uri url = Uri(
    scheme: 'mailto',
    path: email,
    // queryParameters: {'subject': "Testing subject"},
    query: 'subject=${Uri.encodeComponent('')}&body=${Uri.encodeComponent('')}',
  );
  // var url = Uri.parse("mailto:");
  // if (await canLaunchUrl(url)) {
  //   await launchUrl(url);
  // } else {
  //   throw 'Could not launch $url';
  // }
  await launchUrl(url);
}

Future<void> openFacebook() async {
    String fbProtocolUrl;
    if (Platform.isIOS) {
      fbProtocolUrl = 'fb://profile/100063905354130';
    } else {
      fbProtocolUrl = 'fb://page/100063905354130';
    }

    String fallbackUrl = 'https://www.facebook.com/magdsoft.co';

    try {
      Uri fbBundleUri = Uri.parse(fbProtocolUrl);
      var canLaunchNatively = await canLaunchUrl(fbBundleUri);

      if (canLaunchNatively) {
        launchUrl(fbBundleUri);
      } else {
        await launchUrl(Uri.parse(fallbackUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Handle this as you prefer
    }
  }

void openTwitter() async {
    try {
      Uri fbBundleUri = Uri.parse('https://x.com/telecomegypt?lang=ar');
      var canLaunchNatively = await canLaunchUrl(fbBundleUri);

      if (canLaunchNatively) {
        launchUrl(fbBundleUri);
      } else {
        await launchUrl(Uri.parse('https://x.com/telecomegypt?lang=ar'),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Handle this as you prefer
    }
  }

void launchInstagram() async {
    const nativeUrl = "instagram://user?username=severinas_app";
    const webUrl = "https://www.instagram.com/severinas_app/";
     try {
      Uri fbBundleUri = Uri.parse(nativeUrl);
      var canLaunchNatively = await canLaunchUrl(fbBundleUri);

      if (canLaunchNatively) {
        launchUrl(fbBundleUri);
      } else {
        await launchUrl(Uri.parse(webUrl),
            mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      // Handle this as you prefer
    }
    if (await canLaunch(nativeUrl)) {
      await launch(nativeUrl);
    } else if (await canLaunch(webUrl)) {
      await launch(webUrl);
    } else {
      print("can't open Instagram");
    }
  }

String formatDateString(
    {required String dateString,
    required String dateFormat,
    required BuildContext context}) {
  // Create a DateTime object from the string
  DateTime date = DateTime.parse(dateString);
  // Format the date using DateFormat and localizations
  // String formattedDate =
  //     DateFormat(dateFormat, context.isAr ? 'ar' : 'en'
  //     ).format(date);
  // Format the date using DateFormat without localizations
  String formattedDate = DateFormat(dateFormat).format(date);
  return formattedDate;
}

String getTimePeriod({
  required String startDate,
  required String endDate,
}) {
  try {
    DateTime date1 = DateFormat('dd/MM/yyyy').parse(startDate);
    DateTime date2 = DateFormat('yyyy/MM/dd').parse(endDate);
    Duration difference = date2.difference(date1);
    return difference.inDays.toString();
  } on FormatException catch (e) {
    print("Invalid date format: $e");
    return "";
  }
}

String removeTrailingZeros(String? text) {
  return text == null ? "" : text.replaceAll(RegExp(r"\.00$"), "");
}
