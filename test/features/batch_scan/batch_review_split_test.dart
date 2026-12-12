import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/features/batch_scan/batch_review_screen.dart';

void main() {
  testWidgets('tapping between pages marks a new file start', (tester) async {
    // ignore: prefer_const_constructors
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const BatchReviewScreen(pages: ['a.jpg', 'b.jpg', 'c.jpg', 'd.jpg']),
    ));
    expect(find.text('Split here'), findsWidgets);
    expect(find.text('New file starts here'), findsNothing);
    await tester.tap(find.text('Split here').first);
    await tester.pump();
    expect(find.text('New file starts here'), findsOneWidget);
  });
}
