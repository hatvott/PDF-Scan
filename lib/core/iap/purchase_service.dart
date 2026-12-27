import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

/// Store product id of the yearly subscription (same id in App Store Connect,
/// Google Play and RevenueCat). The price is never hard-coded: it is read from
/// the store through RevenueCat.
const kYearlyProductId = 'pro_yearly';

/// RevenueCat entitlement that the yearly subscription unlocks.
const kProEntitlementId = 'pro';

/// Wraps RevenueCat for the yearly subscription.
class PurchaseService extends ChangeNotifier {
  // Khóa công khai RevenueCat (SDK), project Scanee, đặt 27/12/2026
  static const _androidKey = 'goog_JEiBprecajDGqAqWtlwjdJtsiTg';
  static const _iosKey = 'appl_ylherMXHjVssUsuxoByZOPIEYqT';

  bool _isPro = false;

  /// True while the yearly subscription is active.
  bool get isProUser => _isPro;

  /// True once RevenueCat was configured with a real key. Calling any
  /// Purchases method before that crashes the native iOS SDK.
  static bool configured = false;

  static Future<void> initialize() async {
    final apiKey = defaultTargetPlatform == TargetPlatform.android
        ? _androidKey
        : _iosKey;
    if (apiKey.startsWith('REPLACE_')) return;
    await Purchases.configure(PurchasesConfiguration(apiKey));
    configured = true;
  }

  static bool _hasPro(CustomerInfo info) =>
      info.entitlements.active.containsKey(kProEntitlementId);

  void _setPro(bool value) {
    if (value == _isPro) return;
    _isPro = value;
    notifyListeners();
  }

  /// Yearly package with its store price, or null when the store offering
  /// cannot be loaded (offline, not configured).
  Future<Package?> loadYearlyPackage() async {
    if (!configured) return null;
    try {
      final offerings = await Purchases.getOfferings();
      final packages = offerings.current?.availablePackages ?? const [];
      for (final p in packages) {
        if (p.storeProduct.identifier == kYearlyProductId) return p;
      }
      return offerings.current?.annual;
    } catch (_) {
      return null;
    }
  }

  /// Buys [package]. Returns true when the entitlement is active afterwards.
  /// A user cancel returns false without error.
  Future<bool> purchase(Package package) async {
    if (!configured) return false;
    try {
      final info = await Purchases.purchasePackage(package);
      final ok = _hasPro(info);
      _setPro(ok);
      return ok;
    } on PlatformException catch (e) {
      final code = PurchasesErrorHelper.getErrorCode(e);
      if (code == PurchasesErrorCode.purchaseCancelledError) return false;
      rethrow;
    }
  }

  /// Restores earlier purchases (required by App Store review).
  Future<bool> restore() async {
    if (!configured) return false;
    try {
      final ok = _hasPro(await Purchases.restorePurchases());
      _setPro(ok);
      return ok;
    } catch (_) {
      return false;
    }
  }

  /// Opens the store page where the user changes or cancels the subscription
  /// (Apple and Google require an easy way out). Returns false when the link
  /// is unknown, for example offline.
  Future<bool> openManagement() async {
    if (!configured) return false;
    try {
      final url = (await Purchases.getCustomerInfo()).managementURL;
      if (url == null) return false;
      return await launchUrl(Uri.parse(url),
          mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  /// Sync with RevenueCat on startup and follow later changes (renewal,
  /// expiry). RevenueCat keeps its own offline cache of the entitlement.
  Future<void> refresh() async {
    if (!configured) return;
    Purchases.addCustomerInfoUpdateListener((info) => _setPro(_hasPro(info)));
    try {
      _setPro(_hasPro(await Purchases.getCustomerInfo()));
    } catch (_) {
      // Offline or not configured: keep the current state.
    }
  }
}
