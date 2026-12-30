import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/l10n/generated/app_localizations.dart';
import 'package:free_pdf_scanner/core/providers/core_providers.dart';
import 'package:free_pdf_scanner/core/tips/first_use_tip.dart';
import 'package:free_pdf_scanner/features/onboarding/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Widget home, SharedPreferences prefs) => ProviderScope(
      overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: home,
      ),
    );

void main() {
  testWidgets('tip hiện lần đầu, lần sau không hiện, reset thì hiện lại',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    late BuildContext ctx;
    await tester.pumpWidget(_app(Builder(builder: (c) {
      ctx = c;
      return const SizedBox();
    }), prefs));

    final f1 = showFirstUseTip(ctx, TipId.batch);
    await tester.pump();
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(FirstUseTipSheet), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    await f1;
    expect(find.byType(FirstUseTipSheet), findsNothing);

    await showFirstUseTip(ctx, TipId.batch); // đã xem: trả về ngay
    await tester.pumpAndSettle();
    expect(find.byType(FirstUseTipSheet), findsNothing);

    await FirstUseTips.reset(prefs);
    final f2 = showFirstUseTip(ctx, TipId.batch);
    await tester.pump();
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(FirstUseTipSheet), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    await f2;
  });

  testWidgets('onboarding có 3 trang, nút cuối là Bắt đầu', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(_app(const OnboardingScreen(), prefs));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Super fast scanning'), findsOneWidget);
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byType(FilledButton));
      for (var k = 0; k < 12; k++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }
    expect(find.text('Get Started'), findsOneWidget);
  });
}
