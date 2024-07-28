import '../constants/enums.dart';
import '../constants/strings.dart';

class PrayModel {
  final String text;
  final String icon;
  final String icon1;
  final PrayState prayState;

  PrayModel(
      {required this.icon1,
      required this.text,
      required this.icon,
      required this.prayState});
}

List<PrayModel> prayList = [
  PrayModel(
      text: 'بالتوقيت',
      icon: AppIcons.clock,
      icon1: AppIcons.clock,
      prayState: PrayState.after),
  PrayModel(
      text: 'الفجر',
      icon: AppIcons.fajr,
      icon1: AppIcons.fajr1,
      prayState: PrayState.now),
  PrayModel(
      text: 'الظهر',
      icon: AppIcons.duhr,
      icon1: AppIcons.duhr1,
      prayState: PrayState.before),
  PrayModel(
      text: 'العصر',
      icon: AppIcons.asr,
      icon1: AppIcons.asr1,
      prayState: PrayState.before),
  PrayModel(
      text: 'المغرب',
      icon: AppIcons.maghrab,
      icon1: AppIcons.maghrab1,
      prayState: PrayState.before),
  PrayModel(
      text: 'العشاء',
      icon: AppIcons.ishaa,
      icon1: AppIcons.ishaa1,
      prayState: PrayState.before),
];
