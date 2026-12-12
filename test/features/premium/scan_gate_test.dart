import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/config/app_flags.dart';
import 'package:free_pdf_scanner/core/iap/purchase_service.dart';
import 'package:free_pdf_scanner/core/iap/trial_quota.dart';
import 'package:free_pdf_scanner/core/providers/core_providers.dart';
import 'package:free_pdf_scanner/core/router/app_router.dart';
import 'package:free_pdf_scanner/features/premium/scan_gate.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePro extends PurchaseService {
  @override
  bool get isProUser => true;
}

void main() {
  int? lastBudget;

  Future<void> pump(WidgetTester tester,
      {required int used, bool pro = false, bool paywall = true}) async {
    SharedPreferences.setMockInitialValues({kTrialPagesUsedKey: used});
    final prefs = await SharedPreferences.getInstance();
    lastBudget = null;
    final router = GoRouter(routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => Consumer(
          builder: (context, ref, _) => Column(children: [
            TextButton(
              onPressed: () => lastBudget = requestScanBudget(context, ref),
              child: const Text('scan'),
            ),
            TextButton(
              onPressed: () => recordScannedPages(ref, 8),
              child: const Text('record'),
            ),
          ]),
        ),
      ),
      GoRoute(path: Routes.premium, builder: (_, __) => const Text('PAYWALL')),
    ]);
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sharedPrefsProvider.overrideWithValue(prefs),
        paywallEnabledProvider.overrideWithValue(paywall),
        if (pro) purchaseServiceProvider.overrideWith((_) => _FakePro()),
      ],
      child: MaterialApp.router(routerConfig: router),
    ));
  }

  testWidgets('trial left: scan allowed, no paywall', (tester) async {
    await pump(tester, used: 10);
    await tester.tap(find.text('scan'));
    await tester.pumpAndSettle();
    expect(lastBudget, 40);
    expect(find.text('PAYWALL'), findsNothing);
  });

  testWidgets('trial used up: scan blocked and paywall shown', (tester) async {
    await pump(tester, used: kTrialPages);
    await tester.tap(find.text('scan'));
    await tester.pumpAndSettle();
    expect(lastBudget, 0);
    expect(find.text('PAYWALL'), findsOneWidget);
  });

  testWidgets('subscriber is not blocked after the trial', (tester) async {
    await pump(tester, used: kTrialPages, pro: true);
    await tester.tap(find.text('scan'));
    await tester.pumpAndSettle();
    expect(lastBudget, 50);
    expect(find.text('PAYWALL'), findsNothing);
  });

  testWidgets('recordScannedPages counts for trial users only',
      (tester) async {
    await pump(tester, used: 0);
    await tester.tap(find.text('record'));
    await tester.pump();
    final container =
        ProviderScope.containerOf(tester.element(find.text('record')));
    expect(container.read(trialQuotaProvider), 8);
  });

  testWidgets('recordScannedPages does not count for subscribers',
      (tester) async {
    await pump(tester, used: 0, pro: true);
    await tester.tap(find.text('record'));
    await tester.pump();
    final container =
        ProviderScope.containerOf(tester.element(find.text('record')));
    expect(container.read(trialQuotaProvider), 0);
  });

  test('the shipped default is free: paywall flag is off', () {
    expect(paywallEnabled, isFalse);
  });

  testWidgets('paywall off: no limit and no paywall even with trial used up',
      (tester) async {
    await pump(tester, used: kTrialPages, paywall: false);
    await tester.tap(find.text('scan'));
    await tester.pumpAndSettle();
    expect(lastBudget, kScanSessionMax);
    expect(find.text('PAYWALL'), findsNothing);
  });

  testWidgets('paywall off: pages are not counted', (tester) async {
    await pump(tester, used: 0, paywall: false);
    await tester.tap(find.text('record'));
    await tester.pump();
    final container =
        ProviderScope.containerOf(tester.element(find.text('record')));
    expect(container.read(trialQuotaProvider), 0);
  });
}
