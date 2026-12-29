// lib/app/app_startup.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/config/remote_config_service.dart';
import '../core/iap/purchase_service.dart';
import '../core/providers/core_providers.dart';
import '../core/storage/models/scanned_document.dart';
import '../core/storage/models/app_settings.dart';
import '../firebase_options.dart';

Future<List<Override>> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Firebase — guard against placeholder credentials (dev builds without
  // flutterfire configure). A PlatformException from an invalid App ID must
  // not crash the isolate before runApp() is called.
  bool firebaseReady = false;
  try {
    if (DefaultFirebaseOptions.currentPlatform.appId.startsWith('REPLACE_')) {
      throw StateError('placeholder Firebase options');
    }
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    final crashOn = (await SharedPreferences.getInstance())
            .getBool('crash_reports_enabled') ??
        false;
    await FirebaseCrashlytics.instance
        .setCrashlyticsCollectionEnabled(crashOn);
    FlutterError.onError =
        FirebaseCrashlytics.instance.recordFlutterFatalError;
    firebaseReady = true;
  } catch (e) {
    // Firebase is not configured (placeholder credentials or missing
    // google-services.json). Crashlytics will be unavailable, but the app
    // continues to launch so all screens remain reachable.
    debugPrint('[app_startup] Firebase init skipped: $e');
  }

  // 2. Remote Config (fetch + activate, falls back to defaults if offline).
  // Guard: FirebaseRemoteConfig.instance throws [core/no-app] when no Firebase
  // app exists, so skip the live fetch and use in-memory defaults instead.
  final remoteConfig = firebaseReady
      ? await RemoteConfigService.create()
      : RemoteConfigService.defaults();

  // 3. Hive
  await Hive.initFlutter();
  Hive.registerAdapter(ScannedDocumentAdapter());
  Hive.registerAdapter(AppSettingsAdapter());
  final docBox = await Hive.openBox<ScannedDocument>('documents');
  final settingsBox = await Hive.openBox<AppSettings>('settings');

  // 4. SharedPreferences
  final prefs = await SharedPreferences.getInstance();

  // 5. RevenueCat — must be configured before any purchase/restore call.
  // Errors are swallowed so a missing API key (dev build) does not crash
  // launch; purchase calls will fail gracefully at the call site.
  final purchaseService = PurchaseService();
  // Needed for tips even while the paywall is off.
  {
    try {
      await PurchaseService.initialize();
      // Sync pro status from RevenueCat so _isPro reflects the persisted
      // entitlement on every restart (fixes R3P2-04: pro lost on relaunch).
      // Cap the wait to 3 s: with placeholder/invalid API keys the SDK still
      // dispatches a network request whose DNS failure takes ~10 s to
      // propagate back through the platform channel, blocking runApp()
      // (R4P1-01).
      await purchaseService
          .refresh()
          .timeout(const Duration(seconds: 3), onTimeout: () {});
    } catch (e) {
      debugPrint('[app_startup] RevenueCat init skipped: $e');
    }
  }

  return [
    remoteConfigProvider.overrideWithValue(remoteConfig),
    sharedPrefsProvider.overrideWithValue(prefs),
    documentBoxProvider.overrideWithValue(docBox),
    settingsBoxProvider.overrideWithValue(settingsBox),
    purchaseServiceProvider.overrideWith((_) => purchaseService),
  ];
}
