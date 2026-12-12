import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/iap/trial_quota.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<TrialQuota> make([Map<String, Object> initial = const {}]) async {
    SharedPreferences.setMockInitialValues(initial);
    return TrialQuota(await SharedPreferences.getInstance());
  }

  test('default allowance is 50 pages and starts unused', () async {
    final q = await make();
    expect(kTrialPages, 50);
    expect(q.used, 0);
    expect(q.remaining, 50);
    expect(q.exhausted, isFalse);
  });

  test('record adds pages and persists across restarts', () async {
    final q = await make();
    await q.record(12);
    await q.record(3);
    expect(q.used, 15);
    expect(q.remaining, 35);
    final prefs = await SharedPreferences.getInstance();
    expect(TrialQuota(prefs).used, 15);
  });

  test('exhausted at the limit, remaining never negative', () async {
    final q = await make({kTrialPagesUsedKey: 48});
    await q.record(5);
    expect(q.used, 53);
    expect(q.remaining, 0);
    expect(q.exhausted, isTrue);
  });

  test('record ignores zero and negative page counts', () async {
    final q = await make();
    await q.record(0);
    await q.record(-4);
    expect(q.used, 0);
  });

  group('scanBudget', () {
    test('trial user gets what is left, capped at the session max', () {
      expect(scanBudget(isPro: false, remaining: 50), 50);
      expect(scanBudget(isPro: false, remaining: 7), 7);
      expect(scanBudget(isPro: false, remaining: 100, sessionMax: 50), 50);
    });

    test('exhausted trial blocks new scans', () {
      expect(scanBudget(isPro: false, remaining: 0), 0);
    });

    test('subscriber is never blocked', () {
      expect(scanBudget(isPro: true, remaining: 0), 50);
    });
  });
}
