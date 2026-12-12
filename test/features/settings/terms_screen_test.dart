import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/features/settings/terms_screen.dart';

Future<String> _text(WidgetTester tester, String lang) async {
  tester.view.physicalSize = const Size(800, 12000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    locale: Locale(lang),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const TermsScreen(),
  ));
  return tester
      .widgetList<Text>(find.byType(Text))
      .map((t) => t.data ?? '')
      .join('\n');
}

void main() {
  testWidgets('en terms cover tip, auto-renewal, refund', (tester) async {
    final t = await _text(tester, 'en');
    expect(t, contains('not a charity donation'));
    expect(t, contains('renews automatically'));
    expect(t, contains('24 hours'));
    expect(t.toLowerCase(), isNot(contains('sponsor')));
  });

  testWidgets('vi terms cover tip, auto-renewal, refund', (tester) async {
    final t = await _text(tester, 'vi');
    expect(t, contains('không phải quyên góp từ thiện'));
    expect(t, contains('tự động gia hạn'));
    expect(t, contains('24 giờ'));
  });
}
