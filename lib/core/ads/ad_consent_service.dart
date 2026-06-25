import 'dart:async';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class AdConsentService {
  /// Must be called before any ad loads.
  /// Shows UMP consent form for EEA users if required.
  static Future<void> initialize() async {
    final consentReady = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        if (await ConsentInformation.instance.isConsentFormAvailable()) {
          await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
        }
        consentReady.complete();
      },
      (error) => consentReady.complete(),
    );
    await consentReady.future;
    await MobileAds.instance.initialize();
  }
}
