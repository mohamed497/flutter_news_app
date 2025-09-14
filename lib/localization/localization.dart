import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:news_app/localization/localization.dart';

export 'generated/i18n/app_localizations.dart';
export 'localization_extensions.dart';

class LocalizationConfig {
  static const delegates = [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  static const supportedLocales = AppLocalizations.supportedLocales;
}
