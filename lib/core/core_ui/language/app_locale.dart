enum AppLocale {
  en,
  ar,
}

extension AppLocaleX on AppLocale {
  String get code {
    switch (this) {
      case AppLocale.en:
        return "en";
      case AppLocale.ar:
        return "ar";
    }
  }

  static AppLocale fromCode(String code) {
    return AppLocale.values.firstWhere(
      (e) => e.code == code,
      orElse: () => AppLocale.en,
    );
  }
}
