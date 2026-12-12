import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/config/sponsor_config.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/features/sponsor/sponsor_card.dart';

const _s = SponsorConfig(
  name: 'Test Sponsor',
  taglines: {'en': 'English line', 'vi': 'Dòng tiếng Việt'},
);

Widget _app(Widget child, {String lang = 'en'}) => MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    );

void main() {
  testWidgets('shows name, tagline and the Sponsored label (en)',
      (tester) async {
    await tester.pumpWidget(_app(const SponsorCard(sponsor: _s)));
    expect(find.text('Test Sponsor'), findsOneWidget);
    expect(find.text('English line'), findsOneWidget);
    expect(find.text('SPONSORED'), findsOneWidget);
  });

  testWidgets('Vietnamese label and tagline (vi)', (tester) async {
    await tester.pumpWidget(_app(const SponsorCard(sponsor: _s), lang: 'vi'));
    expect(find.text('Dòng tiếng Việt'), findsOneWidget);
    expect(find.text('TÀI TRỢ'), findsOneWidget);
  });

  testWidgets('language without a tagline falls back to English',
      (tester) async {
    await tester.pumpWidget(_app(const SponsorCard(sponsor: _s), lang: 'de'));
    expect(find.text('English line'), findsOneWidget);
  });

  testWidgets('hidden when no sponsor is configured', (tester) async {
    await tester.pumpWidget(_app(const SponsorCard(sponsor: null)));
    expect(find.byKey(const ValueKey('sponsor_card')), findsNothing);
  });

  test('shipped demo content is clearly marked as a demo', () {
    expect(kSponsor, isNotNull);
    expect(kSponsor!.name.toLowerCase(), contains('demo'));
  });
}
