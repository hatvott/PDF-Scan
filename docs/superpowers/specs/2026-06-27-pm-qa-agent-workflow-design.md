# PM Agent + QA Workflow — Design Spec

**Date:** 2026-06-27  
**Status:** Approved  
**Source of truth:** `docs/UXUI-RQ/` (14 screens, Android + iOS HTML mockups + 6 spec docs)

---

## 1. Overview

A single fully-automated Workflow script (`pm-agent-full-build`) that reads the UXUI-RQ specs, closes every gap between current code and the spec, tests on Pixel 6a, and loops until 0 P1/P2 bugs remain. No manual intervention required after launch.

---

## 2. Workflow Architecture (6 Phases)

```
Phase 1  PM Analysis       1 agent   — reads UXUI-RQ + codebase → GAP_ANALYSIS.md
Phase 2  Parallel Exec     14 agents — implement all feature gaps in parallel
Phase 3  Build & Deploy    1 agent   — flutter analyze → build APK → install Pixel 6a
Phase 4  QA Testing        1 agent   — test 14 screens → BUG_LOG.md
Phase 5  Batch Bug Fix     N agents  — one fix agent per bug, parallel
Phase 6  Re-build & Loop   loop      — rebuild → QA → loop until P1=0 AND P2=0
```

**Stop condition:** `P1 = 0 AND P2 = 0` after any QA round. P3 (visual) bugs are logged but do not block.

**Target device:** Pixel 6a, ADB ID `24131JEGR10605`

---

## 3. Feature Gap

### 3.1 Create New (7 items)

| Item | Path |
|---|---|
| PointsService | `lib/core/services/points_service.dart` |
| EnhanceService | `lib/core/services/enhance_service.dart` |
| RemoteConfigService | `lib/core/config/remote_config_service.dart` |
| LanguageService / LocaleNotifier | `lib/core/services/language_service.dart` |
| AI Clean Screen (05) | `lib/features/scan/ai_clean_screen.dart` |
| Earn Points Screen (11) | `lib/features/earn/earn_points_screen.dart` |
| Batch Scan Screen (13) | `lib/features/batch_scan/batch_scan_screen.dart` |
| Batch Review Screen (14) | `lib/features/batch_scan/batch_review_screen.dart` |
| Language Select Screen | `lib/features/onboarding/language_select_screen.dart` |
| DocumentStore (Hive) | `lib/core/storage/document_store.dart` |

### 3.2 Update Existing (9 items)

| Item | Change |
|---|---|
| AdsService / ad_manager.dart | Add RewardedAd (+5đ), RewardedInterstitial (+30đ) |
| PurchaseService | Product `pro_lifetime`, unlocks ads-off + unlimited coins |
| Onboarding Screen | 3 slides + native ad cards + rewarded CTA on slide 3 |
| Home Screen | Action grid, PointsBadge, earn section, native ad card, recent docs |
| Camera Screen (02) | Custom viewfinder (`camera` pkg), points HUD pill, earn nudge strip |
| Enhance Screen (04) | Wire to new EnhanceService, update filter UI |
| Export PDF Screen (07) | Add cost preview strip "N trang · −Nđ · Còn Xđ" |
| Export Success Screen (08) | Transaction card, points spent/remaining, earn CTAs |
| Settings Screen (10) | Auto-approve delay (3s/4s/5s), output quality, language row |
| App Router | Add all new routes + language-select first-launch logic |

### 3.3 Keep As-Is (4 items)

Crop Screen (03), Review Pages Screen (06), Document Detail Screen (09), Privacy Screen (12).

> **Note:** CropScreen currently has no real crop functionality. See Section 6 for the rebuild plan.

### 3.4 Replace (1 item)

Remove Ads Screen → **Pro Screen** (`lib/features/premium/pro_screen.dart`)

---

## 4. Monetization Design

### 4.1 Points System (Free Tier)

| Event | Points |
|---|---|
| Install (one-time) | +`points_install_bonus` (default 100) |
| Watch short ad | +`points_short_ad_reward` (default 5) |
| Watch video clip | +`points_clip_ad_reward` (default 30) |
| Scan 1 page | −`points_per_page_cost` (default 1) |

Rules:
- Cannot scan if `points < pages * pageCost` (unless isPro)
- Points stored locally in SharedPreferences, never expire
- HUD turns amber when `points < points_low_threshold` (default 10)
- If insufficient → navigate to `/earn-points`

### 4.2 Pro IAP (One-Time Purchase)

- Product ID: `pro_lifetime`
- Price: ~$2.99 (set in App Store / Play Console)
- Unlocks: (1) all ads removed, (2) `canScan()` always returns true (unlimited coins)
- `isProProvider` → bool, cached in SharedPreferences
- Restore purchase works offline via RevenueCat cache

### 4.3 Provider Architecture

```dart
pointsProvider    — StateNotifierProvider<PointsNotifier, int>
isProProvider     — Provider<bool>  (from PurchaseService)
canScanProvider   — Provider<bool>  = isPro || points >= pageCost
adsServiceProvider — Provider<AdsService>  (lazy singleton, skips all loads if isPro)
```

### 4.4 Ad Placements

| Screen | Ad Type | Notes |
|---|---|---|
| Onboarding slides 1–2 | Native promo card | Static, "Được tài trợ" label |
| Onboarding slide 3 | Rewarded CTA | "Xem clip nhận +30đ", pre-loads ad |
| Home | Native banner card | Styled as doc card |
| Camera (idle only) | Earn strip 52px | Teal bg, dismissible ×, "+5đ" |
| Earn Points Screen | Rewarded + Interstitial | User-initiated |
| Export Success | Transaction card | Points spent + remaining + earn CTAs |

**Blocked:** Ad before camera, between scan pages, before save, full-screen interstitial mid-flow.

---

## 5. Firebase Remote Config

All tunable parameters fetched on startup, offline-safe via hardcoded defaults.

### Parameters

| Key | Default | Description |
|---|---|---|
| `points_install_bonus` | 100 | Points granted on first install |
| `points_per_page_cost` | 1 | Points deducted per page scanned |
| `points_short_ad_reward` | 5 | Points earned watching short ad |
| `points_clip_ad_reward` | 30 | Points earned watching video clip |
| `points_low_threshold` | 10 | HUD turns amber below this value |
| `default_auto_approve_delay` | 3 | Batch scan auto-approve delay (seconds) |
| `default_output_quality` | "balanced" | PDF quality: compact / balanced / best |
| `show_earn_strip_camera` | true | Show earn strip in camera screen |
| `enable_batch_scan` | true | Feature flag for batch scan |
| `enable_ai_clean` | false | Feature flag for AI Clean (Phase 2) |
| `admob_rewarded_android` | placeholder | Ad unit ID |
| `admob_clip_android` | placeholder | Ad unit ID |
| `admob_rewarded_ios` | placeholder | Ad unit ID |
| `admob_clip_ios` | placeholder | Ad unit ID |

### Implementation

```
lib/core/config/remote_config_service.dart
  — init(): setDefaults() then fetchAndActivate()
  — Exposed as remoteConfigProvider (Provider<RemoteConfigService>)
  — Override in main() after Firebase.initializeApp()
```

**Init order:** `Firebase.initializeApp()` → `RemoteConfigService.init()` → `PointsService.init()` → app render

---

## 6. Camera + Crop Technology

### Problem with current code

- `CropScreen` has no crop functionality — it is a page review screen only (no corner handles, no perspective transform)
- `AndroidScannerChannel` / `IosScannerChannel` launch system sheets (ML Kit / VisionKit) — no custom UI possible, cannot add Points HUD or earn strip, cannot implement Batch Scan loop

### Chosen Architecture (Option B)

| Layer | Technology | Reason |
|---|---|---|
| Viewfinder | `camera` package | Full UI control — overlay, HUD, earn strip, batch loop |
| Document detection | ML Kit frame streaming | Real-time confidence 0.0→1.0, Android 5+, no APK size impact |
| Perspective correction | `image.copyRectify()` | Pure Dart 4-point warp, zero native dependencies |
| Rotation | `image.copyRotate()` | Pure Dart |
| Batch auto-capture | Same camera stream | Confidence ≥ 0.85 → 1.5s ring countdown → capture |

### Camera Screen Flow

```dart
// 1. CameraController (camera package)
CameraController(cameras.first, ResolutionPreset.high, imageFormatGroup: yuv420)

// 2. Frame stream → ML Kit document bounds detection
_ctrl.startImageStream((CameraImage img) {
  _detector.detectDocumentBounds(InputImage.fromCameraImage(img, ...))
    .then((corners) => _updateConfidence(corners));
});

// 3. confidence >= 0.85 → start capture countdown ring animation
// 4. Auto-capture → CropScreen(imagePath, detectedCorners)
```

### Crop Editor (Screen 03) — Full Rebuild

```dart
// 1. Show source image + 4 draggable corner handles via CustomPainter
// 2. GestureDetector per corner: onPanUpdate → _moveCorner(i, delta)
// 3. Apply perspective warp:
img.copyRectify(image,
  topLeft: corners[0], topRight: corners[1],
  bottomRight: corners[2], bottomLeft: corners[3],
)
// 4. Rotation slider → img.copyRotate(degrees: angle)
```

### Batch Scan Loop (Screen 13)

```
detect confidence ≥ 0.85
  → 1.5s ring countdown animation on shutter
  → auto-capture photo
  → ApprovalCard slides up from bottom
    → 3–5s yellow progress bar (configurable via Remote Config)
    → auto-approve OR user rejects (back to viewfinder)
  → page added to approvedPages list
repeat until user taps "Kết thúc"
  → BatchReviewScreen(approvedPages)
```

---

## 7. Multi-Language Support

### Languages (Phase 1 — 17 locales)

`vi, en, zh, ja, ko, es, fr, de, pt, ru, id, th, ar (RTL), hi, it, tr, nl`

- Arabic requires RTL layout testing (Flutter supports via `Directionality`)
- Default: device locale. Fallback: `en` if device locale not supported.

### New Components

| Item | Path |
|---|---|
| LanguageSelectScreen | `lib/features/onboarding/language_select_screen.dart` |
| LanguageService / LocaleNotifier | `lib/core/services/language_service.dart` |
| 15 new ARB files | `lib/core/l10n/arb/app_*.arb` |

### First Launch Flow

```
App open (first time)
  → detect device locale
  → /language-select (pre-selects matched locale, search + scroll list)
  → /onboarding
  → / (home)
```

### Settings Integration

Settings screen: Language row → modal bottom sheet → select locale → `ref.read(localeProvider.notifier).set(locale)` → app rebuilds immediately.

```dart
// MaterialApp wire-up
locale: ref.watch(localeProvider),
supportedLocales: AppLocalizations.supportedLocales,
localizationsDelegates: AppLocalizations.localizationsDelegates,
```

---

## 8. QA Protocol

### Target

Device: Pixel 6a, ADB ID `24131JEGR10605`, Android only (Phase 1).

### Checklist per Screen (28 checks)

**Render:** no crash, no overflow, correct background color  
**Navigation:** all buttons route correctly, back/close works  
**Points integration:** PointsBadge shows correct value, scan gate blocks when insufficient, deducts correctly, HUD amber when < threshold  
**Ads:** earn strip shows in camera (idle), dismissible, rewarded ad loads and shows, points credited after ad  
**Pro flow:** Pro Screen displays correctly, ads removed after purchase, scan gate bypassed  
**Batch scan (screens 13–14):** ring countdown appears, approval card slides up, auto-approve fires at correct delay, reject returns to camera, cost preview shows correct calculation  

### Bug Log Format

File: `docs/qa/BUG_LOG.md`

```markdown
## Round N — YYYY-MM-DD

### [P1] {Screen} — {Short description}
Screen: {screen number and name}
Steps: {reproduction steps}
Expected: {expected behavior}
Actual: {actual behavior}
File: {lib/path/to/file.dart:line}
Severity: P1 (crash)
```

### Severity Rules

| Severity | Type | Ship impact |
|---|---|---|
| P1 | Crash, white screen, hang | Blocks ship, fix before next round |
| P2 | Wrong behavior, wrong data, wrong navigation | Blocks ship, fix before next round |
| P3 | Visual misalignment, typo, spacing | Logged, does not block |

### QA Execution (ADB)

```bash
flutter install -d 24131JEGR10605
adb logcat -s flutter          # stream logs during test
adb shell input tap <x> <y>    # simulate user taps
adb shell screencap /sdcard/qa.png && adb pull /sdcard/qa.png docs/qa/screenshots/
```

### Stop Condition

Workflow terminates when a QA round produces `P1 = 0 AND P2 = 0`. P3 bugs remain in BUG_LOG.md for future cleanup.

---

## 9. Updated pubspec.yaml Dependencies

```yaml
dependencies:
  # Camera
  camera: ^0.11.0
  google_mlkit_document_scanner: ^0.1.0   # frame-level detection (not system sheet)

  # Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.0

  # Firebase
  firebase_core: (already present)
  firebase_remote_config: ^4.x.x          # NEW
  firebase_crashlytics: (already present)

  # PDF + Image
  pdf: ^3.10.0
  image: ^4.1.0                           # copyRectify() for perspective warp

  # Ads + IAP
  google_mobile_ads: ^4.0.0
  purchases_flutter: ^6.x.x              # RevenueCat

  # State + Routing
  flutter_riverpod: ^2.4.0
  riverpod_annotation: ^2.x.x
  go_router: ^12.0.0

  # i18n
  flutter_localizations:
    sdk: flutter
  intl: ^0.18.0

  # Utilities
  uuid: ^4.0.0
  share_plus: ^7.x.x
  path_provider: ^2.1.0
  permission_handler: ^11.x.x
```

---

## 10. Git Push Workflow & Context Management

### 10.1 Git Commit Strategy

Each executor agent (Phase 2) commits its own changes atomically before returning:

```bash
# Each feature agent ends with:
git add lib/features/<feature>/
git commit -m "feat(<feature>): implement per UXUI-RQ screen <N>"
```

Phase-level pushes:
| After Phase | Action |
|---|---|
| Phase 2 complete | `git push origin main` — push all 14 feature commits |
| Phase 5 complete (each round) | `git push origin main` — push all bug fix commits |
| Workflow done | Final push + tag `git tag qa-pass-round-N` |

### 10.2 Context Management

The Workflow tool runs each `agent()` call in an **isolated context window** — agents do not share context with each other or the orchestrator. This prevents overflow naturally.

Rules enforced in the workflow script:

**Agents return compact summaries, not file contents:**
```js
// BAD — returns full file content, bloats orchestrator context
return { files: allFileContents }

// GOOD — returns structured summary only
return { feature: 'batch_scan', status: 'done', filesChanged: 3, commitHash: 'abc123' }
```

**Phase 1 PM Agent** writes analysis to `docs/qa/GAP_ANALYSIS.md` (file on disk) instead of returning it in memory. Later phases read the file directly — orchestrator never holds the full analysis in memory.

**QA Agent** writes `docs/qa/BUG_LOG.md` to disk. Bug fix agents read only their assigned bug entry — no agent ever loads the full log.

**Log progress via `log()`**, not return values:
```js
log(`Phase 2: ${doneCount}/14 features complete`)
```

**Context reset between QA rounds:**  
Before starting QA Round 2+, the orchestrator runs `/compact` equivalent by only passing the BUG_LOG diff (new bugs vs. previous round) to the QA agent — not the full prior conversation.

**Max agent result size:** Each agent returns ≤ 500 tokens of structured JSON. Anything larger goes to a file on disk with the agent returning just the file path.

### 10.3 Workflow Self-Healing on Context Limit

If a phase's parallel agents hit token limits mid-run, the workflow resumes from the last committed checkpoint (git log is the source of truth for what's done):

```js
// Phase 2 resume logic
const committedFeatures = await agent('List git commits since start of Phase 2', { schema: FEATURES_SCHEMA })
const remaining = ALL_FEATURES.filter(f => !committedFeatures.includes(f))
// Only run agents for uncommitted features
await pipeline(remaining, f => agent(implementPrompt(f), { isolation: 'worktree' }))
```

---

## 12. Decisions Log

| Decision | Choice | Reason |
|---|---|---|
| Workflow type | Fully automated end-to-end | Zero manual intervention |
| Monetization | Points + Pro IAP hybrid | Pro = remove ads + unlimited coins |
| Config | Firebase Remote Config | Change values without app release |
| Camera | `camera` pkg + ML Kit streaming | Full UI control + native detection quality |
| Perspective warp | `image.copyRectify()` | Pure Dart, no APK size impact, works all devices |
| Storage | Hive (not drift/SQLite) | Per UXUI-RQ ARCHITECTURE.md |
| QA device | Pixel 6a Android only | iOS requires Mac, Phase 2 |
| Bug fix strategy | Log all → batch fix → QA round 2 | Efficiency over speed |
| Languages | 17 locales Phase 1 | All major world languages |
| Language screen | Before onboarding, device-locale pre-selected | Best UX |
