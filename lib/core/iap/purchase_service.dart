import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseService extends ChangeNotifier {
  static const _productId = 'pro_lifetime';
  // TODO: Replace with production RevenueCat API keys
  static const _androidKey = 'REPLACE_REVENUECAT_ANDROID_KEY';
  static const _iosKey = 'REPLACE_REVENUECAT_IOS_KEY';
  static const _entitlementId = 'pro';

  bool _isPro = false;

  static Future<void> initialize() async {
    final apiKey = defaultTargetPlatform == TargetPlatform.android
        ? _androidKey
        : _iosKey;
    await Purchases.configure(PurchasesConfiguration(apiKey));
  }

  static Future<bool> purchaseRemoveAds() async {
    try {
      final offerings = await Purchases.getOfferings();
      final package = offerings.current?.availablePackages.firstWhere(
        (p) => p.storeProduct.identifier == _productId,
        orElse: () => offerings.current!.availablePackages.first,
      );
      if (package == null) return false;
      final result = await Purchases.purchasePackage(package);
      if (result.entitlements.active.containsKey(_entitlementId)) {
        // Pro is active — both ads and points gate are bypassed
        return true;
      }
      return false;
    } on PlatformException catch (e) {
      final code = PurchasesErrorHelper.getErrorCode(e);
      if (code == PurchasesErrorCode.purchaseCancelledError) return false;
      return false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> restorePurchases() async {
    try {
      final info = await Purchases.restorePurchases();
      return info.entitlements.active.containsKey(_entitlementId);
    } catch (_) {
      return false;
    }
  }

  /// Pro unlocks: (1) all ads removed, (2) unlimited scan points.
  bool get isProUser => _isPro;

  /// Keep isAdFree as alias for backwards compatibility in existing screens.
  bool get isAdFree => isProUser;

  static Future<bool> get isAdFreeStatic async {
    try {
      final info = await Purchases.getCustomerInfo();
      return info.entitlements.active.containsKey(_entitlementId);
    } catch (_) {
      return false;
    }
  }

  /// Instance method — calls RevenueCat, mutates [_isPro], and notifies
  /// listeners so [isProProvider] re-evaluates synchronously.
  Future<bool> purchasePro() async {
    final ok = await PurchaseService.purchaseRemoveAds();
    if (ok && !_isPro) {
      _isPro = true;
      notifyListeners();
    }
    return ok;
  }

  /// Restores purchases and updates local state.
  Future<bool> restorePro() async {
    final ok = await PurchaseService.restorePurchases();
    if (ok && !_isPro) {
      _isPro = true;
      notifyListeners();
    }
    return ok;
  }

  /// Sync with RevenueCat on startup — call once after [initialize].
  Future<void> refresh() async {
    final ok = await isAdFreeStatic;
    if (ok != _isPro) {
      _isPro = ok;
      notifyListeners();
    }
  }
}
