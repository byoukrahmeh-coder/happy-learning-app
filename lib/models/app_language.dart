enum AppLanguage {
  english,
  arabic,
}

extension AppLanguageX on AppLanguage {
  bool get isArabic => this == AppLanguage.arabic;

  String get code => isArabic ? 'ar' : 'en';

  String get ttsCode => isArabic ? 'ar-SA' : 'en-US';
}
