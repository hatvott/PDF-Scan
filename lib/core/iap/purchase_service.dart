import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseService {
  static const _productId = 'remove_ads_lifetime';
  // TODO: Replace with production RevenueCat API keys
  static const _androidKey = 'REPLACE_REVENUECAT_ANDROID_KEY';
  static const _iosKey = 'REPLACE_REVENUECAT_IOS_KEY';
  static const _entitlementId = 'remove_ads';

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
      final result = await Purchases.purchase(PurchaseParams.package(package));
      return result.customerInfo.entitlements.active.containsKey(_entitlementId);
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

  static Future<bool> get isAdFree async {
    try {
      final info = await Purchases.getCustomerInfo();
      return info.entitlements.active.containsKey(_entitlementId);
    } catch (_) {
      return false;
    }
  }
}
