// lib/core/services/language_service.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Supported locales — order determines display order in LanguageSelectScreen.
const kSupportedLocales = [
  Locale('vi'), Locale('en'), Locale('zh'), Locale('ja'), Locale('ko'),
  Locale('es'), Locale('fr'), Locale('de'), Locale('pt'), Locale('ru'),
  Locale('id'), Locale('th'), Locale('ar'), Locale('hi'),
  Locale('it'), Locale('tr'), Locale('nl'),
];

class LocaleNotifier extends StateNotifier<Locale> {
  static const _key = 'locale';
  final SharedPreferences _prefs;

  LocaleNotifier(this._prefs, {required Locale fallback})
      : super(_resolve(_prefs.getString(_key), fallback));

  static Locale _resolve(String? saved, Locale fallback) {
    if (saved == null) return fallback;
    return kSupportedLocales.firstWhere(
      (l) => l.languageCode == saved,
      orElse: () => fallback,
    );
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _prefs.setString(_key, locale.languageCode);
  }
}
