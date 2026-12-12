# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Free PDF Scanner** — A Flutter mobile app for iOS and Android. Local-first document scanner: no watermark, no sign-in, no subscription pressure. Core promise: open app → scan → export clean PDF → share in under 20 seconds.

PRD: `Free-PDF-Scanner-PRD-UXUI.md` (read before any product decision).

---

## Commands

```bash
# Setup
flutter pub get

# Run
flutter run                          # debug on connected device
flutter run --release                # release mode
flutter run -d chrome                # web (for UI dev only)

# Build
flutter build apk --release          # Android APK
flutter build appbundle --release    # Android AAB (Play Store)
flutter build ipa --release          # iOS (requires Mac + Xcode)

# Test
flutter test                         # all unit/widget tests
flutter test test/unit/              # unit tests only
flutter test test/widget/            # widget tests only
flutter test --coverage              # with coverage report

# Code gen (run after changing models, routes, or l10n)
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n                     # regenerate ARB localizations

# Lint & format
flutter analyze
dart format lib/ test/
```

---

## Architecture

Clean Architecture with feature-sliced folders. No global state at the app level — each feature owns its state.

```
lib/
  app/                    # App bootstrap: MaterialApp, router, theme, DI setup
  core/
    ads/                  # AdManager: banner, interstitial, frequency control
    iap/                  # PurchaseService: remove-ads product, restore
    permissions/          # PermissionService: camera, storage
    storage/              # LocalStorage: path_provider wrappers, file ops
    pdf/                  # PdfBuilder: assembles pages into PDF with compression presets
    theme/                # AppTheme, AppColors, AppTextStyles
    l10n/                 # ARB files, generated Localizations class
    router/               # AppRouter (go_router): all named routes
    utils/                # Date formatting, filename generation, size formatting
  features/
    scan/                 # Camera screen, edge detection, auto-capture
      platform/           # Platform channels to native scanner SDKs
    crop/                 # Corner drag, magnifier, perspective correct
    enhance/              # Filter picker (Original/Clean/B&W/Grayscale), image processing
    review/               # Multi-page review, reorder, delete page
    export/               # Export sheet, compression preset selector, share/save
    documents/            # Home screen, document list, search, sort
    settings/             # Settings screen, privacy info, remove-ads entry point
    premium/              # Remove-ads purchase screen, IAP restore
    onboarding/           # First-export post-scan value statement (one screen only)
  main.dart
```

### State Management

Use **Riverpod** (v2+, code-gen syntax with `@riverpod`). Each feature has its own providers file (`scan_provider.dart`, `documents_provider.dart`, etc.). No global mutable state outside providers.

### Navigation

**go_router** with named routes. All routes defined in `core/router/app_router.dart`. Use `pushNamed` / `goNamed`. Pass scan session state via router extras, not global state.

### Data Layer

- **Metadata DB:** `drift` (type-safe SQLite). Schema in `core/storage/database.dart`. Tables: `documents`, `pages`.
- **Files:** Raw images and PDFs stored in app documents directory via `path_provider`. Paths stored in DB.
- **No backend.** App must work fully offline after install.

---

## Key Libraries

| Purpose | Package |
|---|---|
| State management | `riverpod` + `flutter_riverpod` + `riverpod_annotation` |
| Navigation | `go_router` |
| Local DB | `drift` + `sqlite3_flutter_libs` |
| PDF generation | `pdf` + `printing` |
| Image processing | `image` (Dart) |
| File paths | `path_provider` |
| In-app purchase | `purchases_flutter` (RevenueCat) |
| Ads | `google_mobile_ads` |
| Crash reporting | `firebase_crashlytics` |
| Permissions | `permission_handler` |
| Localization | `flutter_localizations` + `intl` |
| File sharing | `share_plus` |
| Gallery import | `image_picker` |

### Native Scanner Bridges (Platform Channels)

**Android** — Google ML Kit Document Scanner API (`com.google.android.gms:play-services-mlkit-document-scanner`). Handles edge detection, perspective correction, and multi-page capture natively. Flutter calls it via a method channel in `features/scan/platform/android_scanner_channel.dart`.

**iOS** — `VNDocumentCameraViewController` (VisionKit, iOS 13+). Called via a method channel in `features/scan/platform/ios_scanner_channel.dart`. Returns JPEG page images.

Both channels return a list of image file paths. Flutter-side code handles everything after capture (enhancement, PDF assembly, storage).

---

## Monetization Integration

### Ads (AdMob via `google_mobile_ads`)

Rules enforced in `core/ads/ad_manager.dart`:
- **Allowed:** banner on home screen, interstitial after successful export (starting from 2nd export), native ad in document list.
- **Blocked:** no ad before camera opens, between scan pages, before save, or covering preview.
- Interstitial cooldown: minimum 3 minutes between full-screen ads.
- Frequency: no interstitial on first successful export.
- GDPR consent via UMP SDK bundled with `google_mobile_ads` — must initialize before showing ads.

### In-App Purchase (RevenueCat)

Product: `remove_ads_lifetime` — one-time non-consumable. `PurchaseService` in `core/iap/` wraps RevenueCat. After purchase, `AdsEnabled` riverpod provider returns `false` permanently (cached in SharedPreferences). Restore purchases must work without internet using RevenueCat's offline cache.

---

## Localization

ARB files in `lib/core/l10n/arb/`. Supported languages (Phase 1): `en`, `vi`. Add Phase 2 languages via new ARB files.

Key copy constraints from PRD:
- Camera permission rationale: plain language, no legalese.
- Empty state: `"Scan your first document"` (not marketing copy).
- Export success must show: `"No watermark added"`.
- Remove-ads screen must NOT use fake countdowns or dark patterns.

---

## Onboarding

**Single screen only**, shown after first successful PDF export (not before). Screen shows: `"Free scans. No watermark. Documents stay on your device."` with a dismiss button. Never block scanning. Never show before first scan.

---

## Image Enhancement Filters

Implemented in `features/enhance/` using the `image` Dart package:

| Filter | Processing |
|---|---|
| Original | No processing |
| Clean | Adaptive threshold + contrast boost + background whitening |
| B&W | Grayscale + high contrast threshold |
| Grayscale | Desaturate only |

Enhancement must not remove stamps, signatures, handwriting, or colored marks. Always keep Original available. Default filter for text documents: **Clean**.

---

## PDF Export

`core/pdf/pdf_builder.dart` assembles pages using the `pdf` package.

Compression presets map to JPEG quality settings:

| Preset | JPEG Quality | Target size/page |
|---|---|---|
| Best Quality | 95 | ~500 KB |
| Balanced (default) | 80 | ~200 KB |
| Small File | 60 | ~100 KB |
| Email Size | 40 | ~50 KB |

Show estimated file size in export sheet before user confirms. Auto-generate filename as `Scan_YYYY-MM-DD_HH-mm.pdf`. No watermark on any export tier.

---

## Privacy Rules

- No document content leaves the device (MVP).
- Camera and storage permission rationale shown in plain language.
- Privacy policy: static page served from privacy URL, opened in in-app WebView or system browser.
- `firebase_crashlytics` configured to exclude breadcrumbs containing file paths.
- `google_mobile_ads` UMP consent must be shown for EEA users before any ad loads.
- Data Safety / App Privacy disclosures must match the SDK list exactly.

---

## Phase Roadmap Context

**Phase 1 (MVP — current):** Camera scan, auto/manual crop, 4 filters, multi-page PDF, compression, share, local docs, ads, remove-ads IAP, en+vi l10n.

**Phase 2:** More l10n, document search, gallery import, OCR for smart filenames, ID/receipt/homework modes, in-app rating prompt (only after successful exports).

**Phase 3:** OCR + searchable PDF, PDF password, cloud backup (opt-in only).

Do not build Phase 2/3 features until Phase 1 metrics are healthy. Phase 2 starts when D7 retention and rating targets are met.

---

## Ad & IAP Placement Rules (Enforced in Code)

`AdManager` must gate every ad call:
1. Check `PurchaseService.isAdFree` — skip all ads if true.
2. Check `AdFrequencyController.canShow(AdType)` — enforce cooldown.
3. Interstitial: only callable from `ExportSuccessScreen`, never from scan/crop/enhance/review screens.
4. Banner: shown only on `DocumentsScreen` (home). Hidden during any active scan session.

---

## Development Workflow

This project uses a structured PM → Build → QA loop. Always follow this process.

### Key Files

| File | Purpose |
|---|---|
| `docs/qa/BUG_LOG.md` | All QA findings, round by round, with P1/P2/P3 priority |
| `docs/qa/GAP_ANALYSIS.md` | Pre-execution gap analysis vs plans |
| `docs/superpowers/plans/` | Implementation plans (Plan 1–5) with task checklists |

### Bug Priority System

- **P1** — App crash, data loss, broken core flow (scan → export). Fix immediately, block release.
- **P2** — Feature broken or wrong behavior. Fix before QA sign-off.
- **P3** — UI polish, hardcoded strings, minor UX. Fix in batches after P1/P2 clear.

Release gate: **P1 = 0 and P2 = 0**.

### PM Progress Review

**Trigger phrases:** "PM review", "kiểm tra kế hoạch", "tiến độ công việc", "rà soát plan"

When triggered, the PM agent must:
1. Read `git log --oneline -20` to see recent commits
2. Read `docs/qa/BUG_LOG.md` to find open bugs by priority
3. Read `docs/superpowers/plans/` to check plan completion
4. Report: open P1/P2/P3 count, last QA round, next recommended action
5. Propose options: continue fixing bugs OR run next QA round OR build & test

### QA Process

**Trigger phrases:** "chạy QA", "run QA", "QA round", "kiểm tra lỗi"

QA uses static code analysis (no device required unless specified):
1. Read all changed files since last QA round (from git log)
2. Check each screen for: hardcoded strings, missing i18n, broken logic, UI gaps
3. Log findings to `docs/qa/BUG_LOG.md` under a new Round heading
4. Assign P1/P2/P3 to each bug
5. Summarize: new bugs found, open totals by priority

Device QA (ADB): use only when user explicitly requests or when static analysis is insufficient.

### Superpower Workflow — Implementation

**Trigger phrases:** "superpower", "sử dụng superpower", "subagent", "thực hiện plan"

Use `superpowers:subagent-driven-development` skill for all implementation tasks:
1. Extract all tasks from the plan with full text
2. Dispatch one fresh subagent per task (never reuse context)
3. After each implementation: run spec compliance review, then code quality review
4. Fix any issues found before marking task complete
5. After all tasks: `flutter analyze` must pass, `flutter test` must pass

Parallel dispatch is safe when tasks touch different files. Never dispatch parallel subagents to the same file.

### Standard Session Start

When the user asks to continue work or check status (e.g. "rà soát công việc", "tiếp tục", "đang như thế nào"):
1. Run PM Progress Review first (git log + BUG_LOG)
2. Present current state: open bugs, plan completion, suggested next step
3. Wait for user direction before implementing

---

## Color & Theme

Defined in `core/theme/app_colors.dart`:

```dart
background: Color(0xFFF7F8FA)
surface: Color(0xFFFFFFFF)
primary: Color(0xFF147D64)      // green — or 0xFF176BFF (blue variant)
textPrimary: Color(0xFF111827)
textSecondary: Color(0xFF6B7280)
border: Color(0xFFE5E7EB)
success: Color(0xFF10B981)
warning: Color(0xFFF59E0B)
error: Color(0xFFEF4444)
```

Use system font (`-apple-system` on iOS, `Roboto` on Android via Flutter default). No custom fonts to keep APK/IPA size minimal.

---

## Nguyên tắc & đầu ra

- Key feature: quét theo lô nhanh, tiện và luôn không watermark. Mọi quyết định sản phẩm ưu tiên 2 điểm này.
- Không có hệ thống điểm: quét và xuất không giới hạn. Giai đoạn 1 (12/12/2026): miễn phí, không quảng cáo, chỉ có thẻ nhà tài trợ tĩnh. Giai đoạn 2: thêm AI nâng cao chạy trên máy và thu phí thuê bao (cờ paywallEnabled). Các mục Monetization/AdManager phía trên là cũ, theo mục này.
- Quét lô dùng bộ quét nhiều trang Google ML Kit (Android).

- Cập nhật 12/12/2026 (PA_20261212_1931): bỏ thẻ nhà tài trợ; thay bằng ủng hộ tác giả 2/5/10/20 USD (consumable tip_2/5/10/20, không mở khóa gì). Xuất lần 1 hiện đánh giá 5 sao, từ lần 2 mời ủng hộ (PromptPolicy). Bản free = tính năng cơ bản; gói nâng cao 20 USD/năm, dùng thử 7 ngày, tự gia hạn (cờ paywallEnabled).

- Chủ thể (13/12/2026): app thuộc VHS (không phải OSP); bên kiểm soát dữ liệu ghi VHS, tên pháp nhân đầy đủ chờ xác nhận. App có module giới thiệu chéo app VHS và khối cộng đồng.

### Nhật ký nguyên tắc
- 12/12/2026 — thêm 3 nguyên tắc trên theo phương án đã duyệt PA_20261211_2341.
- 12/12/2026 — đổi mô hình thu tiền: miễn phí có tài trợ, sau đó AI thu phí (PA_20261212_1852).
- 12/12/2026 — đổi nhà tài trợ thành ủng hộ tác giả và chốt gói nâng cao 20 USD/năm (PA_20261212_1931).
- 13/12/2026 — đổi chủ thể sang VHS, thêm giới thiệu chéo và cộng đồng (PA_20261213_0053).
