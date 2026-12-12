import 'package:flutter_test/flutter_test.dart';
import 'package:free_pdf_scanner/core/premium/premium_feature.dart';

void main() {
  test('paywall off: every premium feature is open', () {
    const a = PremiumAccess(paywallOn: false, isPro: false);
    for (final f in PremiumFeature.values) {
      expect(a.canUse(f), isTrue);
      expect(a.isLocked(f), isFalse);
    }
  });

  test('paywall on, not subscribed: all locked', () {
    const a = PremiumAccess(paywallOn: true, isPro: false);
    for (final f in PremiumFeature.values) {
      expect(a.canUse(f), isFalse);
    }
  });

  test('paywall on, subscribed: all open', () {
    const a = PremiumAccess(paywallOn: true, isPro: true);
    for (final f in PremiumFeature.values) {
      expect(a.canUse(f), isTrue);
    }
  });
}
