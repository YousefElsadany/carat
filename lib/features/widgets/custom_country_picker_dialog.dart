// import 'package:country_pickers/country.dart';
// import 'package:country_pickers/country_picker_dialog.dart';
// import 'package:country_pickers/utils/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomCountryPickerDialog extends StatelessWidget {
//   const CustomCountryPickerDialog({
//     Key? key,
//     required this.onCountryPicked,
//   }) : super(key: key);

//   final Function(Country country) onCountryPicked;

//   @override
//   Widget build(BuildContext context) {
//     return Theme(
//       data: Theme.of(context).copyWith(
//         primaryColor: Colors.pink,
//       ),
//       child: CountryPickerDialog(
//         isSearchable: true,
//         titlePadding: const EdgeInsets.all(8.0),
//         title: const Text(
//           "اختر ركود",
//         ),
//         onValuePicked: onCountryPicked,
//         itemBuilder: (country) => Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(6.r),
//               child: Image.asset(
//                 CountryPickerUtils.getFlagImageAssetPath(
//                   country.isoCode,
//                 ),
//                 height: 25.0,
//                 width: 35.0,
//                 fit: BoxFit.fill,
//                 package: "country_pickers",
//               ),
//             ),
//             const SizedBox(
//               width: 8.0,
//             ),
//             Expanded(
//               child: Text(country.name),
//             ),
//             Text("${country.phoneCode}+"),
//           ],
//         ),
//       ),
//     );
//   }
// }
