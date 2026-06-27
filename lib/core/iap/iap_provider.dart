import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'purchase_service.dart';

part 'iap_provider.g.dart';

@riverpod
class IsPurchased extends _$IsPurchased {
  static const _cacheKey = 'is_ad_free';

  @override
  Future<bool> build() async {
    try {
      final result = await PurchaseService.isAdFreeStatic;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_cacheKey, result);
      return result;
    } catch (_) {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_cacheKey) ?? false;
    }
  }
}
