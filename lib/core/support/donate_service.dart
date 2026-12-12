import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../iap/purchase_service.dart';

/// Tip amounts in USD and their consumable product ids (same ids in App Store
/// Connect, Google Play and RevenueCat). A tip unlocks nothing.
const kDonateTiers = <int, String>{
  2: 'tip_2',
  5: 'tip_5',
  10: 'tip_10',
  20: 'tip_20',
};

enum DonateResult { thanks, cancelled, unavailable }

/// Buys a tip through the store (in-app purchase, as Apple and Google require).
class DonateService {
  Future<DonateResult> donate(String productId) async {
    if (!PurchaseService.configured) return DonateResult.unavailable;
    try {
      final products = await Purchases.getProducts([productId],
          productCategory: ProductCategory.nonSubscription);
      if (products.isEmpty) return DonateResult.unavailable;
      await Purchases.purchaseStoreProduct(products.first);
      return DonateResult.thanks;
    } on PlatformException catch (e) {
      if (PurchasesErrorHelper.getErrorCode(e) ==
          PurchasesErrorCode.purchaseCancelledError) {
        return DonateResult.cancelled;
      }
      return DonateResult.unavailable;
    } catch (_) {
      return DonateResult.unavailable;
    }
  }
}
