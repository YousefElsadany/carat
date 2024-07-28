import 'package:cerat/core/constants/colors.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/strings.dart';
import '../../componants/mosque_item.dart';
import '../../componants/pray_list_widget.dart';
import '../../componants/search_bar_widget.dart';

class MosquesView extends StatefulWidget {
  const MosquesView({super.key});

  @override
  State<MosquesView> createState() => _MosquesViewState();
}

class _MosquesViewState extends State<MosquesView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Image.asset(AppIcons.backSqu),
                  ),
                  
                ],
              ),
            ),
            SearchBarWidget(isSwitch: false),
            const SizedBox(height: 20),
            const PrayListWidget(),
            Expanded(
              child: Container(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                color: AppColors.lightGray,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'الثلاثاء ، 21 شوال 1445',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall!
                              .copyWith(color: AppColors.darkGrey),
                        ),
                        const Spacer(),
                        Image.asset(AppIcons.backCir),
                        Image.asset(AppIcons.forward),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Expanded(
                      child: ListView.separated(
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(
                                context,
                                AppRouterNames.mosqueDetailsScreen,
                              );
                          },
                          child: const MosqueItem(),
                        ),
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 15),
                        itemCount: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
