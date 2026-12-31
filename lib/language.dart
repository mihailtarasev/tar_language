import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:universal_io/io.dart';

enum Language {
  ru,
  en,
  zh,
  ja,
  de,
  fr,
  hi;

  static Language initLanguage = fromPlatform();

  static Language getDefaultLocale({Language? force}) {
    if (force != null) return force;
    final locale = fromPlatform();
    return locale;
  }

  static Language fromPlatform({Language? forceLanguage}) {
    String languageCode = Platform.localeName.substring(0, 2);
    return fromCode(languageCode, forceLanguage: forceLanguage) ?? Language.en;
  }

  static Language? getWebPathLanguage(
    String? urlPathName, {
    bool withRoot = false,
  }) {
    if (kIsWeb) {
      // urlpath ./en/ ./ru/ ...
      if (urlPathName != '/' || withRoot) {
        final languageCode = urlPathName?.replaceAll('/', '');
        return fromCode(languageCode);
      }
    }
    return null;
  }

  static Language? fromCode(String? languageCode, {Language? forceLanguage}) {
    if (forceLanguage != null) return forceLanguage;
    return Language.tryParse(languageCode);
  }

  static Language? tryParse(String? name) {
    if (name == null || name.isEmpty) return null;
    return Language.values.asNameMap()[name];
  }

  static T componentByLanguage<T>({
    Language? forceLanguage,
    required T defaultComponent,
    T? ru,
    T? en,
    T? zh,
    T? ja,
    T? de,
    T? fr,
    T? hi,
  }) {
    Language lang = (forceLanguage != null) ? forceLanguage : fromPlatform();
    T? component = switch (lang) {
      Language.ru => ru,
      Language.en => en,
      Language.zh => zh,
      Language.ja => ja,
      Language.de => de,
      Language.fr => fr,
      Language.hi => hi,
    };
    return component ?? defaultComponent;
  }

  String get localeId => locale.toLanguageTag();

  String get code => locale.languageCode;

  Locale get locale {
    switch (this) {
      case Language.en:
        return const Locale('en', 'US');
      case Language.ru:
        return const Locale('ru', 'RU');
      case Language.zh:
        return const Locale('zh', 'CN');
      case Language.ja:
        return const Locale('ja', 'JP');
      case Language.de:
        return const Locale('de', 'DE');
      case Language.fr:
        return const Locale('fr', 'FR');
      case Language.hi:
        return const Locale('hi', 'IN');
    }
  }
}
