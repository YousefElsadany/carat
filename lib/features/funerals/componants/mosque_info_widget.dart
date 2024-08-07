import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';
import '../../layout/componants/image_dialog.dart';

class MosqueInfoWidget extends StatefulWidget {
  final String imagePath;
  final String name;
  final String location;
  final bool isPhone;
  const MosqueInfoWidget(
      {super.key,
      required this.imagePath,
      required this.name,
      required this.location,
      this.isPhone = false});

  @override
  State<MosqueInfoWidget> createState() => _MosqueInfoWidgetState();
}

class _MosqueInfoWidgetState extends State<MosqueInfoWidget> {
  bool isSubscribe = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.imagePath.isNotEmpty)
            Expanded(
              flex: 2,
              child: GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const Dialog(child: ImageDialog(isMore: false));
                    },
                  );
                },
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(widget
                          .imagePath //'https://s3-alpha-sig.figma.com/img/dcbb/978d/417a11e34af3a9b68393a9d18dac7fe3?Expires=1722211200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=fLWqHvn0Yb3-ICVDinq7wNO5t-yvv9FdB2uW4rDIfF9MLFCM3vCfibeIsluNcy7rQYac0kATYvLqRrQycj1qoORWmlwBdxH8V-STebgx6T3jL4TkB717qeWzOLvV7~eaKSVElaGvvFiKT~z56nSC2PDjbTyk9pLxwaJBKdyzrY~x0rBZPeK28vT9Fu0Ff8MYPGHG15cpBkulzHyRlh0Tk1VDAZU~831UWsyPes0ft04Yzl4uh6pmKj~NEgZz8e17zA0vAtXeOUevTQUZDmV1L8BUGF1itNh050dQUZakLiPBWQfUxlmUrmk3uyzSVPHBuUOgaUemlISmwZ03BzvkCA__'
                      ),
                ),
              ),
            ),
          const SizedBox(width: 15),
          Expanded(
            flex: 9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(widget.name, //'مسجد الفاروق',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(color: AppColors.darkGrey)),
                    const SizedBox(width: 10),
                    if (isSubscribe) Image.asset(AppIcons.check),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isSubscribe = !isSubscribe;
                        });
                      },
                      child: Text(isSubscribe ? 'متابع' : '+ متابعة',
                          textAlign: TextAlign.left,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: AppColors.secondColor)),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        color: AppColors.lightTexts, size: 14),
                    Text(widget.location, //'الرياض ، حافة',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: AppColors.lightTexts)),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            flex: widget.isPhone ? 4 : 2,
            child: widget.isPhone
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SvgPicture.asset(AppIcons.whats),
                      const SizedBox(width: 10),
                      Image.asset(AppIcons.chat),
                    ],
                  )
                : SvgPicture.asset(AppIcons.send),
          ),
        ],
      ),
    );
  }
}
