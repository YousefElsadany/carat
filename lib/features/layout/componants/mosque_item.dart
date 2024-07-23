import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import 'image_dialog.dart';

class MosqueItem extends StatelessWidget {
  const MosqueItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      decoration: BoxDecoration(
          color: AppColors.white,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6)),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return const Dialog(child: ImageDialog());
                      },
                    );
                  },
                  child: const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                        'https://s3-alpha-sig.figma.com/img/dcbb/978d/417a11e34af3a9b68393a9d18dac7fe3?Expires=1722211200&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=fLWqHvn0Yb3-ICVDinq7wNO5t-yvv9FdB2uW4rDIfF9MLFCM3vCfibeIsluNcy7rQYac0kATYvLqRrQycj1qoORWmlwBdxH8V-STebgx6T3jL4TkB717qeWzOLvV7~eaKSVElaGvvFiKT~z56nSC2PDjbTyk9pLxwaJBKdyzrY~x0rBZPeK28vT9Fu0Ff8MYPGHG15cpBkulzHyRlh0Tk1VDAZU~831UWsyPes0ft04Yzl4uh6pmKj~NEgZz8e17zA0vAtXeOUevTQUZDmV1L8BUGF1itNh050dQUZakLiPBWQfUxlmUrmk3uyzSVPHBuUOgaUemlISmwZ03BzvkCA__'),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('مسجد الفاروق',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall!
                            .copyWith(color: AppColors.darkGrey)),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: AppColors.lightTexts, size: 14),
                        Text('الرياض ، حافة',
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
                flex: 3,
                child: Text('+ متابعة',
                    textAlign: TextAlign.left,
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall!
                        .copyWith(color: AppColors.secondColor)),
              ),
            ],
          ),
          const Divider(color: AppColors.border, height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('عدد الوفيات : 6 ',
                  style: Theme.of(context).textTheme.titleSmall),
              Container(
                color: AppColors.secondColor.withOpacity(0.18),
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  children: [
                    Text('التوقيت :',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(color: AppColors.lightTexts)),
                    const SizedBox(width: 5),
                    Text('صلاة الظهر',
                        style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
