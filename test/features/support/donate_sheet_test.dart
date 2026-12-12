import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/core/support/donate_service.dart';
import 'package:free_pdf_scanner/features/support/donate_sheet.dart';

class _Fake extends DonateService {
  String? last;
  @override
  Future<DonateResult> donate(String productId) async {
    last = productId;
    return DonateResult.thanks;
  }
}

Widget _app(Widget child, String lang) => MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

void main() {
  testWidgets('sheet shows 4 tiers and buys the tapped one', (tester) async {
    final f = _Fake();
    await tester.pumpWidget(_app(DonateSheet(service: f), 'en'));
    for (final n in [2, 5, 10, 20]) {
      expect(find.byKey(ValueKey('donate_$n')), findsOneWidget);
    }
    await tester.tap(find.byKey(const ValueKey('donate_10')));
    await tester.pump();
    expect(f.last, 'tip_10');
  });

  testWidgets('card text in vi', (tester) async {
    await tester.pumpWidget(_app(const DonateCard(), 'vi'));
    expect(find.text('Ủng hộ tác giả'), findsOneWidget);
  });
}
