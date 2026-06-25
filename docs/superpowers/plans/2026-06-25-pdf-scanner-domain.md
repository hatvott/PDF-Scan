# Plan 2: PDF Scanner App — Apply Bricks + Domain Features

> **Context:** Plan 1 built the `flutter-app-bricks` mason brick collection at
> `~/Documents/Code/flutter-app-bricks`. Flutter SDK is not installed on this machine,
> so bricks are applied manually (variable substitution by hand). This plan generates
> the complete `c:\Users\ADMIN\Documents\Code\PDF Scan` Flutter project.

**Goal:** Produce a complete, analysis-clean Flutter source tree for the Free PDF Scanner
app, ready to run once Flutter SDK is installed.

**PDF Scanner brick variables:**
- `app_name` = "Free PDF Scanner"
- `app_name_snake` = "free_pdf_scanner"
- `bundle_id` = "com.evotek.freepdfscanner"
- `primary_color` = "147D64"
- `primary_color_dark` = "0F5C49"
- `support_email` = "evotek.ai@gmail.com"
- `db_name` = "pdf_scanner_db"
- `product_id` = "remove_ads_lifetime"
- `price_usd` = "2.99"
- `headline` = "Free scans. No watermark."
- `subline` = "Documents stay on your device."
- `cta_text` = "Got it"
- `privacy_url` = "https://evotek.ai/privacy"
- AdMob / RevenueCat keys = placeholders (replace before release)

---

## Phase 1: Brick Application (Scaffold)

- [x] B1: Root config files — pubspec.yaml, analysis_options.yaml, l10n.yaml
- [x] B2: App entry — main.dart, app/app.dart, app/app_startup.dart
- [x] B3: Theme — core/theme/app_colors.dart, app_text_styles.dart, app_theme.dart
- [x] B4: Router — core/router/app_router.dart (with all feature routes pre-wired)
- [x] B5: L10n / permissions / utils
- [x] B6: flutter_ads — core/ads/ (4 files)
- [x] B7: flutter_iap — core/iap/ + features/premium/ (4 files)
- [x] B8: flutter_onboarding — features/onboarding/ (2 files)
- [x] B9: flutter_terms — features/legal/ (1 file)
- [x] B10: flutter_local_db — core/storage/ (4 files)

## Phase 2: Domain Features

- [ ] D1: Documents feature — home screen, document list, banner ad slot
- [ ] D2: Scan feature — platform channels (ML Kit + VisionKit), scan screen, scan provider
- [ ] D3: Crop feature — crop screen, crop provider
- [ ] D4: Enhance feature — 4 filters, enhance screen, enhance provider
- [ ] D5: Review feature — multi-page review screen, review provider
- [ ] D6: Export feature — compression presets, export sheet, pdf_builder, share
- [ ] D7: Settings screen — links to Remove Ads, Privacy, support email

## Architecture Notes

**Ad placement rules (from CLAUDE.md):**
- Banner: `DocumentsScreen` only
- Interstitial: `ExportSuccessScreen` only, skip first export, 3-min cooldown
- No ads during camera/crop/enhance/review

**Scan flow:** CameraScreen → CropScreen → EnhanceScreen → ReviewScreen → ExportSheet → ExportSuccessScreen

**State:** Riverpod v2 + code-gen (`@riverpod`). Session state passed via router extras, not global.

**Nav:** go_router named routes. All routes in `core/router/app_router.dart`.

**DB:** Drift + sqlite3_flutter_libs. `DocumentRepository` for CRUD.

**PDF:** `pdf` package in `core/pdf/pdf_builder.dart`.
