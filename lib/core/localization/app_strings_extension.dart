import 'package:flutter/cupertino.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

const supportedLocales = AppLocalizations.supportedLocales;

const localizationDelegates = AppLocalizations.localizationsDelegates;

extension AppStrings on BuildContext {
  bool get isAr => AppLocalizations.of(this)!.localeName == "ar";

//TODO add any other words you add to l10n files
}
