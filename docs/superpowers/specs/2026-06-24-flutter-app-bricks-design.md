# Flutter App Bricks — Design Spec

**Date:** 2026-06-24  
**Project:** Free PDF Scanner (first consumer of bricks)  
**Goal:** Mason brick system — generate reusable Flutter app scaffold + optional feature modules. PDF Scanner is the first app generated from this system.

---

## 1. Overview

A collection of mason bricks in a standalone repo `flutter-app-bricks`. One core brick establishes the scaffold; separate feature bricks inject modules without conflicting with each other or the core. PDF Scanner uses all bricks then adds domain-specific features manually.

**Chosen approach:** Core brick + feature bricks (Approach B). One `flutter_core` brick for always-needed scaffold, plus independent `flutter_ads`, `flutter_iap`, `flutter_onboarding`, `flutter_terms`, `flutter_local_db` bricks that can be added selectively per app.

---

## 2. Repo Structure

```
flutter-app-bricks/
  bricks/
    flutter_core/
    flutter_ads/
    flutter_iap/
    flutter_onboarding/
    flutter_terms/
    flutter_local_db/
  mason.yaml
  README.md
```

Each brick follows the standard mason layout:
```
<brick_name>/
  brick.yaml        # metadata + variables
  __brick__/        # Mustache templates
  hooks/
    post_gen.dart   # flutter pub get, file patching
```

---

## 3. `flutter_core` Brick

### Variables

| Variable | Type | Default | Purpose |
|---|---|---|---|
| `app_name` | string | `My App` | Display name |
| `app_name_snake` | string | `my_app` | Dart package name |
| `bundle_id` | string | `com.example.my_app` | iOS bundle / Android package |
| `primary_color` | string | `147D64` | Hex without `#` |
| `primary_color_dark` | string | `0F5C49` | Dark variant hex |
| `support_email` | string | `support@example.com` | Shown in settings |

### Generated Structure

```
lib/
  app/
    app.dart               # MaterialApp + ProviderScope
    app_startup.dart       # Ordered init: Firebase → Ads consent → IAP
  core/
    theme/
      app_colors.dart      # Color(0xFF{{primary_color}}) etc.
      app_text_styles.dart
      app_theme.dart       # ThemeData light + dark
    router/
      app_router.dart      # go_router + Routes constants
    l10n/
      arb/
        app_en.arb
        app_vi.arb
      l10n.dart
    permissions/
      permission_service.dart
    utils/
      date_formatter.dart
      file_size_formatter.dart
      filename_generator.dart
  main.dart
pubspec.yaml               # riverpod, go_router, flutter_localizations, intl, permission_handler
analysis_options.yaml      # strict lints
l10n.yaml
```

### Key Conventions

**`app_startup.dart`** — feature bricks inject their init step here via `post_gen.dart`. Order is fixed: Firebase → Ads consent → IAP. Consent must run before any ad loads.

**`app_router.dart`** — exports a `Routes` constants class. Feature bricks append their named routes here.

**`app_colors.dart`** — generated from `primary_color` and `primary_color_dark` variables. All other colors use PRD-specified fixed values (background `F7F8FA`, surface `FFFFFF`, textPrimary `111827`, etc.).

---

## 4. Feature Bricks

### `flutter_ads`

**Variables:** `admob_android_id`, `admob_ios_id`, `banner_unit_android`, `banner_unit_ios`, `interstitial_unit_android`, `interstitial_unit_ios`

**Generates:**
```
lib/core/ads/
  ad_manager.dart              # Banner + interstitial control
  ad_frequency_controller.dart # 3-min cooldown, skip first export
  ad_consent_service.dart      # UMP GDPR consent
  ads_provider.dart            # Riverpod: isAdFreeProvider
```

**Patches:** Injects AdMob app ID into `AndroidManifest.xml` and `Info.plist`. Appends `google_mobile_ads` to `pubspec.yaml`. Injects `await AdConsentService.initialize()` into `app_startup.dart`.

**Ad placement rules (enforced in `ad_manager.dart`):**
- Banner: `DocumentsScreen` only
- Interstitial: `ExportSuccessScreen` only, skip first export, 3-min cooldown
- Never show during camera/crop/enhance/review

---

### `flutter_iap`

**Variables:** `product_id` (default: `remove_ads_lifetime`), `price_usd`, `revenuecat_android_key`, `revenuecat_ios_key`

**Generates:**
```
lib/core/iap/
  purchase_service.dart        # RevenueCat wrapper
  iap_provider.dart            # Riverpod: isPurchasedProvider
lib/features/premium/
  remove_ads_screen.dart       # Full UI with price_usd variable
  restore_button.dart
```

`remove_ads_screen.dart` copy (no dark patterns, no fake countdowns):
```
Remove all ads
Keep unlimited scans
No watermark, always
One-time purchase · No subscription
{{price_usd}}
[Remove Ads]  [Restore Purchase]
```

**Patches:** Appends `purchases_flutter` to `pubspec.yaml`. Injects `await PurchaseService.initialize()` into `app_startup.dart`. Appends `/premium` route to `app_router.dart`.

---

### `flutter_onboarding`

**Variables:** `headline`, `subline`, `cta_text` (default: `Got it`)

**Generates:**
```
lib/features/onboarding/
  onboarding_screen.dart       # Single screen: headline + subline + CTA
  onboarding_provider.dart     # Riverpod: hasSeenOnboardingProvider
```

**Logic:** Shown after first successful export only. `OnboardingService.markSeen()` writes to SharedPreferences. Never shown before first scan or before first export. Never blocks camera.

**Patches:** Appends `/onboarding` route to `app_router.dart`.

---

### `flutter_terms`

**Variables:** `privacy_url`, `terms_url` (optional, empty = no terms screen)

**Generates:**
```
lib/features/legal/
  privacy_screen.dart          # url_launcher opens privacy_url in system browser
  terms_screen.dart            # Only if terms_url != ""
```

**Patches:** Appends `/privacy` (and `/terms` if applicable) to `app_router.dart`.

---

### `flutter_local_db`

**Variables:** `db_name` (default: `app_database`)

**Generates:**
```
lib/core/storage/
  database.dart                # Drift AppDatabase class + connection
  tables/
    documents_table.dart       # id, name, createdAt, pageCount, pdfPath
    pages_table.dart           # id, documentId, imagePath, order
  repositories/
    document_repository.dart
```

**Patches:** Appends `drift`, `sqlite3_flutter_libs`, `drift_dev`, `build_runner` to `pubspec.yaml`.

---

## 5. Integration Contract

Each feature brick must respect these rules:

| Allowed | Not Allowed |
|---|---|
| Create files under `lib/core/<feature>/` or `lib/features/<feature>/` | Overwrite existing files |
| Append dependencies to `pubspec.yaml` | Remove or modify existing dependencies |
| Append routes to `app_router.dart` | Modify existing routing logic |
| Inject init step into `app_startup.dart` | Reorder existing init steps |
| Patch native config files (AndroidManifest, Info.plist) | Overwrite entire native config files |

Bricks detect conflicts in `post_gen.dart` and abort with manual instructions if a target section is missing or already modified.

---

## 6. PDF Scanner — Full Setup Sequence

```bash
# Core scaffold
mason make flutter_core \
  --app_name "Free PDF Scanner" \
  --app_name_snake "free_pdf_scanner" \
  --bundle_id "com.example.pdfscanner" \
  --primary_color "147D64" \
  --primary_color_dark "0F5C49" \
  --support_email "support@example.com"

# Feature modules
mason make flutter_ads \
  --admob_android_id "ca-app-pub-REPLACE" \
  --admob_ios_id "ca-app-pub-REPLACE" \
  --banner_unit_android "ca-app-pub-REPLACE/REPLACE" \
  --banner_unit_ios "ca-app-pub-REPLACE/REPLACE" \
  --interstitial_unit_android "ca-app-pub-REPLACE/REPLACE" \
  --interstitial_unit_ios "ca-app-pub-REPLACE/REPLACE"

mason make flutter_iap \
  --product_id "remove_ads_lifetime" \
  --price_usd "2.99" \
  --revenuecat_android_key "REPLACE" \
  --revenuecat_ios_key "REPLACE"

mason make flutter_onboarding \
  --headline "Free scans. No watermark." \
  --subline "Documents stay on your device." \
  --cta_text "Got it"

mason make flutter_terms \
  --privacy_url "https://yoursite.com/privacy"

mason make flutter_local_db \
  --db_name "pdf_scanner_db"
```

### Domain Features (manual, after bricks)

Added by developer after generation — not part of any brick (too domain-specific):

```
lib/features/
  scan/
    platform/
      android_scanner_channel.dart   # ML Kit Document Scanner bridge
      ios_scanner_channel.dart       # VisionKit bridge
    scan_screen.dart
    scan_provider.dart
  crop/
  enhance/                           # Original / Clean / B&W / Grayscale
  review/
  export/                            # Compression presets, share
  documents/                         # Home screen, document list
```

---

## 7. Screen Inventory

| Screen | Origin | Notes |
|---|---|---|
| DocumentsScreen | Domain | Home. Banner ad here only. |
| CameraScanScreen | Domain | No ads ever. |
| CropScreen | Domain | No ads ever. |
| EnhanceScreen | Domain | No ads ever. |
| ReviewPagesScreen | Domain | No ads ever. |
| ExportSheet | Domain | No ads ever. |
| ExportSuccessScreen | Domain | Interstitial may show here (from 2nd export). |
| DocumentDetailScreen | Domain | |
| SettingsScreen | Domain | Links to Remove Ads, Privacy. |
| RemoveAdsScreen | `flutter_iap` | No fake countdown, no subscription language. |
| OnboardingScreen | `flutter_onboarding` | Post-first-export only. |
| PrivacyScreen | `flutter_terms` | WebView or url_launcher. |

---

## 8. App Startup Flow

```dart
// app_startup.dart (assembled by brick hooks)
Future<void> initializeApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase: manual setup via `flutterfire configure` (not a brick).
  // Run: dart pub global activate flutterfire_cli && flutterfire configure
  await Firebase.initializeApp();          // present if firebase_options.dart exists
  await AdConsentService.initialize();     // injected by flutter_ads — MUST run before ads
  await PurchaseService.initialize();      // injected by flutter_iap — runs in parallel OK
}
```

---

## 9. What Is NOT In Scope

- Native camera bridge (ML Kit / VisionKit) — domain feature, not brick
- Gallery import — domain feature
- PDF generation (`pdf` package) — domain feature
- OCR — Phase 3
- Cloud sync — Phase 3
- Subscription IAP — intentionally excluded per PRD
