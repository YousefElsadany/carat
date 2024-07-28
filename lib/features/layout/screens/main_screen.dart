import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/layout/screens/views/funerals_view.dart';
import 'package:cerat/features/layout/screens/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/enums.dart';
import '../../../core/constants/strings.dart';
import '../../../core/global_bloc/internet_cubit/internet_cubit.dart';
import 'views/mosques_view.dart';
import 'views/rulings_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({
    super.key,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  List<Widget> views = [
    const HomeView(),
    const FuneralsView(),
    const MosquesView(),
    const RulingsView()
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InternetCubit, InternetState>(
        listener: (context, state) {
      if (state == InternetState.disconnected) {
        context.goTo(AppRouterNames.rNoInternet);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("عفواً ، لا يجد إتصال بالإنترنت "),
            backgroundColor: AppColors.red,
          ),
        );
      }
    }, builder: (context, state) {
      return Scaffold(
        body: views[currentIndex],
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(top: 12.0),
          child: FloatingActionButton(
            onPressed: () {
              //TODO: route to add funerals
            },
            elevation: 0,
            backgroundColor: AppColors.transparent,
            child: SvgPicture.asset(AppIcons.addFunerals),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          height: 90,
          padding: EdgeInsets.zero,
          shape: const CircularNotchedRectangle(),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.white,
            selectedItemColor: AppColors.secondColor,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    SvgPicture.asset(
                        currentIndex == 0 ? AppIcons.home : AppIcons.home1),
                    Text(
                      'الرئيسية',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: currentIndex == 0
                              ? AppColors.secondColor
                              : AppColors.mediumGrey),
                    ),
                  ],
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    SvgPicture.asset(currentIndex == 1
                        ? AppIcons.funerals
                        : AppIcons.funerals1),
                    Text(
                      'جنازات',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: currentIndex == 1
                              ? AppColors.secondColor
                              : AppColors.mediumGrey),
                    ),
                  ],
                ),
                label: '',
              ),
              // BottomNavigationBarItem(
              //   icon: SvgPicture.asset(AppIcons.addFunerals),
              //   label: '',
              // ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    SvgPicture.asset(currentIndex == 2
                        ? AppIcons.mosques
                        : AppIcons.mosques1),
                    Text(
                      'المساجد',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: currentIndex == 2
                              ? AppColors.secondColor
                              : AppColors.mediumGrey),
                    ),
                  ],
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Column(
                  children: [
                    SvgPicture.asset(currentIndex == 3
                        ? AppIcons.provisions
                        : AppIcons.provisions1),
                    Text(
                      'الاحكام',
                      style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          color: currentIndex == 3
                              ? AppColors.secondColor
                              : AppColors.mediumGrey),
                    ),
                  ],
                ),
                label: '',
              ),
            ],
          ),
        ),
      );
    });
  }
}

// import 'package:cerat/core/constants/navigator_extension.dart';
// import 'package:cerat/features/layout/screens/views/home_view.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// import '../../../core/constants/colors.dart';
// import '../../../core/constants/enums.dart';
// import '../../../core/constants/strings.dart';
// import '../../../core/global_bloc/internet_cubit/internet_cubit.dart';

// class MainScreen extends StatefulWidget {
//   const MainScreen({
//     super.key,
//   });

//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   List<Widget> views = [
//     const HomeView(),
//     Container(),
//     Container(),
//     Container(),
//     Container()
//   ];
//   int _selectedIndex = 0;
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<InternetCubit, InternetState>(
//         listener: (context, state) {
//       if (state == InternetState.disconnected) {
//         context.goTo(AppRouterNames.rNoInternet);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text("عفواً ، لا يجد إتصال بالإنترنت "),
//             backgroundColor: AppColors.red,
//           ),
//         );
//       }
//     }, builder: (context, state) {
//       return Scaffold(
//         backgroundColor: AppColors.lightGray,
//         body: views[_selectedIndex],
//         floatingActionButton: FloatingActionButton(
//           elevation: 0,
//           onPressed: () {},
//           backgroundColor: Colors.transparent,
//           child: SvgPicture.asset(AppIcons.addFunerals),
//         ),
//         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//         bottomNavigationBar: BottomAppBar(
//           padding: EdgeInsets.zero,
//           shape: const CircularNotchedRectangle(),
//           notchMargin: 8,
//           child: BottomNavigationBar(
//             type: BottomNavigationBarType.fixed,
//             items: const <BottomNavigationBarItem>[
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.home),
//                 label: 'الرئيسية',
//               ),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.notifications),
//                 label: 'الجنائز',
//               ),
//               BottomNavigationBarItem(
//                   icon: Icon(Icons.notifications, color: AppColors.white),
//                   label: ''),
//               BottomNavigationBarItem(
//                   icon: Icon(Icons.mosque), label: 'المساجد'),
//               BottomNavigationBarItem(
//                 icon: Icon(Icons.rule),
//                 label: 'الأحكام',
//               ),
//             ],
//             currentIndex: _selectedIndex,
//             selectedItemColor: Colors.green,
//             unselectedItemColor: Colors.grey,
//             onTap: _onItemTapped,
//           ),
//         ),
//       );
//     });
//   }
// }
