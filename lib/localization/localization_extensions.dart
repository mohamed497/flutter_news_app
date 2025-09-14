import 'package:flutter/widgets.dart';
import 'package:news_app/localization/localization.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get localZ => AppLocalizations.of(this)!;
}
