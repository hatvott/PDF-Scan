// test/core/services/language_service_test.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:free_pdf_scanner/core/services/language_service.dart';

void main() {
  group('LocaleNotifier', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('initial state uses saved locale when present', () async {
      SharedPreferences.setMockInitialValues({'locale': 'ja'});
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('en'));
      expect(notifier.state, const Locale('ja'));
    });

    test('initial state uses fallback when no saved value', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('vi'));
      expect(notifier.state, const Locale('vi'));
    });

    test('setLocale persists to SharedPreferences', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('en'));
      await notifier.setLocale(const Locale('fr'));
      expect(notifier.state, const Locale('fr'));
      expect(prefs.getString('locale'), 'fr');
    });
  });
}
