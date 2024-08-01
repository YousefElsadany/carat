import 'package:cerat/core/constants/navigator_extension.dart';
import 'package:cerat/features/layout/componants/mosque_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/strings.dart';
import '../../componants/home_appbar.dart';

class HomeView extends StatefulWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const HomeView({super.key, required this.scaffoldKey});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            backgroundColor: AppColors.lightGray,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(80),
          child: HomeAppbar(scaffoldKey: widget.scaffoldKey)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(25),
              margin: const EdgeInsets.symmetric(vertical: 25),
              color: AppColors.white,
              child: HtmlWidget("""
          <div style="direction: rtl; text-align: right; font-family: 'Cairo', sans-serif; font-size: 15px; font-weight: 500;">
      <p>قال
        <span style="font-size: 15px; color: #18A558;"> ﷺ :</span>
      </p>
      <p style="font-size: 15px; text-align: center;">
       <span style="color: #18A558;"> " </span>من شهد الجنازة حتى يُصلَّى عليها فله <span style="color: #18A558;">قيراط</span> ومن شهدها حتى تُدفن فله 
        <span style="color: #18A558;">قيراطان</span>
        ، قيل : يا رسول الله وما القيراطان ؟ قال : مثل الجبلين العظيمين <span style="color: #18A558;"> " </span>
      </p>
          </div>
          """, textStyle: Theme.of(context).textTheme.bodySmall),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الثلاثاء ، 21 شوال 1445',
                      style: Theme.of(context).textTheme.bodyMedium),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('الجنازات القريبة منك',
                          style: Theme.of(context).textTheme.displaySmall),
                      Text('عرض المزيد',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: AppColors.secondColor)),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) => GestureDetector(
                            onTap: () {
                              context.goTo(AppRouterNames.funeralDetailsScreen);
                            },
                            child: const MosqueItem(),
                          ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 15),
                      itemCount: 10),
                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
