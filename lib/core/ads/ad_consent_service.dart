import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdConsentService {
  /// Must be called before any ad loads.
  /// Shows UMP consent form for EEA users if required.
  static Future<void> initialize() async {
    final params = ConsentRequestParameters();
    await ConsentInformation.instance.requestConsentInfoUpdate(params);
    if (await ConsentInformation.instance.isConsentFormAvailable()) {
      await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
    }
    await MobileAds.instance.initialize();
  }
}
