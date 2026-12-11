// lib/core/providers/core_providers.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/remote_config_service.dart';
import '../services/enhance_service.dart';
import '../services/language_service.dart';
import '../storage/document_store.dart';
import '../storage/models/scanned_document.dart';
import '../storage/models/app_settings.dart';
import '../../core/iap/purchase_service.dart';

// Re-export for convenience
export '../services/enhance_service.dart' show EnhanceFilter;

// — Injected at startup via ProviderScope.overrides —
final remoteConfigProvider = Provider<RemoteConfigService>(
  (_) => throw UnimplementedError('Override in main()'),
);

final sharedPrefsProvider = Provider<SharedPreferences>(
  (_) => throw UnimplementedError('Override in main()'),
);

// — IAP / Pro —
final purchaseServiceProvider =
    ChangeNotifierProvider<PurchaseService>((ref) => PurchaseService());

final isProProvider = Provider<bool>((ref) {
  return ref.watch(purchaseServiceProvider).isProUser;
});

// — Documents —
final documentBoxProvider = Provider<Box<ScannedDocument>>(
  (_) => throw UnimplementedError('Override in main()'),
);

final documentStoreProvider = Provider<DocumentStore>((ref) {
  return DocumentStore(ref.watch(documentBoxProvider));
});

// — Settings —
final settingsBoxProvider = Provider<Box<AppSettings>>(
  (_) => throw UnimplementedError('Override in main()'),
);

final settingsProvider = Provider<AppSettings>((ref) {
  final box = ref.watch(settingsBoxProvider);
  return box.get('settings') ?? AppSettings();
});

// — Language —
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  // Detect device locale as fallback
  final deviceLocale = WidgetsBinding.instance.platformDispatcher.locale;
  final fallback = kSupportedLocales.firstWhere(
    (l) => l.languageCode == deviceLocale.languageCode,
    orElse: () => const Locale('en'),
  );
  return LocaleNotifier(prefs, fallback: fallback);
});

// — Enhance —
final enhanceServiceProvider = Provider<EnhanceService>((_) => EnhanceService());

// — Review append mode —
// Holds the existing page paths from a ReviewPagesScreen when the user taps
// "+ Trang" to add more pages. EnhanceScreen reads this on apply: if non-null,
// it prepends these pages to the newly processed ones before navigating to
// /review, so the full merged list is shown instead of only the new pages.
final reviewSessionPagesProvider = StateProvider<List<String>?>((ref) => null);
