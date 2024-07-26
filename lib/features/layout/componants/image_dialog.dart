import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings.dart';

class ImageDialog extends StatelessWidget {
  final bool isMore;
  const ImageDialog({super.key, this.isMore = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Image(
            image: NetworkImage(
                'https://s3-alpha-sig.figma.com/img/dcbb/978d/417a11e34af3a9b68393a9d18dac7fe3?Expires=1722211200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=fLWqHvn0Yb3-ICVDinq7wNO5t-yvv9FdB2uW4rDIfF9MLFCM3vCfibeIsluNcy7rQYac0kATYvLqRrQycj1qoORWmlwBdxH8V-STebgx6T3jL4TkB717qeWzOLvV7~eaKSVElaGvvFiKT~z56nSC2PDjbTyk9pLxwaJBKdyzrY~x0rBZPeK28vT9Fu0Ff8MYPGHG15cpBkulzHyRlh0Tk1VDAZU~831UWsyPes0ft04Yzl4uh6pmKj~NEgZz8e17zA0vAtXeOUevTQUZDmV1L8BUGF1itNh050dQUZakLiPBWQfUxlmUrmk3uyzSVPHBuUOgaUemlISmwZ03BzvkCA__')),
        isMore
            ? GestureDetector(
                onTap: () {},
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  color: AppColors.white,
                  width: double.infinity,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppIcons.warning),
                      const SizedBox(width: 10),
                      Text('معرفة المزيد',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall!
                              .copyWith(color: AppColors.secondColor)),
                    ],
                  ),
                ),
              )
            : SizedBox(),
      ],
    );
  }
}
