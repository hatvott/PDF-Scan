import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/config/legal_config.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/features/settings/privacy_screen.dart';

Future<String> _allText(WidgetTester tester, String lang) async {
  tester.view.physicalSize = const Size(800, 12000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const PrivacyScreen(),
  ));
  return tester
      .widgetList<Text>(find.byType(Text))
      .map((t) => t.data ?? '')
      .join('\n');
}

void main() {
  testWidgets('en policy is accurate and complete', (tester) async {
    final t = await _allText(tester, 'en');
    expect(t, contains('Remote Config'));
    expect(t, contains('Crashlytics'));
    expect(t, contains('Installation'));
    expect(t, contains('90 days'));
    expect(t, contains('Your rights'));
    expect(t, contains(kPrivacyContactEmail));
    expect(t, contains('only when you tap Share'));
    expect(t.toLowerCase(), isNot(contains('never leave')));
    expect(t.toLowerCase(), isNot(contains('no user id')));
  });

  testWidgets('vi policy is accurate and complete', (tester) async {
    final t = await _allText(tester, 'vi');
    expect(t, contains('Remote Config'));
    expect(t, contains('Crashlytics'));
    expect(t, contains('90 ngày'));
    expect(t, contains('Quyền của bạn'));
    expect(t, contains(kPrivacyContactEmail));
    expect(t, contains('khi bạn bấm Chia sẻ'));
    expect(t, isNot(contains('không bao giờ rời')));
    expect(t, isNot(contains('Không có ID người dùng')));
  });
}
