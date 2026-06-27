// lib/app/app_startup.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/config/remote_config_service.dart';
import '../core/providers/core_providers.dart';
import '../core/storage/models/scanned_document.dart';
import '../core/storage/models/app_settings.dart';
import '../firebase_options.dart';

Future<List<Override>> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Firebase — guard against placeholder credentials (dev builds without
  // flutterfire configure). A PlatformException from an invalid App ID must
  // not crash the isolate before runApp() is called.
  try {
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);
    FlutterError.onError =
        FirebaseCrashlytics.instance.recordFlutterFatalError;
  } catch (e) {
    // Firebase is not configured (placeholder credentials or missing
    // google-services.json). Crashlytics will be unavailable, but the app
    // continues to launch so all screens remain reachable.
    debugPrint('[app_startup] Firebase init skipped: $e');
  }

  // 2. Remote Config (fetch + activate, falls back to defaults if offline)
  final remoteConfig = await RemoteConfigService.create();

  // 3. Hive
  await Hive.initFlutter();
  Hive.registerAdapter(ScannedDocumentAdapter());
  Hive.registerAdapter(AppSettingsAdapter());
  final docBox = await Hive.openBox<ScannedDocument>('documents');
  final settingsBox = await Hive.openBox<AppSettings>('settings');

  // 4. SharedPreferences
  final prefs = await SharedPreferences.getInstance();

  // 5. AdMob (async, non-blocking)
  MobileAds.instance.initialize();

  return [
    remoteConfigProvider.overrideWithValue(remoteConfig),
    sharedPrefsProvider.overrideWithValue(prefs),
    documentBoxProvider.overrideWithValue(docBox),
    settingsBoxProvider.overrideWithValue(settingsBox),
  ];
}
