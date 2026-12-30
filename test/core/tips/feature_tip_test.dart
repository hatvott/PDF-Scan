import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/core/tips/feature_tip.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('hướng dẫn chỉ hiện 1 lần cho mỗi tính năng', (tester) async {
    SharedPreferences.setMockInitialValues({});
    late BuildContext ctx;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (c) {
        ctx = c;
        return const Scaffold();
      }),
    ));
    await tester.runAsync(() async {
      unawaited(AppTips.single(ctx));
      await Future<void>.delayed(const Duration(milliseconds: 200));
    });
    await tester.pumpAndSettle();
    expect(find.text('Got it'), findsOneWidget);
    await tester.tap(find.text('Got it'));
    await tester.pumpAndSettle();
    await tester.runAsync(() => AppTips.single(ctx));
    await tester.pumpAndSettle();
    expect(find.text('Got it'), findsNothing);
  });
}

void unawaited(Future<void> f) {}
