# Flutter App Bricks Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a `flutter-app-bricks` mason brick collection (1 core brick + 5 feature bricks) that generates a working, runnable Flutter app scaffold when combined.

**Architecture:** One `flutter_core` brick establishes the full project structure (theme, router, l10n, permissions). Five feature bricks (`flutter_ads`, `flutter_iap`, `flutter_onboarding`, `flutter_terms`, `flutter_local_db`) each inject into well-known extension points — never overwriting existing files. Every brick's `post_gen.dart` hook handles pubspec patching and file injection automatically.

**Tech Stack:** mason CLI, Dart (hooks), Flutter (generated code), Mustache templates, Riverpod v2 (code-gen), go_router, drift, RevenueCat, google_mobile_ads, url_launcher, shared_preferences

---

## File Map

```
~/Documents/Code/flutter-app-bricks/     ← NEW sibling repo (not inside PDF Scan)
  mason.yaml
  bricks/
    flutter_core/
      brick.yaml
      __brick__/
        pubspec.yaml
        analysis_options.yaml
        l10n.yaml
        lib/
          main.dart
          app/app.dart
          app/app_startup.dart
          core/theme/app_colors.dart
          core/theme/app_text_styles.dart
          core/theme/app_theme.dart
          core/router/app_router.dart
          core/l10n/arb/app_en.arb
          core/l10n/arb/app_vi.arb
          core/l10n/l10n.dart
          core/permissions/permission_service.dart
          core/utils/date_formatter.dart
          core/utils/file_size_formatter.dart
          core/utils/filename_generator.dart
      hooks/
        pubspec.yaml     ← hooks deps
        post_gen.dart

    flutter_ads/
      brick.yaml
      __brick__/
        lib/core/ads/
          ad_manager.dart
          ad_frequency_controller.dart
          ad_consent_service.dart
          ads_provider.dart
      hooks/
        pubspec.yaml
        post_gen.dart    ← patches pubspec + app_startup + AndroidManifest + Info.plist

    flutter_iap/
      brick.yaml
      __brick__/
        lib/core/iap/
          purchase_service.dart
          iap_provider.dart
        lib/features/premium/
          remove_ads_screen.dart
          restore_button.dart
      hooks/
        pubspec.yaml
        post_gen.dart    ← patches pubspec + app_startup + app_router

    flutter_onboarding/
      brick.yaml
      __brick__/
        lib/features/onboarding/
          onboarding_screen.dart
          onboarding_provider.dart
      hooks/
        pubspec.yaml
        post_gen.dart    ← patches pubspec + app_router

    flutter_terms/
      brick.yaml
      __brick__/
        lib/features/legal/
          privacy_screen.dart
      hooks/
        pubspec.yaml
        post_gen.dart    ← patches pubspec + app_router

    flutter_local_db/
      brick.yaml
      __brick__/
        lib/core/storage/
          database.dart
          tables/documents_table.dart
          tables/pages_table.dart
          repositories/document_repository.dart
      hooks/
        pubspec.yaml
        post_gen.dart    ← patches pubspec
```

---

## Task 1: Create the Bricks Repo

**Files:**
- Create: `~/Documents/Code/flutter-app-bricks/mason.yaml`

- [ ] **Step 1: Initialize the repo directory**

```bash
mkdir -p ~/Documents/Code/flutter-app-bricks
cd ~/Documents/Code/flutter-app-bricks
git init
```

- [ ] **Step 2: Install mason CLI (if not installed)**

```bash
dart pub global activate mason_cli
mason --version
```
Expected: version number printed (e.g. `0.1.0-dev.xx`)

- [ ] **Step 3: Create `mason.yaml`**

```yaml
# mason.yaml
bricks:
  flutter_core:
    path: bricks/flutter_core
  flutter_ads:
    path: bricks/flutter_ads
  flutter_iap:
    path: bricks/flutter_iap
  flutter_onboarding:
    path: bricks/flutter_onboarding
  flutter_terms:
    path: bricks/flutter_terms
  flutter_local_db:
    path: bricks/flutter_local_db
```

- [ ] **Step 4: Initialize mason**

```bash
mason get
```
Expected: `Resolving bricks...` (will fail until brick directories exist — OK for now)

- [ ] **Step 5: Create brick directories**

```bash
mkdir -p bricks/flutter_core/__brick__/lib
mkdir -p bricks/flutter_core/hooks
mkdir -p bricks/flutter_ads/__brick__/lib/core/ads
mkdir -p bricks/flutter_ads/hooks
mkdir -p bricks/flutter_iap/__brick__/lib/core/iap
mkdir -p bricks/flutter_iap/__brick__/lib/features/premium
mkdir -p bricks/flutter_iap/hooks
mkdir -p bricks/flutter_onboarding/__brick__/lib/features/onboarding
mkdir -p bricks/flutter_onboarding/hooks
mkdir -p bricks/flutter_terms/__brick__/lib/features/legal
mkdir -p bricks/flutter_terms/hooks
mkdir -p bricks/flutter_local_db/__brick__/lib/core/storage/tables
mkdir -p bricks/flutter_local_db/__brick__/lib/core/storage/repositories
mkdir -p bricks/flutter_local_db/hooks
```

- [ ] **Step 6: Commit**

```bash
git add .
git commit -m "chore: initialize flutter-app-bricks repo structure"
```

---

## Task 2: `flutter_core` — brick.yaml

**Files:**
- Create: `bricks/flutter_core/brick.yaml`

- [ ] **Step 1: Write brick.yaml**

```yaml
name: flutter_core
description: Core Flutter app scaffold — theme, routing, l10n, permissions
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  app_name:
    type: string
    description: App display name (shown in UI)
    default: My App
    prompt: App display name?
  app_name_snake:
    type: string
    description: Package name in snake_case (no spaces)
    default: my_app
    prompt: Package name (snake_case)?
  bundle_id:
    type: string
    description: iOS bundle ID / Android package name
    default: com.example.my_app
    prompt: Bundle ID (com.company.app)?
  primary_color:
    type: string
    description: Primary color hex WITHOUT the # symbol
    default: "147D64"
    prompt: "Primary color hex (e.g. 147D64)?"
  primary_color_dark:
    type: string
    description: Dark variant hex WITHOUT the # symbol
    default: "0F5C49"
    prompt: "Dark primary color hex (e.g. 0F5C49)?"
  support_email:
    type: string
    description: Support email shown in Settings screen
    default: support@example.com
    prompt: Support email?
```

- [ ] **Step 2: Commit**

```bash
git add bricks/flutter_core/brick.yaml
git commit -m "feat(flutter_core): add brick.yaml with variables"
```

---

## Task 3: `flutter_core` — Root Templates

**Files:**
- Create: `bricks/flutter_core/__brick__/pubspec.yaml`
- Create: `bricks/flutter_core/__brick__/analysis_options.yaml`
- Create: `bricks/flutter_core/__brick__/l10n.yaml`

- [ ] **Step 1: Write `pubspec.yaml` template**

```yaml
name: {{app_name_snake}}
description: {{app_name}}
version: 1.0.0+1
publish_to: none

environment:
  sdk: ">=3.4.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  riverpod: ^2.5.1
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5
  go_router: ^14.2.0
  permission_handler: ^11.3.1
  intl: ^0.19.0
  shared_preferences: ^2.3.1
  # flutter_ads block — flutter_ads brick appends below this line
  # flutter_iap block — flutter_iap brick appends below this line
  # flutter_local_db block — flutter_local_db brick appends below this line
  # flutter_terms block — flutter_terms brick appends below this line

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  build_runner: ^2.4.11
  riverpod_generator: ^2.4.3
  # flutter_local_db dev block — flutter_local_db brick appends below this line

flutter:
  uses-material-design: true
  generate: true
```

- [ ] **Step 2: Write `analysis_options.yaml`**

```yaml
include: package:flutter_lints/flutter.yaml

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_literals_to_create_immutables: true
    avoid_print: true
    use_super_parameters: true
    unnecessary_this: true

analyzer:
  errors:
    invalid_annotation_target: ignore
```

- [ ] **Step 3: Write `l10n.yaml`**

```yaml
arb-dir: lib/core/l10n/arb
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
output-class: AppLocalizations
```

- [ ] **Step 4: Commit**

```bash
git add bricks/flutter_core/__brick__/pubspec.yaml \
        bricks/flutter_core/__brick__/analysis_options.yaml \
        bricks/flutter_core/__brick__/l10n.yaml
git commit -m "feat(flutter_core): add root config templates"
```

---

## Task 4: `flutter_core` — App Entry & Bootstrap

**Files:**
- Create: `bricks/flutter_core/__brick__/lib/main.dart`
- Create: `bricks/flutter_core/__brick__/lib/app/app.dart`
- Create: `bricks/flutter_core/__brick__/lib/app/app_startup.dart`

- [ ] **Step 1: Write `lib/main.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app/app.dart';
import 'app/app_startup.dart';

void main() async {
  await initializeApp();
  runApp(const ProviderScope(child: App()));
}
```

- [ ] **Step 2: Write `lib/app/app.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/router/app_router.dart';
import '../core/theme/app_theme.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    return MaterialApp.router(
      title: '{{app_name}}',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: router,
      localizationsDelegates: const [
        // Feature bricks append localization delegates here.
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('vi'),
      ],
    );
  }
}
```

- [ ] **Step 3: Write `lib/app/app_startup.dart`**

```dart
import 'package:flutter/widgets.dart';

/// App initialization sequence.
/// Feature brick post_gen hooks inject their init steps
/// by replacing the marked comments below — order is:
///   Firebase (if present) → Ads consent → IAP
Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  // FIREBASE_INIT — flutter_firebase injects here
  // ADS_CONSENT_INIT — flutter_ads injects here
  // IAP_INIT — flutter_iap injects here
}
```

- [ ] **Step 4: Commit**

```bash
git add bricks/flutter_core/__brick__/lib/
git commit -m "feat(flutter_core): add app entry and startup template"
```

---

## Task 5: `flutter_core` — Theme Templates

**Files:**
- Create: `bricks/flutter_core/__brick__/lib/core/theme/app_colors.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/theme/app_text_styles.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/theme/app_theme.dart`

- [ ] **Step 1: Create theme directory**

```bash
mkdir -p bricks/flutter_core/__brick__/lib/core/theme
```

- [ ] **Step 2: Write `app_colors.dart`**

Note: Mustache renders `{{primary_color}}` as the hex string the user provided (e.g. `147D64`).

```dart
import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFF{{primary_color}});
  static const primaryDark = Color(0xFF{{primary_color_dark}});
  static const background = Color(0xFFF7F8FA);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF6B7280);
  static const border = Color(0xFFE5E7EB);
  static const success = Color(0xFF10B981);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFEF4444);
}
```

- [ ] **Step 3: Write `app_text_styles.dart`**

```dart
import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static const screenTitle = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static const sectionTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static const body = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );
  static const caption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );
  static const button = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
  );
  static const toolbarLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
}
```

- [ ] **Step 4: Write `app_theme.dart`**

```dart
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 1,
          titleTextStyle: AppTextStyles.screenTitle,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.surface,
            textStyle: AppTextStyles.button,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 52),
          ),
        ),
        dividerColor: AppColors.border,
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primaryDark,
          error: AppColors.error,
        ),
      );
}
```

- [ ] **Step 5: Commit**

```bash
git add bricks/flutter_core/__brick__/lib/core/theme/
git commit -m "feat(flutter_core): add theme templates"
```

---

## Task 6: `flutter_core` — Router Template

**Files:**
- Create: `bricks/flutter_core/__brick__/lib/core/router/app_router.dart`

- [ ] **Step 1: Create router directory**

```bash
mkdir -p bricks/flutter_core/__brick__/lib/core/router
```

- [ ] **Step 2: Write `app_router.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

abstract final class Routes {
  static const home = '/';
  static const settings = '/settings';
  // FEATURE_ROUTES — feature bricks append route constants here
}

@riverpod
GoRouter router(RouterRef ref) {
  return GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(
        path: Routes.home,
        name: 'home',
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('{{app_name}}')),
        ),
      ),
      GoRoute(
        path: Routes.settings,
        name: 'settings',
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: const Text('Settings')),
          body: const Center(child: Text('Settings')),
        ),
      ),
      // FEATURE_ROUTE_ENTRIES — feature bricks append GoRoute entries here
    ],
  );
}
```

- [ ] **Step 3: Commit**

```bash
git add bricks/flutter_core/__brick__/lib/core/router/
git commit -m "feat(flutter_core): add router template"
```

---

## Task 7: `flutter_core` — L10n & Utils Templates

**Files:**
- Create: `bricks/flutter_core/__brick__/lib/core/l10n/arb/app_en.arb`
- Create: `bricks/flutter_core/__brick__/lib/core/l10n/arb/app_vi.arb`
- Create: `bricks/flutter_core/__brick__/lib/core/l10n/l10n.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/permissions/permission_service.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/utils/date_formatter.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/utils/file_size_formatter.dart`
- Create: `bricks/flutter_core/__brick__/lib/core/utils/filename_generator.dart`

- [ ] **Step 1: Create directories**

```bash
mkdir -p bricks/flutter_core/__brick__/lib/core/l10n/arb
mkdir -p bricks/flutter_core/__brick__/lib/core/permissions
mkdir -p bricks/flutter_core/__brick__/lib/core/utils
```

- [ ] **Step 2: Write `arb/app_en.arb`**

```json
{
  "@@locale": "en",
  "appName": "{{app_name}}",
  "scanFirst": "Scan your first document",
  "noSignIn": "No sign-in. No watermark.",
  "scanAction": "Scan",
  "importPhotos": "Import Photos",
  "settings": "Settings",
  "pdfSaved": "PDF saved",
  "noWatermarkAdded": "No watermark added",
  "shareNow": "Share now",
  "cameraPermissionRationale": "Camera access is needed to scan documents.",
  "permissionDeniedTitle": "Camera permission required",
  "permissionDeniedMessage": "Please enable camera access in Settings to scan documents.",
  "openSettings": "Open Settings"
}
```

- [ ] **Step 3: Write `arb/app_vi.arb`**

```json
{
  "@@locale": "vi",
  "appName": "{{app_name}}",
  "scanFirst": "Quét tài liệu đầu tiên của bạn",
  "noSignIn": "Không đăng nhập. Không watermark.",
  "scanAction": "Quét",
  "importPhotos": "Nhập ảnh",
  "settings": "Cài đặt",
  "pdfSaved": "Đã lưu PDF",
  "noWatermarkAdded": "Không thêm watermark",
  "shareNow": "Chia sẻ ngay",
  "cameraPermissionRationale": "Cần quyền truy cập camera để quét tài liệu.",
  "permissionDeniedTitle": "Cần quyền camera",
  "permissionDeniedMessage": "Vui lòng bật quyền truy cập camera trong Cài đặt để quét tài liệu.",
  "openSettings": "Mở Cài đặt"
}
```

- [ ] **Step 4: Write `l10n.dart`**

```dart
export 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

- [ ] **Step 5: Write `permission_service.dart`**

```dart
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<bool> requestCamera() async {
    final status = await Permission.camera.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> requestStorage() async {
    final status = await Permission.storage.request();
    return status == PermissionStatus.granted;
  }

  static Future<bool> isCameraGranted() =>
      Permission.camera.isGranted;

  static Future<void> openSettings() => openAppSettings();
}
```

- [ ] **Step 6: Write `date_formatter.dart`**

```dart
import 'package:intl/intl.dart';

abstract final class DateFormatter {
  static String toFilenameSafe(DateTime dt) =>
      DateFormat('yyyy-MM-dd_HH-mm').format(dt);

  static String toDisplay(DateTime dt) =>
      DateFormat('MMM d, yyyy').format(dt);

  static String toDisplayWithTime(DateTime dt) =>
      DateFormat('MMM d, yyyy · HH:mm').format(dt);
}
```

- [ ] **Step 7: Write `file_size_formatter.dart`**

```dart
abstract final class FileSizeFormatter {
  static String format(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
```

- [ ] **Step 8: Write `filename_generator.dart`**

```dart
import 'date_formatter.dart';

abstract final class FilenameGenerator {
  static String forScan([DateTime? dt]) =>
      'Scan_${DateFormatter.toFilenameSafe(dt ?? DateTime.now())}.pdf';
}
```

- [ ] **Step 9: Commit**

```bash
git add bricks/flutter_core/__brick__/lib/core/
git commit -m "feat(flutter_core): add l10n, permissions, utils templates"
```

---

## Task 8: `flutter_core` — post_gen Hook

**Files:**
- Create: `bricks/flutter_core/hooks/pubspec.yaml`
- Create: `bricks/flutter_core/hooks/post_gen.dart`

- [ ] **Step 1: Write hooks `pubspec.yaml`**

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 2: Write `post_gen.dart`**

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final progress = context.logger.progress('Running flutter pub get');
  try {
    final result = await Process.run(
      'flutter',
      ['pub', 'get'],
      runInShell: true,
    );
    if (result.exitCode != 0) {
      progress.fail('flutter pub get failed');
      context.logger.err(result.stderr.toString());
    } else {
      progress.complete('flutter pub get complete');
    }
  } catch (e) {
    progress.fail('flutter not found: $e');
    context.logger.warn('Run `flutter pub get` manually.');
  }
}
```

- [ ] **Step 3: Commit**

```bash
git add bricks/flutter_core/hooks/
git commit -m "feat(flutter_core): add post_gen hook"
```

---

## Task 9: Test `flutter_core` Brick

- [ ] **Step 1: Run mason get to register bricks**

```bash
# From flutter-app-bricks/ root
mason get
```
Expected: `✓ Got bricks` (or lists resolved bricks)

- [ ] **Step 2: Generate a test app**

```bash
mkdir /tmp/brick_test && cd /tmp/brick_test
mason make flutter_core \
  --app_name "Test App" \
  --app_name_snake "test_app" \
  --bundle_id "com.example.test_app" \
  --primary_color "176BFF" \
  --primary_color_dark "1256CC" \
  --support_email "test@example.com"
```
Expected: Files generated + `flutter pub get` runs successfully.

- [ ] **Step 3: Verify critical files exist**

```bash
ls lib/main.dart lib/app/app.dart lib/app/app_startup.dart \
   lib/core/theme/app_colors.dart lib/core/router/app_router.dart \
   lib/core/l10n/arb/app_en.arb pubspec.yaml l10n.yaml
```
Expected: All files printed (no "No such file" errors)

- [ ] **Step 4: Verify color substitution**

```bash
grep "0xFF176BFF" lib/core/theme/app_colors.dart
```
Expected: Line with `static const primary = Color(0xFF176BFF);`

- [ ] **Step 5: Run flutter analyze**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter analyze
```
Expected: `No issues found!`

- [ ] **Step 6: Back in bricks repo, commit passing test note**

```bash
cd ~/Documents/Code/flutter-app-bricks
git commit --allow-empty -m "test(flutter_core): verified generation + analyze clean"
```

---

## Task 10: `flutter_ads` Brick

**Files:**
- Create: `bricks/flutter_ads/brick.yaml`
- Create: `bricks/flutter_ads/__brick__/lib/core/ads/ad_manager.dart`
- Create: `bricks/flutter_ads/__brick__/lib/core/ads/ad_frequency_controller.dart`
- Create: `bricks/flutter_ads/__brick__/lib/core/ads/ad_consent_service.dart`
- Create: `bricks/flutter_ads/__brick__/lib/core/ads/ads_provider.dart`
- Create: `bricks/flutter_ads/hooks/pubspec.yaml`
- Create: `bricks/flutter_ads/hooks/post_gen.dart`

- [ ] **Step 1: Write `brick.yaml`**

```yaml
name: flutter_ads
description: AdMob banner + interstitial with UMP GDPR consent
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  admob_android_id:
    type: string
    description: AdMob Android App ID
    default: "ca-app-pub-REPLACE~REPLACE"
    prompt: "AdMob Android App ID?"
  admob_ios_id:
    type: string
    description: AdMob iOS App ID
    default: "ca-app-pub-REPLACE~REPLACE"
    prompt: "AdMob iOS App ID?"
  banner_unit_android:
    type: string
    default: "ca-app-pub-REPLACE/REPLACE"
    prompt: "Banner ad unit ID (Android)?"
  banner_unit_ios:
    type: string
    default: "ca-app-pub-REPLACE/REPLACE"
    prompt: "Banner ad unit ID (iOS)?"
  interstitial_unit_android:
    type: string
    default: "ca-app-pub-REPLACE/REPLACE"
    prompt: "Interstitial ad unit ID (Android)?"
  interstitial_unit_ios:
    type: string
    default: "ca-app-pub-REPLACE/REPLACE"
    prompt: "Interstitial ad unit ID (iOS)?"
```

- [ ] **Step 2: Write `ad_frequency_controller.dart`**

```dart
class AdFrequencyController {
  static const _cooldownMinutes = 3;
  int _exportCount = 0;
  DateTime? _lastInterstitialTime;

  /// Returns true if an interstitial is allowed to show.
  /// Rules: skip first export, enforce 3-min cooldown.
  bool canShowInterstitial() {
    if (_exportCount < 2) return false;
    if (_lastInterstitialTime != null) {
      final elapsed = DateTime.now().difference(_lastInterstitialTime!);
      if (elapsed.inMinutes < _cooldownMinutes) return false;
    }
    return true;
  }

  void recordExport() => _exportCount++;
  void recordInterstitialShown() => _lastInterstitialTime = DateTime.now();
}
```

- [ ] **Step 3: Write `ad_consent_service.dart`**

```dart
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
```

- [ ] **Step 4: Write `ads_provider.dart`**

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final isAdFreeProvider = StateProvider<bool>((ref) => false);

abstract final class AdsPrefs {
  static const _key = 'is_ad_free';

  static Future<bool> load() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  static Future<void> save({required bool value}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }
}
```

- [ ] **Step 5: Write `ad_manager.dart`**

```dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'ad_frequency_controller.dart';

class AdManager {
  static const _bannerUnitAndroid = '{{banner_unit_android}}';
  static const _bannerUnitIos = '{{banner_unit_ios}}';
  static const _interstitialUnitAndroid = '{{interstitial_unit_android}}';
  static const _interstitialUnitIos = '{{interstitial_unit_ios}}';

  static String get _bannerUnit =>
      defaultTargetPlatform == TargetPlatform.android
          ? _bannerUnitAndroid
          : _bannerUnitIos;

  static String get _interstitialUnit =>
      defaultTargetPlatform == TargetPlatform.android
          ? _interstitialUnitAndroid
          : _interstitialUnitIos;

  final _frequencyController = AdFrequencyController();
  bool _isAdFree = false;
  InterstitialAd? _preloadedInterstitial;

  void setAdFree(bool value) => _isAdFree = value;
  void recordExport() => _frequencyController.recordExport();

  Future<BannerAd?> loadBannerAd(AdSize size) async {
    if (_isAdFree) return null;
    final completer = Completer<BannerAd?>();
    BannerAd(
      adUnitId: _bannerUnit,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) => completer.complete(ad as BannerAd),
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          completer.complete(null);
        },
      ),
    ).load();
    return completer.future;
  }

  /// Call only from ExportSuccessScreen.
  Future<void> showInterstitialIfEligible() async {
    if (_isAdFree) return;
    if (!_frequencyController.canShowInterstitial()) return;

    await InterstitialAd.load(
      adUnitId: _interstitialUnit,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.show();
          _frequencyController.recordInterstitialShown();
        },
        onAdFailedToLoad: (_) {},
      ),
    );
  }
}
```

- [ ] **Step 6: Write hooks `pubspec.yaml`**

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 7: Write `post_gen.dart`** — patches 4 files

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final vars = context.vars;

  await _patchPubspec();
  await _patchAppStartup();
  await _patchAndroidManifest(vars['admob_android_id'] as String);
  await _patchInfoPlist(vars['admob_ios_id'] as String);

  final progress = context.logger.progress('Running flutter pub get');
  final result = await Process.run('flutter', ['pub', 'get'], runInShell: true);
  result.exitCode == 0
      ? progress.complete()
      : progress.fail(result.stderr.toString());
}

Future<void> _patchPubspec() async {
  final file = File('pubspec.yaml');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '  # flutter_ads block — flutter_ads brick appends below this line';
  const addition = '''  google_mobile_ads: ^5.1.0''';
  content = content.replaceFirst(marker, '$marker\n$addition');
  file.writeAsStringSync(content);
}

Future<void> _patchAppStartup() async {
  final file = File('lib/app/app_startup.dart');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '  // ADS_CONSENT_INIT — flutter_ads injects here';
  const addition = '''  await AdConsentService.initialize();''';
  const import = "import '../core/ads/ad_consent_service.dart';";
  if (!content.contains('AdConsentService')) {
    content = "$import\n$content";
    content = content.replaceFirst(marker, '$addition\n  $marker');
    file.writeAsStringSync(content);
  }
}

Future<void> _patchAndroidManifest(String appId) async {
  final file = File('android/app/src/main/AndroidManifest.xml');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '<application';
  final metaTag = '''
        <meta-data
            android:name="com.google.android.gms.ads.APPLICATION_ID"
            android:value="$appId"/>''';
  if (!content.contains('APPLICATION_ID')) {
    content = content.replaceFirst(marker, '$marker\n$metaTag');
    file.writeAsStringSync(content);
  }
}

Future<void> _patchInfoPlist(String appId) async {
  final file = File('ios/Runner/Info.plist');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '<dict>';
  final entry = '''
\t<key>GADApplicationIdentifier</key>
\t<string>$appId</string>''';
  if (!content.contains('GADApplicationIdentifier')) {
    content = content.replaceFirst(marker, '$marker\n$entry');
    file.writeAsStringSync(content);
  }
}
```

- [ ] **Step 8: Commit**

```bash
git add bricks/flutter_ads/
git commit -m "feat(flutter_ads): add AdMob brick with UMP consent + post_gen patcher"
```

---

## Task 11: `flutter_iap` Brick

**Files:**
- Create: `bricks/flutter_iap/brick.yaml`
- Create: `bricks/flutter_iap/__brick__/lib/core/iap/purchase_service.dart`
- Create: `bricks/flutter_iap/__brick__/lib/core/iap/iap_provider.dart`
- Create: `bricks/flutter_iap/__brick__/lib/features/premium/remove_ads_screen.dart`
- Create: `bricks/flutter_iap/__brick__/lib/features/premium/restore_button.dart`
- Create: `bricks/flutter_iap/hooks/pubspec.yaml`
- Create: `bricks/flutter_iap/hooks/post_gen.dart`

- [ ] **Step 1: Write `brick.yaml`**

```yaml
name: flutter_iap
description: RevenueCat remove-ads lifetime IAP with Remove Ads screen
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  product_id:
    type: string
    default: remove_ads_lifetime
    prompt: "RevenueCat product ID?"
  price_usd:
    type: string
    default: "2.99"
    prompt: "Display price in USD (e.g. 2.99)?"
  revenuecat_android_key:
    type: string
    default: "REPLACE_ANDROID_KEY"
    prompt: "RevenueCat Android public API key?"
  revenuecat_ios_key:
    type: string
    default: "REPLACE_IOS_KEY"
    prompt: "RevenueCat iOS public API key?"
```

- [ ] **Step 2: Write `purchase_service.dart`**

```dart
import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseService {
  static const _productId = '{{product_id}}';
  static const _androidKey = '{{revenuecat_android_key}}';
  static const _iosKey = '{{revenuecat_ios_key}}';
  static const _entitlementId = 'remove_ads';

  static Future<void> initialize() async {
    final apiKey = defaultTargetPlatform == TargetPlatform.android
        ? _androidKey
        : _iosKey;
    await Purchases.configure(PurchasesConfiguration(apiKey));
  }

  static Future<bool> purchaseRemoveAds() async {
    try {
      final offerings = await Purchases.getOfferings();
      final package = offerings.current?.availablePackages.firstWhere(
        (p) => p.storeProduct.identifier == _productId,
        orElse: () => offerings.current!.availablePackages.first,
      );
      if (package == null) return false;
      final info = await Purchases.purchasePackage(package);
      return info.entitlements.active.containsKey(_entitlementId);
    } on PurchasesErrorCode catch (_) {
      return false;
    }
  }

  static Future<bool> restorePurchases() async {
    try {
      final info = await Purchases.restorePurchases();
      return info.entitlements.active.containsKey(_entitlementId);
    } catch (_) {
      return false;
    }
  }

  static Future<bool> get isAdFree async {
    try {
      final info = await Purchases.getCustomerInfo();
      return info.entitlements.active.containsKey(_entitlementId);
    } catch (_) {
      return false;
    }
  }
}
```

- [ ] **Step 3: Write `iap_provider.dart`**

```dart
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
      final result = await PurchaseService.isAdFree;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_cacheKey, result);
      return result;
    } catch (_) {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_cacheKey) ?? false;
    }
  }
}
```

- [ ] **Step 4: Write `remove_ads_screen.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/iap/purchase_service.dart';
import '../../core/iap/iap_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class RemoveAdsScreen extends ConsumerStatefulWidget {
  const RemoveAdsScreen({super.key});

  @override
  ConsumerState<RemoveAdsScreen> createState() => _RemoveAdsScreenState();
}

class _RemoveAdsScreenState extends ConsumerState<RemoveAdsScreen> {
  bool _loading = false;

  Future<void> _purchase() async {
    setState(() => _loading = true);
    final ok = await PurchaseService.purchaseRemoveAds();
    if (!mounted) return;
    if (ok) {
      ref.invalidate(isPurchasedProvider);
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Purchase failed. Try again.')),
      );
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Remove Ads')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Remove Ads Forever', style: AppTextStyles.screenTitle),
              const SizedBox(height: 32),
              const _Row(icon: Icons.block, label: 'Remove all ads'),
              const _Row(icon: Icons.scanner_outlined, label: 'Keep unlimited scans'),
              const _Row(icon: Icons.verified_outlined, label: 'No watermark, always'),
              const _Row(
                  icon: Icons.shopping_bag_outlined,
                  label: 'One-time purchase · No subscription'),
              const Spacer(),
              ElevatedButton(
                onPressed: _loading ? null : _purchase,
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white),
                      )
                    : const Text('Remove Ads · \${{price_usd}}'),
              ),
              const SizedBox(height: 12),
              RestoreButton(onRestored: () => ref.invalidate(isPurchasedProvider)),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Row({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 12),
          Text(label, style: AppTextStyles.body),
        ],
      ),
    );
  }
}
```

- [ ] **Step 5: Write `restore_button.dart`**

```dart
import 'package:flutter/material.dart';
import '../../core/iap/purchase_service.dart';

class RestoreButton extends StatefulWidget {
  final VoidCallback? onRestored;
  const RestoreButton({super.key, this.onRestored});

  @override
  State<RestoreButton> createState() => _RestoreButtonState();
}

class _RestoreButtonState extends State<RestoreButton> {
  bool _loading = false;

  Future<void> _restore() async {
    setState(() => _loading = true);
    final ok = await PurchaseService.restorePurchases();
    if (!mounted) return;
    if (ok) {
      widget.onRestored?.call();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No previous purchase found.')),
      );
    }
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: _loading ? null : _restore,
        child: const Text('Restore Purchase'),
      ),
    );
  }
}
```

- [ ] **Step 6: Write hooks `pubspec.yaml`** (same as flutter_ads hooks)

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 7: Write `post_gen.dart`**

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  await _patchPubspec();
  await _patchAppStartup();
  await _patchRouter();

  final progress = context.logger.progress('Running flutter pub get');
  final result = await Process.run('flutter', ['pub', 'get'], runInShell: true);
  result.exitCode == 0
      ? progress.complete()
      : progress.fail(result.stderr.toString());
}

Future<void> _patchPubspec() async {
  final file = File('pubspec.yaml');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '  # flutter_iap block — flutter_iap brick appends below this line';
  const addition = '  purchases_flutter: ^7.2.0';
  if (!content.contains('purchases_flutter')) {
    content = content.replaceFirst(marker, '$marker\n$addition');
    file.writeAsStringSync(content);
  }
}

Future<void> _patchAppStartup() async {
  final file = File('lib/app/app_startup.dart');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '  // IAP_INIT — flutter_iap injects here';
  const addition = '  await PurchaseService.initialize();';
  const import = "import '../core/iap/purchase_service.dart';";
  if (!content.contains('PurchaseService')) {
    content = "$import\n$content";
    content = content.replaceFirst(marker, '$addition\n  $marker');
    file.writeAsStringSync(content);
  }
}

Future<void> _patchRouter() async {
  final file = File('lib/core/router/app_router.dart');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const routeConstant = "  static const premium = '/premium';";
  const routeConstantMarker =
      '  // FEATURE_ROUTES — feature bricks append route constants here';
  const routeEntry = """      GoRoute(
        path: Routes.premium,
        name: 'premium',
        builder: (context, state) => const RemoveAdsScreen(),
      ),""";
  const routeEntryMarker =
      '      // FEATURE_ROUTE_ENTRIES — feature bricks append GoRoute entries here';
  const importLine =
      "import '../../features/premium/remove_ads_screen.dart';";

  if (!content.contains('RemoveAdsScreen')) {
    content = "$importLine\n$content";
    content = content.replaceFirst(
        routeConstantMarker, '$routeConstant\n  $routeConstantMarker');
    content = content.replaceFirst(
        routeEntryMarker, '$routeEntry\n      $routeEntryMarker');
    file.writeAsStringSync(content);
  }
}
```

- [ ] **Step 8: Commit**

```bash
git add bricks/flutter_iap/
git commit -m "feat(flutter_iap): add RevenueCat brick with Remove Ads screen"
```

---

## Task 12: `flutter_onboarding` Brick

**Files:**
- Create: `bricks/flutter_onboarding/brick.yaml`
- Create: `bricks/flutter_onboarding/__brick__/lib/features/onboarding/onboarding_screen.dart`
- Create: `bricks/flutter_onboarding/__brick__/lib/features/onboarding/onboarding_provider.dart`
- Create: `bricks/flutter_onboarding/hooks/pubspec.yaml`
- Create: `bricks/flutter_onboarding/hooks/post_gen.dart`

- [ ] **Step 1: Write `brick.yaml`**

```yaml
name: flutter_onboarding
description: Post-first-action onboarding screen (shown after first export, never before)
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  headline:
    type: string
    default: "Free scans. No watermark."
    prompt: "Onboarding headline?"
  subline:
    type: string
    default: "Documents stay on your device."
    prompt: "Onboarding subline?"
  cta_text:
    type: string
    default: "Got it"
    prompt: "CTA button text?"
```

- [ ] **Step 2: Write `onboarding_provider.dart`**

```dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'onboarding_provider.g.dart';

@riverpod
class OnboardingSeen extends _$OnboardingSeen {
  static const _key = 'has_seen_onboarding';

  @override
  Future<bool> build() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  Future<void> markSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
    state = const AsyncData(true);
  }
}
```

- [ ] **Step 3: Write `onboarding_screen.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'onboarding_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.document_scanner_outlined,
                size: 72,
                color: AppColors.primary,
              ),
              const SizedBox(height: 32),
              Text(
                '{{headline}}',
                style: AppTextStyles.screenTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                '{{subline}}',
                style: AppTextStyles.body
                    .copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: () async {
                  await ref
                      .read(onboardingSeenProvider.notifier)
                      .markSeen();
                  if (context.mounted) Navigator.of(context).pop();
                },
                child: const Text('{{cta_text}}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Write hooks `pubspec.yaml`**

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 5: Write `post_gen.dart`**

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  await _patchRouter();
  final progress = context.logger.progress('Running flutter pub get');
  final result = await Process.run('flutter', ['pub', 'get'], runInShell: true);
  result.exitCode == 0 ? progress.complete() : progress.fail(result.stderr.toString());
}

Future<void> _patchRouter() async {
  final file = File('lib/core/router/app_router.dart');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const routeConstant = "  static const onboarding = '/onboarding';";
  const routeConstantMarker =
      '  // FEATURE_ROUTES — feature bricks append route constants here';
  const routeEntry = """      GoRoute(
        path: Routes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),""";
  const routeEntryMarker =
      '      // FEATURE_ROUTE_ENTRIES — feature bricks append GoRoute entries here';
  const importLine =
      "import '../../features/onboarding/onboarding_screen.dart';";

  if (!content.contains('OnboardingScreen')) {
    content = "$importLine\n$content";
    content = content.replaceFirst(
        routeConstantMarker, '$routeConstant\n  $routeConstantMarker');
    content = content.replaceFirst(
        routeEntryMarker, '$routeEntry\n      $routeEntryMarker');
    file.writeAsStringSync(content);
  }
}
```

- [ ] **Step 6: Commit**

```bash
git add bricks/flutter_onboarding/
git commit -m "feat(flutter_onboarding): add post-export onboarding brick"
```

---

## Task 13: `flutter_terms` Brick

**Files:**
- Create: `bricks/flutter_terms/brick.yaml`
- Create: `bricks/flutter_terms/__brick__/lib/features/legal/privacy_screen.dart`
- Create: `bricks/flutter_terms/hooks/pubspec.yaml`
- Create: `bricks/flutter_terms/hooks/post_gen.dart`

- [ ] **Step 1: Write `brick.yaml`**

```yaml
name: flutter_terms
description: Privacy Policy and Terms screens using url_launcher
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  privacy_url:
    type: string
    default: "https://example.com/privacy"
    prompt: "Privacy policy URL?"
  terms_url:
    type: string
    default: ""
    prompt: "Terms of service URL? (leave empty to skip)"
```

- [ ] **Step 2: Write `privacy_screen.dart`**

```dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyScreen extends StatelessWidget {
  static const _url = '{{privacy_url}}';
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.privacy_tip_outlined, size: 56),
              const SizedBox(height: 24),
              const Text(
                'Our Privacy Policy describes how we handle your data.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.open_in_browser),
                label: const Text('View Privacy Policy'),
                onPressed: () => launchUrl(
                  Uri.parse(_url),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

- [ ] **Step 3: Write hooks `pubspec.yaml`**

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 4: Write `post_gen.dart`**

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final vars = context.vars;
  await _patchPubspec();
  await _patchRouter(termsUrl: vars['terms_url'] as String);
  final progress = context.logger.progress('Running flutter pub get');
  final result = await Process.run('flutter', ['pub', 'get'], runInShell: true);
  result.exitCode == 0 ? progress.complete() : progress.fail(result.stderr.toString());
}

Future<void> _patchPubspec() async {
  final file = File('pubspec.yaml');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const marker = '  # flutter_terms block — flutter_terms brick appends below this line';
  const addition = '  url_launcher: ^6.3.0';
  if (!content.contains('url_launcher')) {
    content = content.replaceFirst(marker, '$marker\n$addition');
    file.writeAsStringSync(content);
  }
}

Future<void> _patchRouter({required String termsUrl}) async {
  final file = File('lib/core/router/app_router.dart');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();
  const routeConstantMarker =
      '  // FEATURE_ROUTES — feature bricks append route constants here';
  const routeEntryMarker =
      '      // FEATURE_ROUTE_ENTRIES — feature bricks append GoRoute entries here';
  const importLine = "import '../../features/legal/privacy_screen.dart';";

  var routeConstants = "  static const privacy = '/privacy';";
  var routeEntries = """      GoRoute(
        path: Routes.privacy,
        name: 'privacy',
        builder: (context, state) => const PrivacyScreen(),
      ),""";

  if (!content.contains('PrivacyScreen')) {
    content = "$importLine\n$content";
    content = content.replaceFirst(
        routeConstantMarker, '$routeConstants\n  $routeConstantMarker');
    content = content.replaceFirst(
        routeEntryMarker, '$routeEntries\n      $routeEntryMarker');
    file.writeAsStringSync(content);
  }
}
```

- [ ] **Step 5: Commit**

```bash
git add bricks/flutter_terms/
git commit -m "feat(flutter_terms): add Privacy screen brick with url_launcher"
```

---

## Task 14: `flutter_local_db` Brick

**Files:**
- Create: `bricks/flutter_local_db/brick.yaml`
- Create: `bricks/flutter_local_db/__brick__/lib/core/storage/database.dart`
- Create: `bricks/flutter_local_db/__brick__/lib/core/storage/tables/documents_table.dart`
- Create: `bricks/flutter_local_db/__brick__/lib/core/storage/tables/pages_table.dart`
- Create: `bricks/flutter_local_db/__brick__/lib/core/storage/repositories/document_repository.dart`
- Create: `bricks/flutter_local_db/hooks/pubspec.yaml`
- Create: `bricks/flutter_local_db/hooks/post_gen.dart`

- [ ] **Step 1: Write `brick.yaml`**

```yaml
name: flutter_local_db
description: Drift SQLite database with documents and pages tables
version: 0.1.0+1
environment:
  mason: ">=0.1.0-dev.52 <0.1.0"

vars:
  db_name:
    type: string
    default: app_database
    prompt: "SQLite database filename (without extension)?"
```

- [ ] **Step 2: Write `documents_table.dart`**

```dart
import 'package:drift/drift.dart';

class DocumentsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(max: 255)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get pageCount => integer().withDefault(const Constant(0))();
  TextColumn get pdfPath => text().nullable()();
}
```

- [ ] **Step 3: Write `pages_table.dart`**

```dart
import 'package:drift/drift.dart';
import 'documents_table.dart';

class PagesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get documentId => integer().references(
      DocumentsTable, #id,
      onDelete: KeyAction.cascade)();
  TextColumn get imagePath => text()();
  IntColumn get displayOrder => integer()();
}
```

- [ ] **Step 4: Write `database.dart`**

```dart
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables/documents_table.dart';
import 'tables/pages_table.dart';

part 'database.g.dart';

@DriftDatabase(tables: [DocumentsTable, PagesTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, '{{db_name}}.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
```

- [ ] **Step 5: Write `document_repository.dart`**

```dart
import 'package:drift/drift.dart';
import '../database.dart';

class DocumentRepository {
  final AppDatabase _db;
  DocumentRepository(this._db);

  Future<List<Document>> getAll() =>
      (_db.select(_db.documentsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Stream<List<Document>> watchAll() =>
      (_db.select(_db.documentsTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<int> insert(DocumentsTableCompanion entry) =>
      _db.into(_db.documentsTable).insert(entry);

  Future<void> updateName(int id, String name) =>
      (_db.update(_db.documentsTable)..where((t) => t.id.equals(id)))
          .write(DocumentsTableCompanion(name: Value(name)));

  Future<void> delete(int id) =>
      (_db.delete(_db.documentsTable)..where((t) => t.id.equals(id))).go();
}
```

- [ ] **Step 6: Write hooks `pubspec.yaml`**

```yaml
name: hooks
environment:
  sdk: ">=3.4.0 <4.0.0"
dependencies:
  mason: any
```

- [ ] **Step 7: Write `post_gen.dart`**

```dart
import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  await _patchPubspec();
  final progress = context.logger.progress('Running flutter pub get');
  final result = await Process.run('flutter', ['pub', 'get'], runInShell: true);
  result.exitCode == 0 ? progress.complete() : progress.fail(result.stderr.toString());
  context.logger.info('Run: dart run build_runner build --delete-conflicting-outputs');
}

Future<void> _patchPubspec() async {
  final file = File('pubspec.yaml');
  if (!file.existsSync()) return;
  var content = file.readAsStringSync();

  const depsMarker = '  # flutter_local_db block — flutter_local_db brick appends below this line';
  const depsAddition = '''  drift: ^2.18.0
  sqlite3_flutter_libs: ^0.5.0
  path_provider: ^2.1.3
  path: ^1.9.0''';

  const devMarker = '  # flutter_local_db dev block — flutter_local_db brick appends below this line';
  const devAddition = '''  drift_dev: ^2.18.0''';

  if (!content.contains('drift:')) {
    content = content.replaceFirst(depsMarker, '$depsMarker\n$depsAddition');
    content = content.replaceFirst(devMarker, '$devMarker\n$devAddition');
    file.writeAsStringSync(content);
  }
}
```

- [ ] **Step 8: Commit**

```bash
git add bricks/flutter_local_db/
git commit -m "feat(flutter_local_db): add Drift SQLite brick"
```

---

## Task 15: Integration Test — Run All Bricks Together

This validates that all 6 bricks compose without conflict on a fresh Flutter app.

- [ ] **Step 1: From bricks repo, run mason get**

```bash
cd ~/Documents/Code/flutter-app-bricks
mason get
```
Expected: All 6 bricks resolved.

- [ ] **Step 2: Create integration test directory**

```bash
mkdir /tmp/full_stack_test && cd /tmp/full_stack_test
```

- [ ] **Step 3: Run flutter_core brick**

```bash
mason make flutter_core \
  --app_name "PDF Scanner" \
  --app_name_snake "pdf_scanner" \
  --bundle_id "com.example.pdfscanner" \
  --primary_color "147D64" \
  --primary_color_dark "0F5C49" \
  --support_email "support@example.com"
```
Expected: `✓ Made brick flutter_core`

- [ ] **Step 4: Run all feature bricks**

```bash
mason make flutter_ads \
  --admob_android_id "ca-app-pub-TEST~0000000001" \
  --admob_ios_id "ca-app-pub-TEST~0000000002" \
  --banner_unit_android "ca-app-pub-TEST/0000000001" \
  --banner_unit_ios "ca-app-pub-TEST/0000000002" \
  --interstitial_unit_android "ca-app-pub-TEST/0000000003" \
  --interstitial_unit_ios "ca-app-pub-TEST/0000000004"

mason make flutter_iap \
  --product_id "remove_ads_lifetime" \
  --price_usd "2.99" \
  --revenuecat_android_key "TEST_ANDROID_KEY" \
  --revenuecat_ios_key "TEST_IOS_KEY"

mason make flutter_onboarding \
  --headline "Free scans. No watermark." \
  --subline "Documents stay on your device." \
  --cta_text "Got it"

mason make flutter_terms \
  --privacy_url "https://example.com/privacy" \
  --terms_url ""

mason make flutter_local_db \
  --db_name "pdf_scanner_db"
```
Expected: Each brick completes with `✓ Made brick <name>`

- [ ] **Step 5: Verify pubspec has all deps injected**

```bash
grep -E "google_mobile_ads|purchases_flutter|drift|url_launcher" pubspec.yaml
```
Expected: All 4 packages listed in `dependencies:`

- [ ] **Step 6: Verify app_startup.dart has all init steps**

```bash
grep -E "AdConsentService|PurchaseService" lib/app/app_startup.dart
```
Expected: Both lines present.

- [ ] **Step 7: Verify router has all routes**

```bash
grep -E "premium|onboarding|privacy" lib/core/router/app_router.dart
```
Expected: Route constants and GoRoute entries for all 3 feature screens.

- [ ] **Step 8: Run code generation and analyze**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter analyze
```
Expected: `No issues found!`

- [ ] **Step 9: Commit test result in bricks repo**

```bash
cd ~/Documents/Code/flutter-app-bricks
git commit --allow-empty -m "test: integration test passed — all 6 bricks compose cleanly"
```

---

## Next Step

Plan 2 (`2026-06-24-pdf-scanner-domain.md`) covers applying these bricks to generate the actual Free PDF Scanner app and adding all domain features: camera scan, crop, enhance, review, export, and documents screen.
