# Foundation Services Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build all core services (Points, RemoteConfig, Ads, Pro IAP, Hive storage, Language) that every other plan depends on.

**Architecture:** Each service is a standalone Dart class injected via Riverpod Provider. Services communicate through providers only — no direct cross-service calls. All persistent state uses SharedPreferences (points, locale) or Hive (documents, settings). Firebase Remote Config drives all tunable parameters.

**Tech Stack:** Flutter, Riverpod 2.x (code-gen), SharedPreferences, Hive 2, firebase_remote_config, google_mobile_ads (rewarded), purchases_flutter (RevenueCat), intl/flutter_localizations

---

## File Map

### New files
- `lib/core/config/remote_config_service.dart` — Firebase Remote Config wrapper, all tunable params
- `lib/core/services/points_service.dart` — PointsNotifier, canScan, deduct, add
- `lib/core/services/ads_service.dart` — RewardedAd (+5), RewardedInterstitialAd (+30)
- `lib/core/services/enhance_service.dart` — autoEnhance, toBW, sharpen, grayscale
- `lib/core/services/language_service.dart` — LocaleNotifier, persist locale to SharedPreferences
- `lib/core/storage/document_store.dart` — Hive Box<ScannedDocument>, CRUD
- `lib/core/storage/models/scanned_document.dart` — @HiveType model
- `lib/core/storage/models/app_settings.dart` — @HiveType settings model
- `lib/core/providers/core_providers.dart` — remoteConfigProvider, pointsProvider, isProProvider, canScanProvider, adsServiceProvider, localeProvider, documentStoreProvider, settingsProvider

### Modified files
- `pubspec.yaml` — add firebase_remote_config, hive deps, camera, etc.
- `lib/app/app_startup.dart` — init RemoteConfig, Hive, PointsService in correct order
- `lib/main.dart` — override remoteConfigProvider in ProviderScope
- `lib/core/iap/purchase_service.dart` — change product ID to `pro_lifetime`, update unlock logic

### Test files
- `test/core/services/points_service_test.dart`
- `test/core/services/language_service_test.dart`
- `test/core/config/remote_config_service_test.dart`
- `test/core/storage/document_store_test.dart`

---

## Task 1: Update pubspec.yaml

**Files:**
- Modify: `pubspec.yaml`

- [ ] **Step 1: Update pubspec.yaml with all new dependencies**

```yaml
# pubspec.yaml — full dependencies section
dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter

  # Camera & document scanning
  camera: ^0.11.0
  google_mlkit_document_scanner: ^0.1.0

  # PDF generation
  pdf: ^3.10.0
  printing: ^5.12.0

  # Image processing (copyRectify for perspective warp)
  image: ^4.1.0

  # Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.0
  path_provider: ^2.1.0

  # Firebase
  firebase_core: ^2.27.0
  firebase_crashlytics: ^3.4.9
  firebase_remote_config: ^4.3.8

  # Ads + IAP
  google_mobile_ads: ^4.0.0
  purchases_flutter: ^6.0.0

  # State + Routing
  flutter_riverpod: ^2.4.0
  riverpod_annotation: ^2.3.0
  go_router: ^12.0.0

  # Utilities
  uuid: ^4.0.0
  share_plus: ^7.2.0
  permission_handler: ^11.0.0
  intl: ^0.18.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  hive_generator: ^2.0.1
  build_runner: ^2.4.0
  riverpod_generator: ^2.3.0
  flutter_lints: ^3.0.0
  mockito: ^5.4.0

flutter:
  uses-material-design: true
  generate: true
  assets:
    - assets/images/
```

- [ ] **Step 2: Run pub get**

```bash
flutter pub get
```

Expected: resolves without conflicts.

- [ ] **Step 3: Commit**

```bash
git add pubspec.yaml pubspec.lock
git commit -m "chore: update pubspec — add firebase_remote_config, hive, camera, image deps"
```

---

## Task 2: Hive Data Models

**Files:**
- Create: `lib/core/storage/models/scanned_document.dart`
- Create: `lib/core/storage/models/app_settings.dart`

- [ ] **Step 1: Create ScannedDocument model**

```dart
// lib/core/storage/models/scanned_document.dart
import 'package:hive/hive.dart';

part 'scanned_document.g.dart';

@HiveType(typeId: 0)
class ScannedDocument extends HiveObject {
  @HiveField(0) final String id;
  @HiveField(1)       String name;
  @HiveField(2) final String pdfPath;
  @HiveField(3) final List<String> thumbPaths;
  @HiveField(4) final int pageCount;
  @HiveField(5) final DateTime createdAt;
  @HiveField(6)       int fileSizeBytes;

  ScannedDocument({
    required this.id,
    required this.name,
    required this.pdfPath,
    required this.thumbPaths,
    required this.pageCount,
    required this.createdAt,
    required this.fileSizeBytes,
  });
}
```

- [ ] **Step 2: Create AppSettings model**

```dart
// lib/core/storage/models/app_settings.dart
import 'package:hive/hive.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 1)
class AppSettings extends HiveObject {
  @HiveField(0) int autoApproveDelaySeconds;   // 3, 4, or 5
  @HiveField(1) bool showEarnStripInCamera;
  @HiveField(2) String outputQuality;          // 'compact' | 'balanced' | 'best'

  AppSettings({
    this.autoApproveDelaySeconds = 3,
    this.showEarnStripInCamera = true,
    this.outputQuality = 'balanced',
  });
}
```

- [ ] **Step 3: Run code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

Expected: generates `scanned_document.g.dart` and `app_settings.g.dart`.

- [ ] **Step 4: Commit**

```bash
git add lib/core/storage/models/
git commit -m "feat(storage): add Hive ScannedDocument and AppSettings models"
```

---

## Task 3: RemoteConfigService

**Files:**
- Create: `lib/core/config/remote_config_service.dart`
- Create: `test/core/config/remote_config_service_test.dart`

- [ ] **Step 1: Write failing test**

```dart
// test/core/config/remote_config_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:free_pdf_scanner/core/config/remote_config_service.dart';

class MockRemoteConfig extends Mock implements FirebaseRemoteConfig {}

void main() {
  group('RemoteConfigService', () {
    late MockRemoteConfig mockRc;
    late RemoteConfigService svc;

    setUp(() {
      mockRc = MockRemoteConfig();
      svc = RemoteConfigService(mockRc);
    });

    test('installBonus returns remote config value', () {
      when(mockRc.getInt('points_install_bonus')).thenReturn(200);
      expect(svc.installBonus, 200);
    });

    test('pageCost returns remote config value', () {
      when(mockRc.getInt('points_per_page_cost')).thenReturn(2);
      expect(svc.pageCost, 2);
    });

    test('enableAiClean returns false by default', () {
      when(mockRc.getBool('enable_ai_clean')).thenReturn(false);
      expect(svc.enableAiClean, false);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/core/config/remote_config_service_test.dart
```

Expected: FAIL — `RemoteConfigService` not found.

- [ ] **Step 3: Implement RemoteConfigService**

```dart
// lib/core/config/remote_config_service.dart
import 'package:firebase_remote_config/firebase_remote_config.dart';

class RemoteConfigService {
  final FirebaseRemoteConfig _rc;

  RemoteConfigService(this._rc);

  static const _defaults = <String, dynamic>{
    'points_install_bonus': 100,
    'points_per_page_cost': 1,
    'points_short_ad_reward': 5,
    'points_clip_ad_reward': 30,
    'points_low_threshold': 10,
    'default_auto_approve_delay': 3,
    'default_output_quality': 'balanced',
    'show_earn_strip_camera': true,
    'enable_batch_scan': true,
    'enable_ai_clean': false,
    'admob_rewarded_android': 'ca-app-pub-3940256099942544/5224354917',
    'admob_clip_android': 'ca-app-pub-3940256099942544/5354046379',
    'admob_rewarded_ios': 'ca-app-pub-3940256099942544/1712485313',
    'admob_clip_ios': 'ca-app-pub-3940256099942544/6978759866',
  };

  static Future<RemoteConfigService> create() async {
    final rc = FirebaseRemoteConfig.instance;
    await rc.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: const Duration(hours: 1),
    ));
    await rc.setDefaults(_defaults);
    try {
      await rc.fetchAndActivate();
    } catch (_) {
      // Offline — defaults apply, app continues normally
    }
    return RemoteConfigService(rc);
  }

  // Points
  int get installBonus => _rc.getInt('points_install_bonus');
  int get pageCost => _rc.getInt('points_per_page_cost');
  int get shortAdReward => _rc.getInt('points_short_ad_reward');
  int get clipAdReward => _rc.getInt('points_clip_ad_reward');
  int get lowThreshold => _rc.getInt('points_low_threshold');

  // Settings defaults
  int get defaultAutoApproveDelay => _rc.getInt('default_auto_approve_delay');
  String get defaultOutputQuality => _rc.getString('default_output_quality');

  // Feature flags
  bool get showEarnStripInCamera => _rc.getBool('show_earn_strip_camera');
  bool get enableBatchScan => _rc.getBool('enable_batch_scan');
  bool get enableAiClean => _rc.getBool('enable_ai_clean');

  // Ad unit IDs
  String get rewardedAdUnitAndroid => _rc.getString('admob_rewarded_android');
  String get clipAdUnitAndroid => _rc.getString('admob_clip_android');
  String get rewardedAdUnitIos => _rc.getString('admob_rewarded_ios');
  String get clipAdUnitIos => _rc.getString('admob_clip_ios');
}
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/core/config/remote_config_service_test.dart
```

Expected: PASS (3 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/core/config/ test/core/config/
git commit -m "feat(config): add RemoteConfigService with offline fallback defaults"
```

---

## Task 4: PointsService

**Files:**
- Create: `lib/core/services/points_service.dart`
- Create: `test/core/services/points_service_test.dart`

- [ ] **Step 1: Write failing tests**

```dart
// test/core/services/points_service_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:free_pdf_scanner/core/services/points_service.dart';
import 'package:free_pdf_scanner/core/config/remote_config_service.dart';

class MockRemoteConfigService extends Mock implements RemoteConfigService {}

void main() {
  group('PointsNotifier', () {
    late SharedPreferences prefs;
    late MockRemoteConfigService rc;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
      rc = MockRemoteConfigService();
      when(rc.installBonus).thenReturn(100);
      when(rc.pageCost).thenReturn(1);
      when(rc.lowThreshold).thenReturn(10);
    });

    test('initial state is installBonus when no saved value', () {
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.state, 100);
    });

    test('restores saved value from SharedPreferences', () async {
      await prefs.setInt('scan_points', 42);
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.state, 42);
    });

    test('canScan returns true when points >= pages * pageCost', () {
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.canScan(50), true);
      expect(notifier.canScan(100), true);
      expect(notifier.canScan(101), false);
    });

    test('deductForScan reduces points and persists', () async {
      final notifier = PointsNotifier(prefs, rc);
      await notifier.deductForScan(3);
      expect(notifier.state, 97);
      expect(prefs.getInt('scan_points'), 97);
    });

    test('addPoints increases points and persists', () async {
      final notifier = PointsNotifier(prefs, rc);
      await notifier.addPoints(30);
      expect(notifier.state, 130);
      expect(prefs.getInt('scan_points'), 130);
    });

    test('deductForScan clamps to 0 — never negative', () async {
      SharedPreferences.setMockInitialValues({'scan_points': 2});
      prefs = await SharedPreferences.getInstance();
      final notifier = PointsNotifier(prefs, rc);
      await notifier.deductForScan(5);
      expect(notifier.state, 0);
    });

    test('isLow returns true when points < lowThreshold', () {
      SharedPreferences.setMockInitialValues({'scan_points': 9});
      final notifier = PointsNotifier(prefs, rc);
      expect(notifier.isLow, true);
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/core/services/points_service_test.dart
```

Expected: FAIL — `PointsNotifier` not found.

- [ ] **Step 3: Implement PointsService**

```dart
// lib/core/services/points_service.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/remote_config_service.dart';

class PointsNotifier extends StateNotifier<int> {
  static const _key = 'scan_points';

  final SharedPreferences _prefs;
  final RemoteConfigService _rc;

  PointsNotifier(this._prefs, this._rc)
      : super(_prefs.getInt(_key) ?? _rc.installBonus);

  bool canScan(int pages) => state >= pages * _rc.pageCost;

  bool get isLow => state < _rc.lowThreshold;

  Future<void> deductForScan(int pages) async {
    final next = (state - pages * _rc.pageCost).clamp(0, 999999);
    state = next;
    await _prefs.setInt(_key, next);
  }

  Future<void> addPoints(int amount) async {
    final next = state + amount;
    state = next;
    await _prefs.setInt(_key, next);
  }
}
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/core/services/points_service_test.dart
```

Expected: PASS (7 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/core/services/points_service.dart test/core/services/points_service_test.dart
git commit -m "feat(points): add PointsNotifier with deduct/add/canScan/isLow"
```

---

## Task 5: AdsService

**Files:**
- Create: `lib/core/services/ads_service.dart`

- [ ] **Step 1: Implement AdsService**

```dart
// lib/core/services/ads_service.dart
import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../config/remote_config_service.dart';

class AdsService {
  final RemoteConfigService _rc;

  RewardedAd? _rewardedAd;
  RewardedInterstitialAd? _interstitialAd;

  bool _rewardedLoading = false;
  bool _interstitialLoading = false;

  AdsService(this._rc);

  String get _rewardedAdUnit =>
      Platform.isAndroid ? _rc.rewardedAdUnitAndroid : _rc.rewardedAdUnitIos;

  String get _clipAdUnit =>
      Platform.isAndroid ? _rc.clipAdUnitAndroid : _rc.clipAdUnitIos;

  Future<void> preloadRewardedAd() async {
    if (_rewardedAd != null || _rewardedLoading) return;
    _rewardedLoading = true;
    await RewardedAd.load(
      adUnitId: _rewardedAdUnit,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _rewardedAd = ad;
          _rewardedLoading = false;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Rewarded load failed: $err');
          _rewardedLoading = false;
        },
      ),
    );
  }

  Future<void> preloadClipAd() async {
    if (_interstitialAd != null || _interstitialLoading) return;
    _interstitialLoading = true;
    await RewardedInterstitialAd.load(
      adUnitId: _clipAdUnit,
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
          _interstitialLoading = false;
        },
        onAdFailedToLoad: (err) {
          debugPrint('Clip ad load failed: $err');
          _interstitialLoading = false;
        },
      ),
    );
  }

  /// Shows short ad (~30s). Calls [onEarned] with points to credit.
  Future<void> showRewardedAd({required void Function(int points) onEarned}) async {
    if (_rewardedAd == null) {
      await preloadRewardedAd();
    }
    final ad = _rewardedAd;
    if (ad == null) return;
    _rewardedAd = null;
    await ad.show(onUserEarnedReward: (_, __) => onEarned(_rc.shortAdReward));
    unawaited(preloadRewardedAd()); // pre-load next
  }

  /// Shows video clip (~60s). Calls [onEarned] with points to credit.
  Future<void> showClipAd({required void Function(int points) onEarned}) async {
    if (_interstitialAd == null) {
      await preloadClipAd();
    }
    final ad = _interstitialAd;
    if (ad == null) return;
    _interstitialAd = null;
    await ad.show(onUserEarnedReward: (_, __) => onEarned(_rc.clipAdReward));
    unawaited(preloadClipAd()); // pre-load next
  }

  void dispose() {
    _rewardedAd?.dispose();
    _interstitialAd?.dispose();
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/services/ads_service.dart
git commit -m "feat(ads): add AdsService with rewarded (+5) and clip (+30) ad flows"
```

---

## Task 6: Update PurchaseService → Pro Tier

**Files:**
- Modify: `lib/core/iap/purchase_service.dart`

- [ ] **Step 1: Read current file**

Open `lib/core/iap/purchase_service.dart` and note the current product ID and unlock logic.

- [ ] **Step 2: Update product ID and unlock**

Replace the product identifier and update `isAdFree` to `isProUser` across the file:

```dart
// lib/core/iap/purchase_service.dart
// Key changes only — keep existing RevenueCat boilerplate:

// OLD:
static const _productId = 'remove_ads_lifetime';
bool get isAdFree => _purchases.contains(_productId);

// NEW:
static const _productId = 'pro_lifetime';

/// Pro unlocks: (1) all ads removed, (2) unlimited scan points.
bool get isProUser => _purchases.contains(_productId);

// Keep isAdFree as alias for backwards compatibility in existing screens:
bool get isAdFree => isProUser;
```

Also update the purchase entitlement check in `_setupPurchases()`:

```dart
// After successful purchase or restore:
if (customerInfo.entitlements.active.containsKey('pro')) {
  // Pro is active — both ads and points gate are bypassed
}
```

- [ ] **Step 3: Commit**

```bash
git add lib/core/iap/purchase_service.dart
git commit -m "feat(iap): rename product to pro_lifetime, add isProUser for ads+points bypass"
```

---

## Task 7: DocumentStore (Hive)

**Files:**
- Create: `lib/core/storage/document_store.dart`
- Create: `test/core/storage/document_store_test.dart`

- [ ] **Step 1: Write failing tests**

```dart
// test/core/storage/document_store_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:free_pdf_scanner/core/storage/document_store.dart';
import 'package:free_pdf_scanner/core/storage/models/scanned_document.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

void main() {
  late DocumentStore store;
  late Box<ScannedDocument> box;

  setUpAll(() async {
    // Use in-memory Hive for tests
    Hive.init('/tmp/hive_test');
    Hive.registerAdapter(ScannedDocumentAdapter());
  });

  setUp(() async {
    box = await Hive.openBox<ScannedDocument>('test_docs_${DateTime.now().millisecondsSinceEpoch}');
    store = DocumentStore(box);
  });

  tearDown(() async => box.deleteFromDisk());

  ScannedDocument _doc(String id) => ScannedDocument(
    id: id,
    name: 'Doc $id',
    pdfPath: '/tmp/$id.pdf',
    thumbPaths: ['/tmp/${id}_thumb.jpg'],
    pageCount: 1,
    createdAt: DateTime(2026, 1, 1),
    fileSizeBytes: 1024,
  );

  test('save and retrieve document', () async {
    await store.save(_doc('a'));
    final all = store.getAll();
    expect(all.length, 1);
    expect(all.first.id, 'a');
  });

  test('getAll returns sorted newest first', () async {
    await store.save(ScannedDocument(
      id: 'old', name: 'Old', pdfPath: '', thumbPaths: [],
      pageCount: 1, createdAt: DateTime(2026, 1, 1), fileSizeBytes: 0,
    ));
    await store.save(ScannedDocument(
      id: 'new', name: 'New', pdfPath: '', thumbPaths: [],
      pageCount: 1, createdAt: DateTime(2026, 6, 1), fileSizeBytes: 0,
    ));
    expect(store.getAll().first.id, 'new');
  });

  test('delete removes document', () async {
    await store.save(_doc('a'));
    await store.delete('a');
    expect(store.getAll(), isEmpty);
  });

  test('getById returns null for missing id', () {
    expect(store.getById('missing'), isNull);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/core/storage/document_store_test.dart
```

Expected: FAIL.

- [ ] **Step 3: Implement DocumentStore**

```dart
// lib/core/storage/document_store.dart
import 'package:hive/hive.dart';
import 'models/scanned_document.dart';

class DocumentStore {
  final Box<ScannedDocument> _box;

  const DocumentStore(this._box);

  Future<void> save(ScannedDocument doc) => _box.put(doc.id, doc);

  List<ScannedDocument> getAll() {
    final docs = _box.values.toList();
    docs.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return docs;
  }

  Future<void> delete(String id) => _box.delete(id);

  ScannedDocument? getById(String id) => _box.get(id);

  Future<void> updateName(String id, String newName) async {
    final doc = _box.get(id);
    if (doc == null) return;
    doc.name = newName;
    await doc.save();
  }
}
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/core/storage/document_store_test.dart
```

Expected: PASS (4 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/core/storage/document_store.dart test/core/storage/document_store_test.dart
git commit -m "feat(storage): add DocumentStore (Hive) with CRUD + sorted getAll"
```

---

## Task 8: LanguageService

**Files:**
- Create: `lib/core/services/language_service.dart`
- Create: `test/core/services/language_service_test.dart`

- [ ] **Step 1: Write failing tests**

```dart
// test/core/services/language_service_test.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:free_pdf_scanner/core/services/language_service.dart';

void main() {
  group('LocaleNotifier', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('initial state uses saved locale when present', () async {
      SharedPreferences.setMockInitialValues({'locale': 'ja'});
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('en'));
      expect(notifier.state, const Locale('ja'));
    });

    test('initial state uses fallback when no saved value', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('vi'));
      expect(notifier.state, const Locale('vi'));
    });

    test('setLocale persists to SharedPreferences', () async {
      final prefs = await SharedPreferences.getInstance();
      final notifier = LocaleNotifier(prefs, fallback: const Locale('en'));
      await notifier.setLocale(const Locale('fr'));
      expect(notifier.state, const Locale('fr'));
      expect(prefs.getString('locale'), 'fr');
    });
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

```bash
flutter test test/core/services/language_service_test.dart
```

Expected: FAIL.

- [ ] **Step 3: Implement LocaleNotifier**

```dart
// lib/core/services/language_service.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Supported locales — order determines display order in LanguageSelectScreen.
const kSupportedLocales = [
  Locale('vi'), Locale('en'), Locale('zh'), Locale('ja'), Locale('ko'),
  Locale('es'), Locale('fr'), Locale('de'), Locale('pt'), Locale('ru'),
  Locale('id'), Locale('th'), Locale('ar'), Locale('hi'),
  Locale('it'), Locale('tr'), Locale('nl'),
];

class LocaleNotifier extends StateNotifier<Locale> {
  static const _key = 'locale';
  final SharedPreferences _prefs;

  LocaleNotifier(this._prefs, {required Locale fallback})
      : super(_resolve(_prefs.getString(_key), fallback));

  static Locale _resolve(String? saved, Locale fallback) {
    if (saved == null) return fallback;
    return kSupportedLocales.firstWhere(
      (l) => l.languageCode == saved,
      orElse: () => fallback,
    );
  }

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _prefs.setString(_key, locale.languageCode);
  }
}
```

- [ ] **Step 4: Run tests**

```bash
flutter test test/core/services/language_service_test.dart
```

Expected: PASS (3 tests).

- [ ] **Step 5: Commit**

```bash
git add lib/core/services/language_service.dart test/core/services/language_service_test.dart
git commit -m "feat(i18n): add LocaleNotifier with 17 supported locales + SharedPreferences persist"
```

---

## Task 9: EnhanceService

**Files:**
- Create: `lib/core/services/enhance_service.dart`

- [ ] **Step 1: Implement EnhanceService**

```dart
// lib/core/services/enhance_service.dart
import 'dart:typed_data';
import 'package:image/image.dart' as img;

enum EnhanceFilter { original, auto, sharpen, bw, grayscale }

class EnhanceService {
  /// Returns processed image bytes (JPEG). Returns input unchanged for [EnhanceFilter.original].
  Future<Uint8List> apply(Uint8List inputJpeg, EnhanceFilter filter) async {
    if (filter == EnhanceFilter.original) return inputJpeg;

    final image = img.decodeImage(inputJpeg);
    if (image == null) return inputJpeg;

    final processed = switch (filter) {
      EnhanceFilter.auto      => _autoEnhance(image),
      EnhanceFilter.sharpen   => _sharpen(image),
      EnhanceFilter.bw        => _toBW(image),
      EnhanceFilter.grayscale => img.grayscale(image),
      EnhanceFilter.original  => image,
    };

    return Uint8List.fromList(img.encodeJpg(processed, quality: 92));
  }

  img.Image _autoEnhance(img.Image input) => img.adjustColor(
    input,
    contrast: 1.45,
    brightness: 1.05,
    saturation: 0.0,
  );

  img.Image _sharpen(img.Image input) => img.convolution(input, filter: [
    0, -1,  0,
   -1,  5, -1,
    0, -1,  0,
  ]);

  img.Image _toBW(img.Image input) {
    final gray = img.grayscale(input);
    return img.adjustColor(gray, contrast: 1.6);
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/services/enhance_service.dart
git commit -m "feat(enhance): add EnhanceService (auto/sharpen/b&w/grayscale) using image package"
```

---

## Task 10: Core Providers

**Files:**
- Create: `lib/core/providers/core_providers.dart`

- [ ] **Step 1: Create central providers file**

```dart
// lib/core/providers/core_providers.dart
import 'dart:ui';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/remote_config_service.dart';
import '../services/points_service.dart';
import '../services/ads_service.dart';
import '../services/language_service.dart';
import '../storage/document_store.dart';
import '../storage/models/scanned_document.dart';
import '../storage/models/app_settings.dart';
import '../../core/iap/purchase_service.dart';

// — Injected at startup via ProviderScope.overrides —
final remoteConfigProvider = Provider<RemoteConfigService>(
  (_) => throw UnimplementedError('Override in main()'),
);

final sharedPrefsProvider = Provider<SharedPreferences>(
  (_) => throw UnimplementedError('Override in main()'),
);

// — Points —
final pointsProvider = StateNotifierProvider<PointsNotifier, int>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  final rc = ref.watch(remoteConfigProvider);
  return PointsNotifier(prefs, rc);
});

// — IAP / Pro —
final purchaseServiceProvider = Provider<PurchaseService>((ref) => PurchaseService());

final isProProvider = Provider<bool>((ref) {
  return ref.watch(purchaseServiceProvider).isProUser;
});

// — Scan gate —
final canScanProvider = Provider.family<bool, int>((ref, pages) {
  if (ref.watch(isProProvider)) return true;
  final points = ref.watch(pointsProvider);
  final pageCost = ref.watch(remoteConfigProvider).pageCost;
  return points >= pages * pageCost;
});

// — Ads —
final adsServiceProvider = Provider<AdsService>((ref) {
  final rc = ref.watch(remoteConfigProvider);
  return AdsService(rc);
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
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/providers/core_providers.dart
git commit -m "feat(providers): add core_providers — points, pro, ads, docs, settings, locale"
```

---

## Task 11: Wire Up app_startup.dart and main.dart

**Files:**
- Modify: `lib/app/app_startup.dart`
- Modify: `lib/main.dart`

- [ ] **Step 1: Update app_startup.dart**

```dart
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

  // 1. Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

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
```

- [ ] **Step 2: Update main.dart**

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'app/app_startup.dart';

void main() async {
  final overrides = await initializeApp();
  runApp(ProviderScope(overrides: overrides, child: const FreePdfScannerApp()));
}
```

- [ ] **Step 3: Run flutter analyze**

```bash
flutter analyze
```

Expected: no errors (warnings about unused imports are ok if features not yet wired).

- [ ] **Step 4: Commit**

```bash
git add lib/app/app_startup.dart lib/main.dart
git commit -m "feat(startup): wire RemoteConfig → Hive → SharedPreferences init order, inject providers"
```

---

## Task 12: Run All Tests + Push

- [ ] **Step 1: Run full test suite**

```bash
flutter test
```

Expected: all tests pass.

- [ ] **Step 2: Flutter analyze**

```bash
flutter analyze
```

Expected: no errors.

- [ ] **Step 3: Push to remote**

```bash
git push origin main
```

- [ ] **Step 4: Verify on device**

```bash
flutter run -d 24131JEGR10605 --debug
```

Expected: app launches, no crash. Home screen shows (may be incomplete without Plan 2 screens).

---

## Task 13: Remove drift Dependency (Hive Migration)

**Context:** The codebase previously used `drift` (type-safe SQLite). Plan 1 replaces it with Hive per UXUI-RQ ARCHITECTURE.md. This task explicitly removes drift to prevent runtime conflicts.

**Files:**
- Modify: `pubspec.yaml` — remove drift, drift_flutter, sqlite3_flutter_libs
- Delete: `lib/core/storage/database.dart` (or `lib/core/storage/database.g.dart`) if they exist
- Delete: `lib/core/storage/daos/` directory if it exists
- Modify: any file that imports `drift` → update imports to use `document_store.dart` instead

- [ ] **Step 1: Check for drift files**

```bash
grep -r "import.*drift" lib/ --include="*.dart" -l
```

- [ ] **Step 2: Remove drift from pubspec.yaml**

In `pubspec.yaml`, remove these lines if present:
```yaml
# REMOVE these:
drift: any
drift_flutter: any
sqlite3_flutter_libs: any
```

Also remove from `dev_dependencies` if present:
```yaml
# REMOVE:
drift_dev: any
```

- [ ] **Step 3: Delete drift source files**

```bash
# Delete drift database file if it exists:
rm -f lib/core/storage/database.dart lib/core/storage/database.g.dart
# Delete daos if they exist:
rm -rf lib/core/storage/daos/
```

- [ ] **Step 4: Fix any remaining drift imports**

For each file found in Step 1, replace drift imports with the Hive-based equivalent:
```dart
// REMOVE:
import 'package:drift/drift.dart';
import '../storage/database.dart';

// REPLACE WITH:
import '../storage/document_store.dart';
```

- [ ] **Step 5: flutter pub get + analyze**

```bash
flutter pub get
flutter analyze lib/core/storage/
```

Expected: no drift-related errors.

- [ ] **Step 6: Commit**

```bash
git add pubspec.yaml pubspec.lock lib/
git commit -m "chore(storage): remove drift, migrate to Hive — resolves storage conflict"
```

---

## Notes for Next Plans

**Plan 2 (Camera + Crop)** reads:
- `remoteConfigProvider` for `enableBatchScan`, ad unit IDs
- `pointsProvider` for scan gate check
- `canScanProvider(1)` to check before capture

**Plan 3 (Screens)** reads all providers from `core_providers.dart`.

**Plan 4 (Batch Scan)** reads `settingsProvider.autoApproveDelaySeconds`.

**Plan 5 (i18n)** reads `localeProvider` and wires into MaterialApp.
