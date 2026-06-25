import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import '../core/ads/ad_consent_service.dart';
import '../core/iap/purchase_service.dart';
import '../firebase_options.dart';

/// App initialization sequence.
/// Order: Firebase → Ads consent (must run before any ad loads) → IAP
Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await AdConsentService.initialize();
  await PurchaseService.initialize();
}
