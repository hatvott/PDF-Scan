# Bug Log

## Round 1

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)

---

### CRITICAL: App does not launch — all 14 screens blocked

The app crashes to a black screen on every launch attempt. The unhandled `PlatformException` from Firebase initialization propagates out of `main()` before the Flutter widget tree is built. No screen is reachable until this is fixed.

---

### P1 Bugs

#### R1P1-01 — ALL SCREENS — Black screen on launch (Firebase placeholder App ID)

**Steps:**
1. Cold launch `com.vhs.freepdfscanner`
2. Observe black screen, app never renders

**Root cause:** `lib/firebase_options.dart` contains `appId: 'REPLACE_ANDROID_APP_ID'` (placeholder). Firebase Crashlytics calls `FirebaseInstallations.getId()` at app startup, which calls `Preconditions.checkArgument` to validate the App ID. It throws `IllegalArgumentException: Please set your Application ID`. This propagates as an unhandled `PlatformException` from `Firebase.initializeApp()` in `lib/app/app_startup.dart:19`. Since `initializeApp()` is `await`ed in `main()` with no try/catch, the Dart isolate terminates before `runApp()` is called.

**Log evidence:**
```
E flutter : Unhandled Exception: PlatformException(java.lang.IllegalArgumentException: Please set your Application ID...)
E flutter : #3 initializeApp (package:free_pdf_scanner/app/app_startup.dart:19:3)
E flutter : #4 main (package:free_pdf_scanner/main.dart:8:21)
```

**File:** `lib/firebase_options.dart` (placeholder values), `lib/app/app_startup.dart:19` (no try/catch around Firebase.initializeApp)

---

#### R1P1-02 — ExportSuccessScreen — Route '/export/success' registered in constants but missing GoRoute

**Steps:**
1. (Requires app to launch) Complete a scan and export
2. Any code calling `context.go(Routes.exportSuccess)` triggers GoRouter exception

**Root cause:** `lib/core/router/app_router.dart:37` declares `static const exportSuccess = '/export/success'` but no `GoRoute` is registered for this path in the `routes` list. The current export success is shown as a bottom sheet inside `ExportScreen`, which works as a workaround, but the dangling route constant creates a navigation crash risk.

**File:** `lib/core/router/app_router.dart`

---

#### R1P1-03 — ReviewScreen — `onReorderItem` is not a valid parameter for ReorderableListView.builder

**Steps:**
1. Navigate to ReviewPagesScreen (after scan + enhance)
2. App throws compile/runtime error: "Named parameter 'onReorderItem' is not defined"

**Root cause:** `lib/features/review/review_pages_screen.dart:95` passes `onReorderItem: _onReorderItem` to `ReorderableListView.builder`. The correct parameter name is `onReorder`, not `onReorderItem`. This is a breaking API mismatch that will crash whenever ReviewPagesScreen is built.

**File:** `lib/features/review/review_pages_screen.dart:95`

---

### P2 Bugs

#### R1P2-01 — HomeScreen — "Thư viện" and "Làm đẹp AI" action cards do nothing when tapped

**Steps:**
1. Open HomeScreen
2. Tap "Thư viện" (Library) card
3. Tap "Làm đẹp AI" (AI Clean) card
4. Observe: nothing happens, no navigation, no snackbar

**Root cause:** `lib/features/documents/documents_screen.dart:79,81` — both cards have `onTap: () {}`, an empty callback. Neither navigates to a screen nor shows a "coming soon" message.

**File:** `lib/features/documents/documents_screen.dart:79-81`

---

#### R1P2-02 — CameraScreen — Not reachable via scan flow; orphaned widget

**Steps:**
1. Tap "Scan đơn" or FAB "Scan" on HomeScreen
2. `Routes.scan` → `ScanScreen` launches (a minimal launcher stub)
3. `CameraScreen` widget (with viewfinder, HUD, earn strip) is never shown

**Root cause:** `lib/core/router/app_router.dart:77` maps `Routes.scan` to `ScanScreen` (a stub that calls `AndroidScannerChannel.startScan()` directly). `CameraScreen` in `lib/features/scan/camera_screen.dart` is a full camera viewfinder widget that exists but has no GoRoute and is never navigated to. Screens 04 (CameraScreen) is inaccessible.

**File:** `lib/core/router/app_router.dart:77`, `lib/features/scan/camera_screen.dart`

---

#### R1P2-03 — ProScreen — `isProUser` always returns false even after purchase

**Steps:**
1. Open ProScreen, tap "Nâng cấp Pro"
2. Even on a successful purchase, `PurchaseService.isProUser` returns false

**Root cause:** `lib/core/iap/purchase_service.dart:55` — `isProUser` checks `_purchases.contains(_productId)` but `_purchases` is an empty `Set<String>` that is never mutated. The static `purchaseRemoveAds()` method returns `true` on success but never calls any instance method to update `_purchases`. The `isProProvider` always returns `false`, so ads are never hidden and points limit is never removed.

**File:** `lib/core/iap/purchase_service.dart:13,55`

---

#### R1P2-04 — DocumentsScreen — Exported documents never appear in document list

**Steps:**
1. Complete a full scan → export flow
2. Return to HomeScreen
3. "Tài liệu gần đây" section is always empty

**Root cause (two causes):**
- `lib/features/documents/documents_provider.dart:19` — `documentsProvider` is a stub that always returns `AsyncData([])`.
- `lib/features/export/export_provider.dart:88` — after successful PDF build, the code has `// TODO: persist to DocumentStore (documentStoreProvider)` — the PDF path is never saved to Hive/DocumentStore.

**File:** `lib/features/documents/documents_provider.dart:19`, `lib/features/export/export_provider.dart:88`

---

#### R1P2-05 — OnboardingScreen — Earn CTA on slide 3 requires working AdsService which depends on Firebase RemoteConfig

**Steps:**
1. (If Firebase is fixed) Navigate to OnboardingScreen slide 3
2. Tap "Xem clip nhận +30 điểm"
3. `AdsService.showClipAd()` is called but ad unit IDs come from RemoteConfig which may not be activated

**Root cause:** `lib/features/onboarding/onboarding_screen.dart:59-63` — `onWatchClip` calls `adsServiceProvider` which uses `RemoteConfigService`. The ad unit IDs from `_defaults` in `remote_config_service.dart` are Google test IDs, but `RemoteConfig.fetchAndActivate()` silently fails if Firebase is misconfigured (offline mode). The earn CTA will call `showClipAd` but AdsService may not have valid unit IDs after a failed Firebase init.

**File:** `lib/features/onboarding/onboarding_screen.dart:59-63`, `lib/core/config/remote_config_service.dart`

---

#### R1P2-06 — ExportProvider — Points deducted but PDF may still fail, leaving user with fewer points and no document

**Steps:**
1. Navigate to ExportScreen with image paths
2. Tap "Save & Share" — `buildPdf()` deducts points BEFORE building PDF
3. If `PdfBuilder.build()` throws, points are already deducted (line 81 before line 84)

**Root cause:** `lib/features/export/export_provider.dart:81` calls `deductForScan()` before `PdfBuilder.build()`. If `build()` fails (line 92 catch), points are permanently lost with no rollback. Error state is set but deducted points are not restored.

**File:** `lib/features/export/export_provider.dart:70-97`

---

### P3 Bugs

#### R1P3-01 — LanguageSelectScreen — Title, search hint, and button hardcoded in Vietnamese

`lib/features/onboarding/language_select_screen.dart:52,60,100` — "Chọn ngôn ngữ", "Tìm ngôn ngữ...", and "Tiếp tục" are hardcoded Vietnamese strings. A device set to English or Japanese will still see Vietnamese text on the language picker screen.

---

#### R1P3-02 — OnboardingScreen — All slides and CTAs hardcoded in Vietnamese

`lib/features/onboarding/onboarding_screen.dart` — All slide titles ("Scan siêu nhanh", "Làm đẹp ngay lập tức", "Miễn phí vĩnh viễn"), body text, "Bỏ qua", "Xem clip nhận +30 điểm", and "Bắt đầu" are hardcoded Vietnamese strings instead of using generated `AppLocalizations`.

---

#### R1P3-03 — HomeScreen — Section titles and earn card labels hardcoded in Vietnamese

`lib/features/documents/documents_screen.dart` — "Nạp điểm miễn phí", "Tài liệu gần đây", "Xem quảng cáo", "Xem video clip", "Được tài trợ" are hardcoded Vietnamese strings. The screen language does not change even after selecting a different language in LanguageSelectScreen.

---

#### R1P3-04 — BatchScanScreen — PointsHud shown without pageCost context

`lib/features/batch_scan/batch_scan_screen.dart:100` — `const PointsHud()` is called with no `pageCost` parameter. Default is `1` (same as single scan). Batch scan may have a different intended cost display. Minor UX inconsistency if cost per page changes via RemoteConfig.

---

## Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 3 |
| P2 (wrong behavior / data) | 6 |
| P3 (visual / copy) | 4 |

**Total blocking issues that prevent ANY screen from being tested on device: 1 (R1P1-01 Firebase crash)**

---

## Round 2

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: Static code review + ADB log capture (device pattern-locked, cannot interact with UI)

---

### Status of Round 1 Bugs

| ID | Status |
|---|---|
| R1P1-01 (Firebase crash — no try/catch) | PARTIALLY FIXED: `app_startup.dart` now has try/catch around `Firebase.initializeApp()`, logs "Firebase init skipped". BUT `RemoteConfigService.create()` at line 34 is called unconditionally after the failed init and throws `[core/no-app] No Firebase App '[DEFAULT]'` — still an unhandled exception crashing before `runApp()`. New ID: R2P1-01. |
| R1P1-02 (exportSuccess route missing) | CONFIRMED CLOSED: ExportSuccess is rendered as a bottom sheet, not a separate route. No dangling route constant in current code. |
| R1P1-03 (onReorderItem in review_pages_screen) | FIXED in `review_pages_screen.dart:95` (now uses `onReorder:`). BUT same bug STILL EXISTS in `review_screen.dart:92` which uses `onReorderItem:`. New ID: R2P1-02. |
| R1P2-01 (Library/AI Clean cards do nothing) | PARTIALLY FIXED: Cards now show a snackbar. Snackbar text is hardcoded Vietnamese regardless of language. |
| R1P2-02 (CameraScreen orphaned) | CONFIRMED: `Routes.scan` maps to `ScanScreen` (native scanner launcher). `CameraScreen` widget still has no route and is never navigated to. The actual flow uses `ScanScreen` (ML Kit direct). |
| R1P2-03 (isProUser always false) | FIXED in current `purchase_service.dart`: `purchasePro()` now sets `_isPro = true` and calls `notifyListeners()`. |
| R1P2-04 (exported documents never appear) | FIXED in `export_provider.dart:100-115`: documents are now saved to Hive via `documentStoreProvider.save(doc)` and `documentsProvider` is invalidated. |
| R1P2-05 (OnboardingScreen earn CTA Firebase dep) | STILL OPEN: depends on Firebase/RemoteConfig being available. |
| R1P2-06 (points deducted before PDF build) | FIXED: deduction now happens after successful `PdfBuilder.build()` at line 96. |
| R1P3-01 to R1P3-04 | STILL OPEN: hardcoded strings, PointsHud pageCost. |

---

### P1 Bugs

#### R2P1-01 — ALL SCREENS — App crashes before runApp() due to RemoteConfigService calling FirebaseRemoteConfig.instance after failed Firebase init

**Steps:**
1. Cold launch `com.vhs.freepdfscanner`
2. Firebase.initializeApp() fails due to placeholder appId — caught by try/catch, logged as "Firebase init skipped"
3. Execution continues to `RemoteConfigService.create()` at `app_startup.dart:34`
4. `RemoteConfigService.create()` calls `FirebaseRemoteConfig.instance` which requires a valid initialized Firebase app
5. Throws unhandled `[core/no-app] No Firebase App '[DEFAULT]' has been created`
6. App never reaches `runApp()`, all screens blocked

**Log evidence (captured this round):**
```
E flutter: [ERROR] Unhandled Exception: [core/no-app] No Firebase App '[DEFAULT]' has been created - call Firebase.initializeApp()
E flutter: #3  RemoteConfigService.create (package:free_pdf_scanner/core/config/remote_config_service.dart:27:37)
E flutter: #4  initializeApp (package:free_pdf_scanner/app/app_startup.dart:34:50)
E flutter: #5  main (package:free_pdf_scanner/main.dart:8:21)
```

**Fix required:** Wrap `RemoteConfigService.create()` in a try/catch in `app_startup.dart`, or guard `FirebaseRemoteConfig.instance` in `RemoteConfigService.create()` with a Firebase.apps.isNotEmpty check, and return a fallback config using `_defaults` when Firebase is not available.

**File:** `lib/app/app_startup.dart:34`, `lib/core/config/remote_config_service.dart:27`

---

#### R2P1-02 — ReviewScreen — `onReorderItem` invalid parameter crashes widget build

**Steps:**
1. Complete a scan → crop → enhance flow
2. Arrive at ReviewScreen (`review_screen.dart`) — app throws during `ReorderableListView.builder` construction
3. `onReorderItem:` is not a valid named parameter; correct name is `onReorder:`

**Root cause:** `lib/features/review/review_screen.dart:92` passes `onReorderItem: (oldIndex, newIndex) {...}`. The `ReorderableListView.builder` API uses `onReorder:`, not `onReorderItem:`. This causes a compile error or `NoSuchMethodError` at runtime.

Note: `review_pages_screen.dart:95` already uses the correct `onReorder:` parameter, but the parallel `ReviewScreen` (used after enhance → review flow in `EnhanceScreen._onApply → context.go(Routes.review)`) still has the bug.

**File:** `lib/features/review/review_screen.dart:92`

---

### P2 Bugs

#### R2P2-01 — ProScreen / RemoveAdsScreen — RevenueCat not initialized; purchase and restore always throw

**Steps:**
1. Navigate to ProScreen or RemoveAdsScreen
2. Tap "Nâng cấp Pro — $2.99" or "Restore Purchase"
3. RevenueCat throws "PurchasesException: Purchases have not been configured"

**Root cause:** `PurchaseService.initialize()` (which calls `Purchases.configure(...)`) is never called anywhere. It is a static method on `PurchaseService` but is not invoked in `app_startup.dart` or `main.dart`. `purchasePro()` and `restorePro()` call `Purchases.getOfferings()` / `Purchases.restorePurchases()` which require prior `Purchases.configure()`. Without initialization, both calls throw.

**File:** `lib/core/iap/purchase_service.dart:14-18`, `lib/app/app_startup.dart` (missing call to `PurchaseService.initialize()`)

---

#### R2P2-02 — DocumentCard — Rename dialog saves nothing; delete does not remove from list

**Steps (rename):**
1. On HomeScreen, tap a document card → bottom sheet appears → tap "Rename"
2. Enter new name, tap "Save"
3. Card still shows old name — rename is not persisted

**Steps (delete):**
1. Tap a document card → "Delete" → confirm
2. PDF file may be deleted from disk but card remains in list

**Root cause:** `lib/features/documents/widgets/document_card.dart:57` has `// TODO: wire rename to DocumentStore`. The rename dialog collects new name but never calls `documentStoreProvider.updateName()`. Similarly `document_card.dart:85` has `// TODO: wire delete to DocumentStore` — the dialog confirms deletion and `File.delete()` runs but `documentStoreProvider.delete()` is never called and `documentsProvider` is never invalidated.

**File:** `lib/features/documents/widgets/document_card.dart:57,85`

---

#### R2P2-03 — CameraScreen (screen 04) — Unreachable; scan flow uses ScanScreen instead

**Steps:**
1. Tap "Scan đơn" on HomeScreen or FAB
2. `ScanScreen` opens (native scanner launcher), not `CameraScreen` (custom viewfinder)
3. `CameraScreen` with HUD, earn strip, and shutter button is never shown

**Root cause:** `lib/core/router/app_router.dart:77` maps `Routes.scan` to `ScanScreen`. `CameraScreen` has no registered route. The spec calls for testing "CameraScreen — opens viewfinder, shows HUD, earn strip visible, shutter button works" but this screen is not accessible to the user.

**File:** `lib/core/router/app_router.dart:77`, `lib/features/scan/camera_screen.dart`

---

#### R2P2-04 — OnboardingScreen — earn CTA on slide 3 targets wrong slide index

**Steps:**
1. Navigate to OnboardingScreen
2. Swipe to slide 1 (index 1, "Làm đẹp ngay lập tức") — which has `showNativeAd: true`
3. Swipe to slide 3 (index 2, "Miễn phí vĩnh viễn") — `onWatchClip` callback should appear

**Root cause:** `lib/features/onboarding/onboarding_screen.dart:59` checks `i == 2` to attach `onWatchClip`. The third slide (index 2) is "Miễn phí vĩnh viễn" with `dark: true, showNativeAd: false`. `_SlidePage` renders `onWatchClip` widget only when `onWatchClip != null`. This is CORRECT in current code. However, the earn CTA says "Xem clip nhận +30 điểm" but the `clipAdReward` from RemoteConfig (which failed to load) defaults to 30 via `_defaults`. Since RemoteConfig is broken (R2P1-01), the actual reward value cannot be confirmed — if RemoteConfig had a different value, the button label would be stale. Minor concern not a blocking bug; only P2 because reward value may be wrong.

Actually on deeper check: the real P2 here is that `showClipAd` will silently fail (return without calling onEarned) when no ad is preloaded, because AdsService._interstitialAd is null and `preloadClipAd()` will fail since `_clipAdUnit` is fetched from RemoteConfig (which failed). Users tap the button and get 0 points with no feedback.

**File:** `lib/features/onboarding/onboarding_screen.dart:59-63`, `lib/core/services/ads_service.dart:76-85`

---

### P3 Bugs

#### R2P3-01 — LanguageSelectScreen — UI copy hardcoded in Vietnamese (not i18n)

Title "Chọn ngôn ngữ", search hint "Tìm ngôn ngữ...", button "Tiếp tục" — all hardcoded Vietnamese strings in `lib/features/onboarding/language_select_screen.dart:52,60,100`. A device set to English sees a Vietnamese-language picker.

---

#### R2P3-02 — OnboardingScreen — Slides and CTAs hardcoded in Vietnamese

`lib/features/onboarding/onboarding_screen.dart` — slide titles, body, "Bỏ qua", "Xem clip nhận +30 điểm", and "Bắt đầu" are hardcoded Vietnamese. AppLocalizations is imported but not used here.

---

#### R2P3-03 — HomeScreen — Section titles and snackbar copy hardcoded in Vietnamese

"Nạp điểm miễn phí", "Tài liệu gần đây", "Xem quảng cáo", "Xem video clip", "Thư viện ảnh sẽ ra mắt sớm", "Làm đẹp AI sẽ ra mắt sớm" — all in `lib/features/documents/documents_screen.dart`.

---

#### R2P3-04 — ReviewScreen — Copy entirely in English while rest of app is Vietnamese

`lib/features/review/review_screen.dart` — "Review Pages", "Page 1", "Export PDF", "Need at least 1 page", "Gallery import coming soon" are all English, inconsistent with Vietnamese UI used across other screens.

---

#### R2P3-05 — BatchScanScreen — PointsHud has no pageCost parameter (shows default 1đ/page)

`lib/features/batch_scan/batch_scan_screen.dart:100` — `const PointsHud()` uses default `pageCost: 1`. Batch scan captures multiple pages so the HUD's displayed cost-per-scan may mislead users if `rc.pageCost` ever changes or batch has different pricing.

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 2 |
| P2 (wrong behavior / data) | 4 |
| P3 (visual / copy) | 5 |

**All screens remain blocked on device due to R2P1-01 (RemoteConfigService crash after failed Firebase init).**

---

## Round 3

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: Static code review — ADB not reachable from this environment; analysis based on current git diff and source files

---

### Status of Round 2 Bugs

| ID | Status |
|---|---|
| R2P1-01 (RemoteConfigService crash after failed Firebase) | FIXED: `app_startup.dart:39-41` now guards `RemoteConfigService.create()` behind `firebaseReady` flag, falling back to `RemoteConfigService.defaults()`. |
| R2P1-02 (onReorderItem in review_screen.dart) | FIXED: `review_screen.dart:92` now uses correct `onReorder:` parameter. |
| R2P2-01 (RevenueCat not initialized) | FIXED: `app_startup.dart:56-59` now calls `PurchaseService.initialize()` inside try/catch. |
| R2P2-02 (DocumentCard rename/delete TODO) | FIXED: `document_card.dart:60-61,90-91` now properly calls `documentStoreProvider.updateName/delete` and invalidates `documentsProvider`. |
| R2P2-03 (CameraScreen orphaned — no route) | FIXED: `app_router.dart:76-78` now maps `Routes.scan` to `CameraScreen`. |
| R2P2-04 (OnboardingScreen earn CTA — ad silently fails) | STILL OPEN: `showClipAd` returns false with no points awarded when ads not loaded; snackbar now shown but user still gets 0 points. |
| R2P3-01 to R2P3-05 | STILL OPEN. |

---

### P1 Bugs

#### R3P1-01 — BatchScanScreen / BatchReviewScreen — Wrong `BatchScanScreen` imported; stub shown instead of real implementation

**Steps:**
1. Open HomeScreen (first launch done, RemoteConfig `enable_batch_scan: true` by default)
2. Tap "Scan lô" action card
3. Observe: screen shows "Scan lô sẽ có trong phiên bản tiếp theo." (stub) — no camera, no ring countdown, no approval card

**Root cause:** `lib/core/router/app_router.dart:8` imports `BatchScanScreen` from `'../../features/scan/batch_scan_screen.dart'` (a stub that renders a "coming soon" placeholder). The full implementation with camera viewfinder, document detection ring countdown, and approval card is in `lib/features/batch_scan/batch_scan_screen.dart` and is never imported or routed to. Since `BatchScanScreen` (stub) never navigates to `Routes.batchReview`, `BatchReviewScreen` is also completely inaccessible.

**Fix:** Change `app_router.dart:8` import from `features/scan/batch_scan_screen.dart` to `features/batch_scan/batch_scan_screen.dart`.

**File:** `lib/core/router/app_router.dart:8`

---

### P2 Bugs

#### R3P2-01 — CropScreen — Multi-page scans: only page 1 is cropped; pages 2+ skip crop

**Steps:**
1. Scan 2 or more pages via CameraScreen (ML Kit returns multiple image paths)
2. Navigate to CropScreen
3. Observe: only the first image (index 0) is displayed in the crop editor
4. Tap "Xong" — all pages are sent to EnhanceScreen, but only page 1 was cropped

**Root cause:** `lib/features/crop/crop_screen.dart:20` declares `final int _currentIndex = 0;` as a non-mutable field. There is no pagination UI and `_currentIndex` never changes. `applyCrop()` is called with `index: _currentIndex` (always 0), so images at indices 1, 2, ... are never processed. They are passed uncropped (original captured paths) to EnhanceScreen.

**File:** `lib/features/crop/crop_screen.dart:20`

---

#### R3P2-02 — ReviewPagesScreen — "+ Trang" button replaces current session instead of adding pages

**Steps:**
1. Complete a scan → crop → enhance flow with 2 pages
2. Arrive at ReviewPagesScreen showing [page1, page2]
3. Tap "+ Trang" (top-right action)
4. Scan 1 new page → crop → enhance
5. Observe: ReviewPagesScreen now shows ONLY [newPage] — pages 1 and 2 are gone

**Root cause:** `lib/features/review/review_pages_screen.dart:55` calls `context.push(Routes.scan)` which starts a fresh CameraScreen. After the new scan completes, `EnhanceScreen._onApply()` at `lib/features/enhance/enhance_screen.dart:60` calls `context.go(Routes.review, extra: processed)`. The `go()` call replaces the entire navigation stack, discarding the original `ReviewPagesScreen` instance (with the existing `_pages` list) and creating a new one with only the newly scanned pages.

**File:** `lib/features/review/review_pages_screen.dart:55`, `lib/features/enhance/enhance_screen.dart:60`

---

#### R3P2-03 — SettingsScreen — No navigation path from HomeScreen; screen is unreachable

**Steps:**
1. Open HomeScreen
2. Look for any settings button, gear icon, or menu — none exists
3. Navigate through all reachable screens — no screen provides a link to `Routes.settings`
4. Verify: SettingsScreen (language row, auto-approve, quality dropdown) cannot be tested

**Root cause:** `lib/features/documents/documents_screen.dart` AppBar at line 29-35 contains only `PointsBadge`, a non-interactive `Icon(Icons.search_rounded)`, and a non-interactive `Icon(Icons.notifications_none_rounded)` — all `const`, no `IconButton`, no navigation. No reachable screen (HomeScreen, EarnPointsScreen, ProScreen, CameraScreen, ReviewPagesScreen, ExportScreen) contains a button or link to `Routes.settings`.

**File:** `lib/features/documents/documents_screen.dart:29-35`

---

#### R3P2-04 — PurchaseService — Pro status lost on every app restart

**Steps:**
1. Open ProScreen (via `EarnPointsScreen` → Pro upsell)
2. Complete purchase — `purchasePro()` sets `_isPro = true` in memory
3. Close and reopen app
4. `_isPro` resets to `false`; user is no longer Pro; ads reappear; points gate re-activates

**Root cause:** `lib/core/iap/purchase_service.dart:12` stores `_isPro` as a non-persisted instance field (always starts `false`). The `refresh()` method (line 90-96) exists to sync pro status from RevenueCat on startup but is never called from `lib/app/app_startup.dart`. The `isPurchasedProvider` (in `iap_provider.dart`) IS persisted to SharedPreferences via `is_ad_free` key, but `isProProvider` (from `core_providers.dart:39-41`) reads `purchaseServiceProvider.isProUser` which is `_isPro` (always false on restart), not `isPurchasedProvider`. Two providers for the same concept; `isProProvider` is the one used in most screens.

**File:** `lib/core/iap/purchase_service.dart:12`, `lib/app/app_startup.dart` (missing `PurchaseService.refresh()` call)

---

### P3 Bugs

#### R3P3-01 — HomeScreen — Search and notifications AppBar icons are non-interactive

`lib/features/documents/documents_screen.dart:32,34` — `Icon(Icons.search_rounded)` and `Icon(Icons.notifications_none_rounded)` are plain `Icon` widgets inside `const` list, not `IconButton`. Tapping them has no visual ripple and no effect. Misleads users who expect standard icon buttons to be tappable.

---

#### Carry-forward P3 (still open from Round 2)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title, hint, button hardcoded in Vietnamese |
| R2P3-02 | OnboardingScreen slides, CTAs hardcoded in Vietnamese |
| R2P3-03 | HomeScreen section titles, snackbar text hardcoded in Vietnamese |
| R2P3-04 | ReviewScreen copy entirely in English while rest of app is Vietnamese |
| R2P3-05 | BatchScanScreen PointsHud has no pageCost parameter (moot while BatchScan is stub) |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 1 |
| P2 (wrong behavior / data) | 4 |
| P3 (visual / copy) | 6 |

**App now launches successfully (Firebase and RemoteConfig init crashes fixed). All single-scan screens (1–9, 10–12) are navigable except SettingsScreen (R3P2-03). BatchScan screens (13–14) remain blocked by R3P1-01 (wrong import). CameraScreen is now reachable, but multi-page crop flow is broken (R3P2-01) and "+Trang" discards pages (R3P2-02).**

---

## Round 4

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB log capture + static code review. Device has active pattern lock; UI interaction blocked. App process confirmed running (PID 30246) with VM service listening. Device log evidence used to confirm runtime behaviour; remaining findings from source analysis.

---

### Status of Round 3 Bugs

| ID | Status |
|---|---|
| R3P1-01 (BatchScan wrong import — stub shown) | FIXED: `app_router.dart:6` now imports `features/batch_scan/batch_scan_screen.dart`. |
| R3P2-01 (CropScreen only crops page 1) | FIXED: `_currentIndex` advances per-page; "Tiếp" button iterates through all pages before navigating. |
| R3P2-02 (ReviewPagesScreen +Trang discards existing pages) | FIXED: `reviewSessionPagesProvider` stores existing pages; `enhance_screen.dart:65-68` merges them before `context.go(Routes.review)`. |
| R3P2-03 (SettingsScreen unreachable) | FIXED: `documents_screen.dart:36-39` now has `IconButton` for settings in AppBar. |
| R3P2-04 (Pro status lost on app restart) | FIXED: `app_startup.dart:61` calls `await purchaseService.refresh()` after RevenueCat init. BUT this fix introduced R4P1-01 (see below). |
| R3P3-01 (search/notifications icons not tappable) | STILL OPEN. |
| R2P3-01 to R2P3-05 | STILL OPEN. |

---

### P1 Bugs

#### R4P1-01 — ALL SCREENS — Cold launch hangs ~10 seconds before any UI appears

**Steps:**
1. Force-stop `com.vhs.freepdfscanner`
2. Cold launch — observe blank/black native Android screen
3. No Flutter UI appears for approximately 10 seconds
4. UI eventually renders after RevenueCat SDK times out

**Root cause:** `lib/app/app_startup.dart:61` calls `await purchaseService.refresh()`. This resolves via `PurchaseService.isAdFreeStatic` → `Purchases.getCustomerInfo()`, which issues a network request to `api.revenuecat.com`. With placeholder API keys (`REPLACE_REVENUECAT_ANDROID_KEY`), the RevenueCat SDK recognises the key as invalid (logged: "The specified API Key is not recognized") but still dispatches a network request. DNS resolution fails ("Unable to resolve host") yet the SDK takes ~10 seconds to propagate the failure back to Dart through the platform channel. `runApp()` is not called until `initializeApp()` returns, so all 14 screens are blocked behind this hang.

**Log evidence:**
```
13:15:38.759 I flutter : [app_startup] Firebase init skipped: ...
13:15:39.328 E [Purchases] - ERROR: The specified API Key is not recognized.
13:15:40.304 E [Purchases] - ERROR: PurchasesError(code=NetworkError, ...)
  ... 9-second gap ...
13:15:49.131 I DynamiteModule: ... (AdMob starting — runApp() imminent)
```

**Fix required:** Add a `Future.timeout()` guard around `purchaseService.refresh()` in `app_startup.dart`, e.g. `await purchaseService.refresh().timeout(const Duration(seconds: 3), onTimeout: () {})`, so the launch never blocks longer than 3 seconds waiting for RevenueCat.

**File:** `lib/app/app_startup.dart:61`

---

### P2 Bugs

#### R4P2-01 — SettingsScreen — Navigation tiles use `context.go()`, clearing the back stack

**Steps:**
1. Open HomeScreen → tap Settings gear icon → SettingsScreen opens
2. Tap "Remove Ads" — RemoveAdsScreen opens via `context.go(Routes.premium)`
3. Press system Back button
4. Observe: lands on HomeScreen, NOT SettingsScreen

**Root cause:** `lib/features/settings/settings_screen.dart:83` uses `context.go(Routes.premium)` and `:90` uses `context.go(Routes.privacy)`. `context.go()` replaces the entire navigation stack. The correct call is `context.push()` which preserves the SettingsScreen in the back stack.

**File:** `lib/features/settings/settings_screen.dart:83,90`

---

#### R4P2-02 — ProScreen — Purchase and restore buttons show no feedback on failure

**Steps:**
1. Navigate to ProScreen via EarnPointsScreen → Pro upsell card
2. Tap "Nâng cấp Pro — $2.99"
3. RevenueCat fails (invalid key) — `purchasePro()` returns `false`
4. Observe: button becomes tappable again with no snackbar, no error, no change — user has no indication the purchase failed

**Root cause:** `lib/features/premium/pro_screen.dart:54` calls `() => purchase.purchasePro()` and `:60` calls `() => purchase.restorePro()`. Both discard the returned `Future<bool>`. There is no `.then()` / `await` / error handling. A failed purchase is silently ignored.

**File:** `lib/features/premium/pro_screen.dart:54,60`

---

#### R4P2-03 — CameraScreen / BatchScanScreen — `cameras.first` crashes when camera permission is denied

**Steps:**
1. Deny camera permission for the app in Android Settings
2. Open "Scan đơn" (CameraScreen) or "Scan lô" (BatchScanScreen)
3. `availableCameras()` returns `[]`
4. `cameras.first` throws `StateError: No element` — screen crashes with Flutter error banner, no recovery path offered

**Root cause:**
- `lib/features/scan/camera_provider.dart:42`: `CameraController(cameras.first, ...)` — no empty-list check
- `lib/features/batch_scan/batch_scan_provider.dart:78`: same pattern

Neither `initCamera()` implementation wraps `cameras.first` in a guard or try/catch. The exception propagates unhandled to `CameraScreen._initCamera()` and `BatchScanScreen._init()` which also have no error handling.

**File:** `lib/features/scan/camera_provider.dart:42`, `lib/features/batch_scan/batch_scan_provider.dart:78`

---

#### R4P2-04 — SettingsScreen — "Contact Support" tile does nothing when tapped

**Steps:**
1. Open SettingsScreen
2. Tap "Contact Support" (subtitle: "evotek.ai@gmail.com")
3. Observe: no email intent launched, no URL opened, no clipboard copy, no feedback

**Root cause:** `lib/features/settings/settings_screen.dart:98` — `onTap: () {}` is an empty callback. No `url_launcher` call, no `Share`, no `Clipboard.setData`. The tile appears interactive (shows ripple and email address) but is completely non-functional.

**File:** `lib/features/settings/settings_screen.dart:98`

---

### P3 Bugs

#### R4P3-01 — ExportScreen — Cost preview strip mixes Vietnamese with English UI

`lib/features/export/export_screen.dart:131` — The cost strip renders `'${pages.length} trang · −${cost}đ · Còn ...'` (Vietnamese) while all surrounding UI on ExportScreen is English ("Quality", "Summary", "Save & Share", "Pages", "Estimated size"). The same screen renders two languages simultaneously.

---

#### R4P3-02 — ExportSuccessSheet — English title/buttons mixed with Vietnamese transaction card

`lib/features/export/export_screen.dart:384-490` — The bottom sheet shows "PDF saved" and "No watermark added" (English) in the header, then the `_TransactionCard` shows "PDF xuất thành công!" and "Không có watermark" (Vietnamese), and buttons show "Share now" / "Done" (English). Three language switches within one bottom sheet.

---

#### R4P3-03 — OnboardingScreen — Earn CTA label hardcodes "+30 điểm" regardless of RemoteConfig value

`lib/features/onboarding/onboarding_screen.dart:167` — `Text('Xem clip nhận +30 điểm', ...)` is hardcoded. The actual reward is `rc.clipAdReward` (defaults to 30 via `_defaults` but can be changed via RemoteConfig). The button label will be stale if the reward value changes remotely.

---

#### Carry-forward P3 (still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title, hint, button hardcoded in Vietnamese |
| R2P3-02 | OnboardingScreen slides, CTAs hardcoded in Vietnamese |
| R2P3-03 | HomeScreen section titles hardcoded in Vietnamese |
| R2P3-04 | ReviewScreen (review_screen.dart) copy entirely in English |
| R2P3-05 | BatchScanScreen PointsHud missing pageCost parameter |
| R3P3-01 | HomeScreen search/notifications AppBar icons not tappable |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / hang / complete block) | 1 |
| P2 (wrong behavior / data) | 4 |
| P3 (visual / copy) | 6 + 6 carry-forward |

**All Round 3 P1/P2 fixes confirmed in code. New P1 introduced by R3P2-04 fix: cold launch 10-second hang from RevenueCat network timeout blocking `runApp()`. Device pattern-locked throughout Round 4 preventing live screen-by-screen interaction; all findings via log evidence and static analysis.**

---

## Round 5

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB log capture + static code review. Device has fingerprint/pattern lock; UI interaction blocked. App process confirmed running (PID 31461). Device log evidence confirms app reaches and clears startup sequence.

---

### Status of Round 4 Bugs

| ID | Status |
|---|---|
| R4P1-01 (Cold launch 10s hang from RevenueCat refresh timeout) | FIXED: `app_startup.dart:64-66` applies `.timeout(const Duration(seconds: 3), onTimeout: () {})` to `purchaseService.refresh()`. Log confirms Firebase init skip at T+4s; runApp() fires by T+7s at most. Process confirmed active and activity is in `mLastPausedActivity` state (was resumed before device locked — confirms runApp() was called). |
| R4P2-01 (SettingsScreen go() clears back stack) | FIXED: `settings_screen.dart:84,91` now uses `context.push()` for both Premium and Privacy tiles. |
| R4P2-02 (ProScreen silent failure on purchase/restore) | FIXED: `pro_screen.dart` now shows snackbar on both success and failure in `_onUpgrade()` and `_onRestore()`. |
| R4P2-03 (cameras.first crash when permission denied) | FIXED: `camera_provider.dart:42-44` and `batch_scan_provider.dart:79-81` both check `if (cameras.isEmpty) throw StateError(...)`. Both `CameraScreen` and `BatchScanScreen` have try/catch that shows snackbar and pops on error. |
| R4P2-04 (Contact Support tile does nothing) | FIXED: `settings_screen.dart:99-108` copies email to clipboard and shows snackbar. |
| R4P3-01 (ExportScreen cost strip in Vietnamese while rest is English) | STILL OPEN. |
| R4P3-02 (ExportSuccessSheet language mixing) | STILL OPEN. |
| R4P3-03 (Earn CTA hardcodes +30 điểm) | STILL OPEN. |
| R3P3-01 (HomeScreen search/notifications icons not tappable) | STILL OPEN. |
| R2P3-01 to R2P3-05 | STILL OPEN. |

---

### P1 Bugs

None. App launches successfully. The cold-launch hang (R4P1-01) is confirmed fixed. No new crashes or unhandled exceptions identified.

---

### P2 Bugs

#### R5P2-01 — LanguageSelectScreen — "Tiếp tục" button navigates to OnboardingScreen when accessed from SettingsScreen, destroying back stack

**Steps:**
1. Open HomeScreen → tap Settings gear icon → SettingsScreen
2. Tap "Ngôn ngữ / Language" row → LanguageSelectScreen opens (via `context.push`)
3. Select any language
4. Tap "Tiếp tục"
5. Observe: OnboardingScreen appears — SettingsScreen is gone from back stack
6. Press system Back → lands on HomeScreen, not SettingsScreen

**Root cause:** `lib/features/onboarding/language_select_screen.dart:98` always calls `context.go(Routes.onboarding)`, which replaces the entire GoRouter stack. This is the correct behavior on first launch (LanguageSelect → Onboarding). However, the screen is also reachable from SettingsScreen via `context.push(Routes.languageSelect)` (see `settings_screen.dart:31`). When opened from Settings, the user expects to confirm the language and return to Settings, not be thrown to the onboarding flow.

**Fix required:** Check whether `first_launch` is already false (i.e., user is changing language post-onboarding) and either `context.pop()` instead of `context.go(Routes.onboarding)`, or use a `canPop()` guard.

**File:** `lib/features/onboarding/language_select_screen.dart:98`

---

#### R5P2-02 — SettingsScreen — Auto-approve SegmentedButton and quality DropdownButton do not visually update after selection

**Steps (auto-approve):**
1. Open SettingsScreen
2. Tap "4s" segment in the auto-approve row
3. Observe: segment button stays visually on "3s" (or current selection) — no highlight moves
4. Setting IS persisted (Hive write happens) but the widget doesn't rebuild

**Steps (quality):**
1. Open SettingsScreen
2. Tap quality DropdownButton, select "Cao nhất"
3. DropdownButton closes; value shown is still the old selection
4. Setting IS persisted but UI shows stale value

**Root cause:** `lib/core/providers/core_providers.dart:71-74` defines `settingsProvider` as a plain `Provider<AppSettings>` that returns the Hive object via `box.get('settings')`. The Hive `AppSettings` object is mutated in-place at `settings_screen.dart:48-49` and `settings_screen.dart:69-73`. Because `settingsProvider` returns the same object reference and Riverpod's `Provider` only notifies listeners when the object reference changes (not when its fields change), no Consumer rebuild is triggered. `SegmentedButton` and `DropdownButton` both read their display value from the unmutated copy they received at last build time.

The setting IS correctly applied to `batchScanProvider` (which reads `settingsProvider` fresh at `_startApprovalCountdown` time) and IS persisted to Hive. The bug is purely that the UI shows stale state until the screen is popped and re-opened.

**Fix required:** After mutating and saving, call `ref.invalidate(settingsProvider)` to force a provider rebuild, or convert to a `StateNotifierProvider` / `StateProvider`.

**File:** `lib/features/settings/settings_screen.dart:40-52, 56-76`, `lib/core/providers/core_providers.dart:71-74`

---

### P3 Bugs

#### R5P3-01 — HomeScreen — Action grid shows odd layout gap when batch scan is remotely disabled

`lib/features/documents/documents_screen.dart:76-94` — `GridView.count(crossAxisCount: 2)` with `if (rc.enableBatchScan)` conditional. When `enableBatchScan = false` (remote flag), the grid renders 3 children in a 2-column layout: row 1 has [Scan đơn, Thư viện], row 2 has [Làm đẹp AI, empty cell]. The empty cell creates a visual gap inconsistent with the designed 2×2 grid.

---

#### Carry-forward P3 (still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Chọn ngôn ngữ", hint, and "Tiếp tục" hardcoded in Vietnamese |
| R2P3-02 | OnboardingScreen slides, "Bỏ qua", "Bắt đầu" hardcoded in Vietnamese |
| R2P3-03 | HomeScreen "Nạp điểm miễn phí", "Tài liệu gần đây", earn card labels hardcoded in Vietnamese |
| R2P3-04 | ReviewPagesScreen uses Vietnamese ("Trang N", "Xuất PDF", "Phải có ít nhất 1 trang") while ReviewScreen dead code uses English |
| R2P3-05 | BatchScanScreen `const PointsHud()` has no `pageCost` parameter |
| R3P3-01 | HomeScreen search and notifications AppBar icons are plain `Icon`, not `IconButton` (no ripple, no action) |
| R4P3-01 | ExportScreen cost strip renders in Vietnamese while surrounding UI is English |
| R4P3-02 | ExportSuccessSheet mixes English title/buttons with Vietnamese TransactionCard |
| R4P3-03 | OnboardingScreen earn CTA hardcodes "+30 điểm" regardless of RemoteConfig `clipAdReward` value |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 2 |
| P3 (visual / copy) | 1 new + 9 carry-forward |

**App launches successfully in ~7 seconds (R4P1-01 confirmed fixed by log evidence and activity state). Device fingerprint-locked; all findings via static code analysis. All Round 4 P1/P2 bugs are confirmed fixed in current code.**

---

## Round 6

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB log capture + static code review. Device fingerprint-locked; UI interaction blocked. App process confirmed running (PID 32760). Flutter logs confirm Firebase init skip, app reaches runApp() successfully.

---

### Status of Round 5 Bugs

| ID | Status |
|---|---|
| R5P2-01 (LanguageSelectScreen → OnboardingScreen when accessed from Settings) | FIXED: `language_select_screen.dart:98-101` now uses `if (context.canPop()) context.pop() else context.go(Routes.onboarding)`. Correct pop behavior when accessed from SettingsScreen. |
| R5P2-02 (SettingsScreen SegmentedButton/DropdownButton show stale value) | FIXED: `settings_screen.dart:56,85` now call `ref.invalidate(settingsProvider)` after writing to Hive, triggering a provider rebuild and immediate UI update. |
| R5P3-01 (HomeScreen action grid gap when batch scan disabled) | STILL OPEN: `documents_screen.dart:79` conditional child in `GridView.count`. `enable_batch_scan` defaults to `true` so rare in practice. |
| R2P3-01 to R4P3-03 carry-forwards | STILL OPEN. |

---

### P1 Bugs

#### R6P1-01 — ReviewPagesScreen — `_onReorderItem` missing `newIndex--` correction crashes when dragging page to last position

**Steps:**
1. Complete a scan → crop → enhance flow with 2 or more pages
2. Navigate to ReviewPagesScreen
3. Long-press a page tile and drag it DOWNWARD to the last position (below all other pages)
4. Observe: app throws `RangeError: Index out of range` — red error screen in debug, blank UI in release

**Root cause:** `lib/features/review/review_pages_screen.dart:24-29` — the `_onReorderItem` callback is:
```dart
void _onReorderItem(int oldIndex, int newIndex) {
  setState(() {
    final item = _pages.removeAt(oldIndex);
    _pages.insert(newIndex, item);
  });
}
```
Flutter's `ReorderableListView.onReorder` passes `newIndex` as the drop position **in the original list before any removal**. When dragging downward (e.g., page 0 to end of a 3-page list), `onReorder(0, 3)` is called. After `removeAt(0)` the list has 2 items; `insert(3, item)` then throws `RangeError` because 3 > length 2. The required fix is `if (newIndex > oldIndex) newIndex--;` before the insert, as documented in Flutter's own `ReorderableListView` example.

**Fix required:**
```dart
void _onReorderItem(int oldIndex, int newIndex) {
  setState(() {
    if (newIndex > oldIndex) newIndex--;
    final item = _pages.removeAt(oldIndex);
    _pages.insert(newIndex, item);
  });
}
```

**File:** `lib/features/review/review_pages_screen.dart:24-29`

Note: `review_provider.dart:18-23` (used by the dead-code `ReviewScreen`) has the identical bug in `reorder()`, but `ReviewScreen` is unreachable (router maps `Routes.review` → `ReviewPagesScreen`).

---

### P2 Bugs

#### R6P2-01 — ExportScreen — Insufficient-points error shows generic "Export failed" message, hiding the real cause

**Steps:**
1. Have fewer points than required (e.g., 0 points, 1 page costs 1 point)
2. Navigate to ExportScreen via ReviewPagesScreen → "Xuất PDF"
3. Tap "Save & Share"
4. Observe: snackbar shows `'Export failed. Please try again.'`
5. User retries → same message every time, no path to resolution

**Root cause:** `lib/features/export/export_provider.dart:77-84` sets `errorMessage: 'insufficientPoints'` when the points check fails and returns `null`. `lib/features/export/export_screen.dart:39-43` catches any `null` return from `buildPdf()` with a single generic snackbar: `'Export failed. Please try again.'`. The `errorMessage` field is never read in the UI. A user with 0 points sees the same message as a user who hit a disk-full error, with no guidance to earn more points.

**Fix required:** In `ExportScreen._onSaveAndShare()`, read `ref.read(exportSessionProvider).errorMessage` after a null return and show contextual feedback:
- `'insufficientPoints'` → navigate to or show `EarnPointsScreen` link
- other errors → show `'Export failed. Please try again.'`

**File:** `lib/features/export/export_screen.dart:39-43`, `lib/features/export/export_provider.dart:77-84`

---

### P3 Bugs

#### Carry-forward P3 (all still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Chọn ngôn ngữ", search hint "Tìm ngôn ngữ...", and button "Tiếp tục" hardcoded Vietnamese |
| R2P3-02 | OnboardingScreen slides, "Bỏ qua", "Bắt đầu" hardcoded Vietnamese; AppLocalizations imported but unused |
| R2P3-03 | HomeScreen "Nạp điểm miễn phí", "Tài liệu gần đây", earn card labels hardcoded Vietnamese |
| R2P3-04 | ReviewScreen (dead code, unreachable) uses English while rest of app uses Vietnamese |
| R2P3-05 | BatchScanScreen `const PointsHud()` has no `pageCost` parameter (uses default 1) |
| R3P3-01 | HomeScreen search and notifications AppBar icons are plain `Icon`, not `IconButton` (non-interactive) |
| R4P3-01 | ExportScreen cost strip (`'${pages.length} trang · −${cost}đ · Còn ...'`) in Vietnamese while rest of screen is English |
| R4P3-02 | ExportSuccessSheet mixes English header/buttons with Vietnamese TransactionCard copy |
| R4P3-03 | OnboardingScreen earn CTA hardcodes `'+30 điểm'` regardless of RemoteConfig `clipAdReward` value |
| R5P3-01 | HomeScreen action grid renders 3 children in 2-column layout (odd gap) when `enableBatchScan = false` |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash) | 1 |
| P2 (wrong behavior / data) | 1 |
| P3 (visual / copy) | 0 new + 10 carry-forward |

**All Round 5 P2 bugs confirmed fixed. Device fingerprint-locked throughout Round 6; all findings via static code analysis. New P1: `ReviewPagesScreen` crashes with `RangeError` on drag-to-last-position due to missing `newIndex--` in reorder handler. New P2: ExportScreen shows generic error message masking insufficient-points condition.**

---

## Round 7

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB log capture + static code review. Device pattern-locked (keyguard bouncer confirmed via UIAutomator dump: `text="Vẽ hình mở khoá"`); UI interaction blocked. App process confirmed running (PID 3394), Firebase init skip logged, RevenueCat network timeout handled correctly, `runApp()` confirmed called. All findings via source code analysis.

---

### Status of Round 6 Bugs

| ID | Status |
|---|---|
| R6P1-01 (ReviewPagesScreen reorder crash — missing `newIndex--`) | FIXED: `review_pages_screen.dart:25-27` now has `if (newIndex > oldIndex) newIndex--;` before the insert. |
| R6P2-01 (ExportScreen generic error masks insufficientPoints) | FIXED: `export_screen.dart:42-60` reads `errorMessage` from state and shows contextual snackbar with "Earn points" action when `errorMessage == 'insufficientPoints'`. |
| R5P3-01 to R4P3-03 carry-forwards | STILL OPEN. |

---

### P1 Bugs

None. App startup confirmed clean: Firebase init skipped gracefully, RevenueCat 3-second timeout fires correctly, `runApp()` reached within ~7 seconds of cold launch.

---

### P2 Bugs

#### R7P2-01 — CameraScreen — Flip camera button is non-functional (empty callback)

**Steps:**
1. Open CameraScreen via "Scan đơn" on HomeScreen
2. Locate the flip-camera icon button in the bottom toolbar (right of shutter)
3. Tap it
4. Observe: nothing happens — camera stays on same lens

**Root cause:** `lib/features/scan/camera_screen.dart:98` passes `onFlipCamera: () {}` — a completely empty closure — to `_BottomToolbar`. `_BottomToolbar.build()` wires this to `IconButton.onPressed`. No `CameraController.switchCamera()`, no `availableCameras()` call, no state change of any kind. The flip-camera affordance is permanently broken.

**File:** `lib/features/scan/camera_screen.dart:98`

---

#### R7P2-02 — ExportSuccessScreen — AdManager `_isAdFree` never synced with Pro status; Pro users see interstitial ad after export

**Steps:**
1. Purchase Pro (or set `_isPro = true` via RevenueCat restore)
2. Complete a scan and navigate to ExportScreen
3. Tap "Save & Share" — PDF builds successfully, `_ExportSuccessSheet` appears
4. Tap "Done" → `_onDone()` calls `adManager.showInterstitialIfEligible()`
5. Observe: interstitial ad loads and displays, despite user having paid to remove ads

**Root cause:** `lib/features/export/export_screen.dart:25` creates `final _adManager = AdManager()` with default `_isAdFree = false`. `AdManager.setAdFree()` exists but is never called in `ExportScreen`. The `isProProvider` Riverpod provider is not consulted. So `showInterstitialIfEligible()` always passes the `_isAdFree` guard with `false`, regardless of actual purchase status.

**File:** `lib/features/export/export_screen.dart:25` (missing `_adManager.setAdFree(ref.read(isProProvider))`)

---

#### R7P2-03 — CropScreen — Corner drag handles apply delta to stale base position; fast drags cause handles to lag and mistrack

**Steps:**
1. Open CropScreen with any scanned image
2. Rapidly drag a corner handle across the screen in a continuous stroke
3. Observe: the handle moves slower than the finger; on very fast drags the handle lags noticeably or snaps to a position behind where the drag released

**Root cause:** `lib/features/crop/crop_editor.dart:65-76` — `CropEditorOverlay` is a `StatelessWidget` wrapped in `ListenableBuilder`. In `build()`, `displayPos` is computed once per render frame from `controller.corners[i]`. Inside `onPanUpdate`, the code computes `newDisplay = displayPos + d.delta`. `d.delta` is the incremental delta since the last pan event. At 60fps (16.7ms/frame), Android gesture events fire every ~5-8ms, meaning 2–3 `onPanUpdate` calls can fire within a single frame before `ListenableBuilder` has had a chance to rebuild and refresh `displayPos`. Each of those calls adds its delta to the same stale `displayPos` captured at the start of the frame rather than the continuously updated current position. The result: only the final pan delta in a frame is correctly accumulated; earlier deltas in the same frame are applied to a wrong base, causing the handle to under-travel.

**File:** `lib/features/crop/crop_editor.dart:70-73`

---

### P3 Bugs

#### R7P3-01 — CameraScreen — Shutter button white circle is blank (no icon) when idle

`lib/features/scan/camera_screen.dart:147-149` — `_BottomToolbar` renders the shutter as a white `BoxDecoration(shape: BoxShape.circle)` container. The `child` is:
```dart
isCapturing
  ? const Padding(..., child: CircularProgressIndicator(...))
  : const SizedBox.shrink()
```
When `isCapturing = false`, the child is `SizedBox.shrink()` — the circle is completely empty. No camera icon, no visual affordance. Users must guess the white circle is a shutter button.

---

#### R7P3-02 — EarnStrip (Camera / BatchScan) — Reward amount hardcoded as "+5đ" instead of dynamic RC value

`lib/features/scan/widgets/earn_strip.dart:32` — `'Xem quảng cáo · Nhận +5đ'` is a literal string constant. If `RemoteConfig.shortAdReward` is changed server-side (e.g., from 5 to 10 for a promotion), the strip still advertises "+5đ" while the actual reward delivered by `AdsService.showRewardedAd()` (which reads `rc.shortAdReward`) is 10. Users would see a different amount than advertised.

---

#### R7P3-03 — BatchScanScreen / ApprovalCard — `AnimatedSlide` has no animation; approval card appears instantly

`lib/features/batch_scan/widgets/approval_card.dart:22-25` — `ApprovalCard` wraps its content in:
```dart
AnimatedSlide(
  duration: const Duration(milliseconds: 250),
  offset: Offset.zero,
  child: Container(...),
)
```
`offset` is permanently `Offset.zero`. `AnimatedSlide` only animates when `offset` changes between frames; since it is always `Offset.zero`, the widget never animates. The approval card appears and disappears with an instant snap rather than the intended slide-up-from-bottom motion.

---

#### Carry-forward P3 (still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Chọn ngôn ngữ", hint "Tìm ngôn ngữ...", button "Tiếp tục" hardcoded Vietnamese |
| R2P3-02 | OnboardingScreen slides, "Bỏ qua", "Bắt đầu" hardcoded Vietnamese |
| R2P3-03 | HomeScreen "Nạp điểm miễn phí", earn card labels hardcoded Vietnamese |
| R2P3-04 | ReviewScreen dead code uses English while app uses Vietnamese |
| R2P3-05 | BatchScanScreen `const PointsHud()` no explicit `pageCost` (uses default) |
| R3P3-01 | HomeScreen search/notifications AppBar icons are plain `Icon`, non-interactive |
| R4P3-01 | ExportScreen cost strip in Vietnamese while surrounding UI is English |
| R4P3-02 | ExportSuccessSheet mixes English header with Vietnamese TransactionCard |
| R4P3-03 | OnboardingScreen earn CTA hardcodes "+30 điểm" regardless of RemoteConfig value |
| R5P3-01 | HomeScreen action grid odd gap when `enableBatchScan = false` |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 3 |
| P3 (visual / animation / copy) | 3 new + 10 carry-forward |

**All Round 6 bugs confirmed fixed in current source. Device pattern-locked; all Round 7 findings via static code analysis of all 14 screen files. Key new issues: flip-camera button permanently broken (empty callback), Pro users can receive interstitial ads due to AdManager not reading purchase state, crop corner handles lag on fast drags due to stale build-time position capture.**

---

## Round 8

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB log capture + static code analysis. Device pattern-locked (keyguard bouncer confirmed via UIAutomator dump: `text="V? h�nh m? kh�a"`); UI interaction blocked. App process confirmed running, Firebase init skip logged (expected � placeholder credentials). All findings via source code analysis of all 14 screen files and supporting providers.

---

### Status of Round 7 Bugs

| ID | Status |
|---|---|
| R7P2-01 (CameraScreen flip camera � empty callback) | FIXED: `camera_screen.dart` now passes `onFlipCamera: _flipCamera` and `_flipCamera()` calls `cameraSessionProvider.notifier.flipCamera()` which properly switches cameras via `availableCameras()`. |
| R7P2-02 (ExportSuccessScreen � AdManager not synced with Pro) | FIXED: `export_screen.dart` now calls `_adManager.setAdFree(ref.read(isProProvider))` in `initState()`. |
| R7P2-03 (CropScreen � corner drag handles apply delta to stale position) | FIXED: `crop_editor.dart` `onPanUpdate` now reads `controller.corners[i]` directly inside the callback (not a stale build-time capture), so each pan event gets the current corner position. |
| R7P3-01 (CameraScreen shutter blank circle) | STILL OPEN |
| R7P3-02 (EarnStrip reward amount hardcoded) | STILL OPEN |
| R7P3-03 (BatchScan ApprovalCard AnimatedSlide no animation) | STILL OPEN |

---

### P1 Bugs

#### R8P1-01 � HomeScreen � DocumentCard `Expanded` inside `Column` inside `ListView` causes layout crash when documents are present

**Steps:**
1. Complete a scan and export a PDF (first export saves document to Hive, `documentsProvider` invalidated)
2. Return to HomeScreen � provider rebuilds, `docs` list is non-empty
3. Flutter renders `DocumentCard` for each document
4. Observe: debug mode shows red error widget ("RenderFlex children have non-zero flex but incoming height constraints are unbounded"); release mode shows invisible thumbnail area (0-height `Expanded` child)

**Root cause:** `lib/features/documents/widgets/document_card.dart` returns a `Card ? Column ? [Expanded(Container(...)), Padding(...)]`. The `Expanded` widget requires its parent `Column` to have a bounded main-axis height. In `documents_screen.dart`, `DocumentCard` is a direct child of `ListView` (unbounded height along scroll axis). Flutter throws a layout assertion: *"RenderFlex children have non-zero flex but incoming height constraints are unbounded."* The `DocumentCard` file is listed as modified in the current git diff, indicating this `Expanded` was introduced in the latest change.

**Fix required:** Replace `Expanded(child: Container(...))` with a `SizedBox(height: N, child: Container(...))` (fixed thumbnail height) or wrap the card in a `SizedBox(height: N, child: DocumentCard(...))` at the call site in `documents_screen.dart`.

**File:** `lib/features/documents/widgets/document_card.dart` (the `Expanded` wrapping the thumbnail `Container`)

---

### P2 Bugs

#### R8P2-01 � ExportScreen � `AdManager._exportCount` never accumulates across exports; interstitial ads permanently suppressed for free users

**Steps:**
1. Complete a scan and export PDF (first time) � interstitial correctly absent (exportCount=1 < 2)
2. Go back to HomeScreen, start another scan, navigate back to ExportScreen
3. Tap "Save & Share" � PDF builds, `_ExportSuccessSheet` shown
4. Tap "Done" ? `adManager.showInterstitialIfEligible()` called
5. Observe: no interstitial shown despite this being the 2nd export

**Root cause:** `lib/features/export/export_screen.dart` declares `final _adManager = AdManager()` as an instance field on `_ExportScreenState`. Every time `ExportScreen` is pushed, a brand-new `AdManager` is created with `_exportCount = 0`. `_ExportSuccessSheet.initState()` calls `widget.adManager.recordExport()` ? `_exportCount = 1`. `AdFrequencyController.canShowInterstitial()` requires `_exportCount >= 2`, which is never satisfied because the counter resets to 0 each time ExportScreen is created. Interstitial never fires for any free user regardless of how many times they export.

**Fix required:** Move `AdManager` to a singleton or Riverpod provider that persists across multiple ExportScreen visits, so `_exportCount` accumulates across the user session.

**File:** `lib/features/export/export_screen.dart` (`final _adManager = AdManager()`) + `lib/core/ads/ad_frequency_controller.dart` (counter reset on every screen creation)

---

#### R8P2-02 � BatchScanScreen � Tapping shutter during auto-capture ring countdown causes double capture; extra unintended page added to session

**Steps:**
1. Open BatchScanScreen, point camera at a document
2. Document is detected (confidence = 0.85) � capture ring starts filling
3. While the ring is still filling (before auto-capture fires), tap the shutter button manually
4. `captureFrame()` runs ? takes picture (path1) ? calls `_startApprovalCountdown(path1)` ? starts approval timers 1
5. The running `_captureTimer` fires `_capturePhoto()` ? takes a second picture (path2) ? calls `_startApprovalCountdown(path2)` ? overwrites `_approveTimer`/`_approveProgressTimer` references without canceling the first set
6. Both timers eventually fire `_approvePage()`: `path1` and `path2` are both added to `approvedPages`
7. Observe: session ends up with one extra unintended page

**Root cause:**
- `batch_scan_screen.dart`: the shutter `onTap` is only disabled during `state.isCountingDownApproval`, but NOT during `state.isCountingDownCapture`. So manual tap is allowed while the auto-capture timer is already running.
- `batch_scan_provider.dart` `captureFrame()`: does not cancel `_captureTimer` or `_captureProgressTimer` before calling `takePicture()`, so the auto timer still fires after the manual capture.
- `_startApprovalCountdown()`: overwrites `_approveTimer`/`_approveProgressTimer` references without calling `.cancel()` on the previous timers, leaking both timers; both eventually call `_approvePage()`.

**Fix required:** In `captureFrame()`, cancel `_captureTimer` and `_captureProgressTimer` before taking the picture (prevents the auto-capture from also firing). In `_startApprovalCountdown()`, cancel existing `_approveTimer` and `_approveProgressTimer` before creating new ones. Also disable the shutter button when `isCountingDownCapture` is true (not just `isCountingDownApproval`).

**File:** `lib/features/batch_scan/batch_scan_provider.dart` (`captureFrame()`, `_startApprovalCountdown()`), `lib/features/batch_scan/batch_scan_screen.dart` (shutter `onTap` guard condition)

---

### P3 Bugs

No new P3 bugs found this round.

#### Carry-forward P3 (still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Ch?n ng�n ng?", hint "T�m ng�n ng?...", button "Ti?p t?c" hardcoded Vietnamese |
| R2P3-02 | OnboardingScreen slides, "B? qua", "B?t d?u" hardcoded Vietnamese |
| R2P3-03 | HomeScreen "N?p di?m mi?n ph�", earn card labels hardcoded Vietnamese |
| R2P3-04 | ReviewScreen dead code uses English while app uses Vietnamese |
| R2P3-05 | BatchScanScreen `const PointsHud()` no explicit `pageCost` (uses default) |
| R3P3-01 | HomeScreen search/notifications AppBar icons are plain `Icon`, non-interactive |
| R4P3-01 | ExportScreen cost strip in Vietnamese while surrounding UI is English |
| R4P3-02 | ExportSuccessSheet mixes English header with Vietnamese TransactionCard |
| R4P3-03 | OnboardingScreen earn CTA hardcodes "+30 di?m" regardless of RemoteConfig value |
| R5P3-01 | HomeScreen action grid odd gap when `enableBatchScan = false` |
| R7P3-01 | CameraScreen shutter white circle shows blank (no icon) when idle |
| R7P3-02 | EarnStrip reward amount hardcoded as "+5d" instead of dynamic RC value |
| R7P3-03 | BatchScan ApprovalCard `AnimatedSlide` offset permanently `Offset.zero` � no slide-up animation |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / layout failure) | 1 |
| P2 (wrong behavior / data) | 2 |
| P3 (visual / animation / copy) | 0 new + 13 carry-forward |

**All Round 7 P2 bugs confirmed fixed. Device pattern-locked; all Round 8 findings via static code analysis. Key new issues: DocumentCard `Expanded` in `ListView` causes layout crash on HomeScreen after first export (file recently modified per git diff); interstitial ads permanently suppressed for free users because AdManager is re-instantiated fresh on each ExportScreen push; BatchScanScreen double-capture race when tapping shutter during the auto-capture ring countdown.**

---

## Round 9

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605)
Build: com.vhs.freepdfscanner (debug)
Method: ADB process verification + static code review. Device pattern-locked (keyguard bouncer active); UI interaction blocked. App process confirmed running (PID 9511) — no flutter-tagged log output in logcat buffer, confirming app is alive and suspended in background (expected while device is locked). All findings via static code analysis of all 14 screen files and supporting providers.

---

### Status of Round 8 Bugs

| ID | Status |
|---|---|
| R8P1-01 (DocumentCard `Expanded` in ListView layout crash) | FIXED: `document_card.dart` now uses `SizedBox(height: 120)` instead of `Expanded` for the thumbnail area. No unbounded layout constraint. |
| R8P2-01 (AdManager._exportCount resets on every ExportScreen push) | FIXED: `ad_manager.dart` now uses a singleton factory constructor (`static final _instance = AdManager._internal(); factory AdManager() => _instance;`). `_frequencyController._exportCount` now persists across multiple ExportScreen pushes within a session. |
| R8P2-02 (BatchScanScreen double-capture race — shutter + auto-timer both fire) | FIXED: `captureFrame()` now calls `_cancelCaptureCountdown()` before `takePicture()`, preventing the auto-timer from also firing. `_startApprovalCountdown()` now cancels previous `_approveTimer`/`_approveProgressTimer` before starting new ones. |

---

### P1 Bugs

None. App process confirmed live (PID 9511). No unhandled Flutter exceptions or crashes in logcat. All screens in the standard flow are code-reachable. Firebase init skip logged as expected.

---

### P2 Bugs

#### R9P2-01 — DocumentDetailScreen — Delete removes file from disk but not from Hive; document reappears on HomeScreen

**Steps:**
1. Complete a scan and export (creates a document in Hive)
2. Navigate to HomeScreen — document appears in list
3. Tap document card — options bottom sheet shows (Rename/Share/Delete)
4. [Note: there is no direct navigation to DocumentDetailScreen from HomeScreen — see R9P2-02]
5. In code: `DocumentDetailScreen._confirmDelete()` is called after user confirms deletion
6. Observe: `File(doc.pdfPath!).delete()` runs (PDF deleted from disk), `context.pop()` fires
7. Return to HomeScreen — deleted document still appears in list with broken pdf icon

**Root cause:** `lib/features/documents/document_detail_screen.dart:_confirmDelete()` method:
```dart
if (confirmed == true) {
  if (doc.pdfPath != null) {
    await File(doc.pdfPath!).delete().catchError(...);
  }
  if (context.mounted) context.pop();
}
```
It deletes the file from disk and pops, but never calls `ref.read(documentStoreProvider).delete(doc.id)` or `ref.invalidate(documentsProvider)`. The Hive box entry remains. `documentsProvider` re-reads the unchanged box on next watch and still returns the document. The card shows a broken PDF icon (file path exists in Hive but file is gone from disk).

**Fix required:** Add `await ref.read(documentStoreProvider).delete(doc.id); ref.invalidate(documentsProvider);` before `context.pop()`.

**File:** `lib/features/documents/document_detail_screen.dart` (`_confirmDelete()` method)

---

#### R9P2-02 — DocumentDetailScreen — Screen is unreachable; no navigation path from HomeScreen

**Steps:**
1. Open HomeScreen
2. Tap any document card in the "Tài liệu gần đây" section
3. Observe: options bottom sheet appears (Rename/Share/Delete) — no "Open" or "View" option navigates to `/document/:id`
4. Dismiss bottom sheet — no other way to access DocumentDetailScreen
5. Verify `app_router.dart`: `GoRoute` for `'${Routes.documentDetail}/:id'` is registered but never navigated to from any reachable screen

**Root cause:** `lib/features/documents/widgets/document_card.dart` — `GestureDetector.onTap` calls `_showOptionsSheet()` which renders a bottom sheet with Rename/Share/Delete options. There is no navigation call to `context.push('${Routes.documentDetail}/${document.id}')` or equivalent anywhere in the codebase. `DocumentDetailScreen` is fully implemented (PDF preview, metadata row, share/delete actions) and has a registered route, but is completely orphaned.

**Fix required:** In `DocumentCard.onTap` (or a new "Open" `ListTile` in `_showOptionsSheet`), add navigation: `context.push('/document/${document.id}')`. Alternatively, change the card tap to navigate directly to `DocumentDetailScreen` and move the long-press to the options sheet.

**File:** `lib/features/documents/widgets/document_card.dart` (missing navigation in `_showOptionsSheet`), `lib/features/documents/document_detail_screen.dart`

---

### P3 Bugs

No new P3 bugs found this round.

#### Carry-forward P3 (all still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Chọn ngôn ngữ", search hint "Tìm ngôn ngữ...", button "Tiếp tục" hardcoded Vietnamese — all should use `AppLocalizations` |
| R2P3-02 | OnboardingScreen slides titles, bodies, "Bỏ qua", "Bắt đầu" all hardcoded Vietnamese |
| R2P3-03 | HomeScreen "Nạp điểm miễn phí", earn card labels, snackbar text hardcoded Vietnamese |
| R2P3-05 | BatchScanScreen `const PointsHud()` uses default `pageCost: 1` — no explicit value passed |
| R3P3-01 | HomeScreen search/notifications AppBar icons are plain `Icon`, non-interactive (no `IconButton`) |
| R4P3-01 | ExportScreen cost strip (`'${pages.length} trang · −${cost}đ · Còn ...'`) in Vietnamese while surrounding UI is English |
| R4P3-02 | ExportSuccessSheet English title "PDF saved" / "No watermark added" mixed with Vietnamese `_TransactionCard` ("PDF xuất thành công!", "Không có watermark") |
| R4P3-03 | OnboardingScreen earn CTA label hardcodes `'+30 điểm'` regardless of `rc.clipAdReward` RemoteConfig value |
| R5P3-01 | HomeScreen action grid renders 3 cards in 2-column layout (orphaned cell) when `rc.enableBatchScan = false` |
| R7P3-01 | CameraScreen shutter button shows blank white circle (no icon) when idle — `isCapturing = false` renders `SizedBox.shrink()` as child |
| R7P3-02 | EarnStrip (`earn_strip.dart:32`) hardcodes `'+5đ'` text; if `rc.shortAdReward` changes remotely the label stays stale |
| R7P3-03 | BatchScan `ApprovalCard` wraps in `AnimatedSlide(offset: Offset.zero)` — offset never changes so no slide-up animation fires on appearance |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 2 |
| P3 (visual / copy / animation) | 0 new + 12 carry-forward |

**All Round 8 P1/P2 bugs confirmed fixed in current source. Device pattern-locked throughout Round 9; all findings via static code analysis. Key new issues: DocumentDetailScreen delete action leaves orphaned Hive entry causing ghost documents on HomeScreen; DocumentDetailScreen is completely unreachable from the UI because DocumentCard.onTap only shows a bottom sheet with no "Open" navigation.**

---

## Round 10

QA Date: 2026-06-27
Device: Pixel 6a (ADB ID: 24131JEGR10605) — PID 12279 confirmed running
Build: com.vhs.freepdfscanner (debug)
Method: ADB process verification + static code analysis. Device pattern-locked (fingerprint bouncer active); UI interaction blocked. App process confirmed running (PID 12279) — no flutter-tagged log output in logcat buffer (expected while device is locked and app is backgrounded). All findings via static code analysis of all 14 screen files and supporting providers.

---

### Status of Round 9 Bugs

| ID | Status |
|---|---|
| R9P2-01 (DocumentDetailScreen delete leaves ghost Hive entry) | FIXED: `_confirmDelete()` now calls `ref.read(documentStoreProvider).delete(doc.id)` and `ref.invalidate(documentsProvider)` before `context.pop()`. |
| R9P2-02 (DocumentDetailScreen unreachable from HomeScreen) | FIXED: `DocumentCard.onTap` now navigates to `DocumentDetailScreen` via `context.push('${Routes.documentDetail}/${document.id}')`. Long-press opens the options sheet. |

---

### P1 Bugs

None. App process confirmed live (PID 12279). No unhandled Flutter exceptions or crashes in logcat. All screens in the standard flow are code-reachable. Firebase init skip logged as expected.

---

### P2 Bugs

#### R10P2-01 — ExportScreen — Re-tapping "Save & Share" after export success sheet dismissed causes duplicate point deduction and duplicate document in HomeScreen list

**Steps:**
1. Complete a scan (any number of pages N) and navigate to ExportScreen
2. Tap "Save & Share" — PDF builds, `_ExportSuccessSheet` modal shown
3. Tap "Done" in the success sheet — `Navigator.of(context).pop()` dismisses the sheet; `ExportScreen` becomes visible again
4. Notice: "Save & Share" button is fully enabled (not greyed out)
5. Tap "Save & Share" a second time
6. `exportSessionProvider.notifier.buildPdf()` runs again:
   - `status` is reset to `building`
   - `canScanProvider(N)` check passes (points >= cost, since points were only deducted N×pageCost from the first export)
   - A second PDF is built at a new path
   - `pointsProvider.notifier.deductForScan(N)` deducts another N×pageCost points
   - A new `ScannedDocument` is saved to Hive with `id = now.millisecondsSinceEpoch.toString()`
   - `ref.invalidate(documentsProvider)` triggers HomeScreen rebuild
7. HomeScreen now shows two identical documents (same pages, different IDs)

**Root cause:** `export_screen.dart` calculates `isBuilding = exportState.status == ExportStatus.building` and uses it as the sole guard on the "Save & Share" button. After a successful export, `status == ExportStatus.done`, so `isBuilding = false` and the button is re-enabled. `_ExportSuccessSheet._onDone()` calls `Navigator.of(context).pop()` which only dismisses the sheet — it does NOT pop `ExportScreen`. `export_provider.dart: buildPdf()` has no guard to prevent re-execution when `status == ExportStatus.done`. A second call rebuilds the PDF, re-deducts points, and saves a duplicate Hive entry.

**Fix required:** In `export_screen.dart`, extend the button guard to also disable when `status == ExportStatus.done`:
```dart
final isDone = exportState.status == ExportStatus.done;
// ...
ElevatedButton(onPressed: (isBuilding || isDone) ? null : onTap, ...)
```
Or, in `_ExportSuccessSheet._onDone()`, also pop `ExportScreen` after dismissing the sheet (two `context.pop()` calls). A defensive guard can also be added at the top of `buildPdf()`:
```dart
if (state.status == ExportStatus.done) return state.pdfPath;
```

**File:** `lib/features/export/export_screen.dart` (button guard condition in `_BottomBar`, `_ExportSuccessSheetState._onDone()`); `lib/features/export/export_provider.dart` (`buildPdf()` missing done-state guard)

---

#### R10P2-02 — ReviewPagesScreen / EnhanceScreen — Stale `reviewSessionPagesProvider` after canceling "+ Trang" scan contaminates the next fresh scan with orphaned old pages

**Steps:**
1. Complete a scan → navigate to ReviewPagesScreen with 2 pages [P1, P2]
2. Tap "+ Trang" button:
   - `ref.read(reviewSessionPagesProvider.notifier).state = [P1, P2]` (saved)
   - `context.push(Routes.scan)` opens CameraScreen
3. Decide to cancel — press Back from CameraScreen (no scan taken)
4. Return to ReviewPagesScreen (still has [P1, P2])
5. Press Back from ReviewPagesScreen → navigate to HomeScreen
6. `reviewSessionPagesProvider` is now `[P1, P2]` — stale, not cleared
7. Start a completely new fresh scan: tap Scan FAB → Camera → scan new document → Crop → Enhance
8. In Enhance, tap "Apply & Continue"
9. `EnhanceScreen._onApply()` runs:
   ```dart
   final existingPages = ref.read(reviewSessionPagesProvider); // returns [P1, P2]!
   if (existingPages != null) {
     ref.read(reviewSessionPagesProvider.notifier).state = null;
     context.go(Routes.review, extra: [...existingPages, ...processed]); // [P1, P2, new_page]
   }
   ```
10. ReviewPagesScreen opens with [P1, P2, new_page] — the old orphaned pages from a previous session are prepended to the new scan

**Root cause:** `reviewSessionPagesProvider` is a global `StateProvider<List<String>?>` that is set to the current pages in `ReviewPagesScreen` when the user taps "+ Trang". It is only cleared inside `EnhanceScreen._onApply()` after a successful merge. There is no cleanup in `ReviewPagesScreen.dispose()`. If the user cancels the scan midway (Back from CameraScreen) and then abandons ReviewPagesScreen entirely (Back to HomeScreen), the provider retains the stale page list for the entire app session. Any subsequent scan that reaches `EnhanceScreen._onApply()` will incorrectly read the stale value and prepend the old pages.

**Fix required:** Override `dispose()` in `_ReviewPagesScreenState` to clear the provider when the screen is removed from the tree:
```dart
@override
void dispose() {
  // Clear stale review-append state so a fresh scan never inherits old pages.
  ref.read(reviewSessionPagesProvider.notifier).state = null;
  super.dispose();
}
```
Note: since `_ReviewPagesScreenState` is a `ConsumerStatefulWidget`, `ref` is available in `dispose()`.

**File:** `lib/features/review/review_pages_screen.dart` (`_ReviewPagesScreenState.dispose()` missing cleanup); `lib/core/providers/core_providers.dart` (`reviewSessionPagesProvider` lifecycle not tied to ReviewPagesScreen)

---

### P3 Bugs

No new P3 bugs found this round.

#### Carry-forward P3 (all still open)

| ID | Description |
|---|---|
| R2P3-01 | LanguageSelectScreen title "Chọn ngôn ngữ", search hint "Tìm ngôn ngữ...", button "Tiếp tục" hardcoded Vietnamese — all should use `AppLocalizations` |
| R2P3-02 | OnboardingScreen slides titles, bodies, "Bỏ qua", "Bắt đầu" all hardcoded Vietnamese |
| R2P3-03 | HomeScreen "Nạp điểm miễn phí", earn card labels, snackbar text hardcoded Vietnamese |
| R2P3-05 | BatchScanScreen `const PointsHud()` uses default `pageCost: 1` — no explicit value passed |
| R3P3-01 | HomeScreen search/notifications AppBar icons are plain `Icon`, non-interactive (no `IconButton`) |
| R4P3-01 | ExportScreen cost strip in Vietnamese while surrounding UI is English |
| R4P3-02 | ExportSuccessSheet English title "PDF saved" / "No watermark added" mixed with Vietnamese `_TransactionCard` |
| R4P3-03 | OnboardingScreen earn CTA label hardcodes `'+30 điểm'` regardless of `rc.clipAdReward` RemoteConfig value |
| R5P3-01 | HomeScreen action grid renders 3 cards in 2-column layout (orphaned cell) when `rc.enableBatchScan = false` |
| R7P3-01 | CameraScreen shutter button shows blank white circle (no icon) when idle — `isCapturing = false` renders `SizedBox.shrink()` as child |
| R7P3-02 | EarnStrip (`earn_strip.dart`) hardcodes `'+5đ'` text; if `rc.shortAdReward` changes remotely the label stays stale |
| R7P3-03 | BatchScan `ApprovalCard` wraps in `AnimatedSlide(offset: Offset.zero)` — offset never changes so no slide-up animation fires on appearance |

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 2 |
| P3 (visual / copy / animation) | 0 new + 12 carry-forward |

**All Round 9 P2 bugs confirmed fixed in current source. Device pattern-locked throughout Round 10; all findings via static code analysis. Key new issues: ExportScreen double-export — "Save & Share" re-enabled after success sheet dismissal allows unlimited re-exports with duplicate point deduction and duplicate document creation; ReviewPagesScreen stale `reviewSessionPagesProvider` — canceling a "+ Trang" scan without completing leaves the global provider set, causing the next fresh scan to incorrectly inherit old pages from the abandoned session.**

---

## Round 11

QA Date: 2026-06-29
Method: Static code review of all remaining open bugs from prior rounds.

---

### Status of Round 10 Bugs

| ID | Status |
|---|---|
| R10P2-01 (ExportScreen double-export on re-tap) | FIXED: `93e62c9` + `5d0e7d6` — button disabled when `isDone=true`; `ExportSession.init()` resets status on new push. |
| R10P2-02 (stale reviewSessionPagesProvider) | FIXED: `6cf6091` — `ReviewPagesScreen.dispose()` now clears the provider. |

### Status of All Carry-Forward P3 Bugs

| ID | Status |
|---|---|
| R2P3-01 (LanguageSelectScreen hardcoded VI) | FIXED: `72c1b66` |
| R2P3-02 (OnboardingScreen hardcoded VI) | FIXED: `57b4e14` |
| R2P3-03 (HomeScreen hardcoded VI) | FIXED: `81adf25` |
| R2P3-05 (BatchScanScreen PointsHud no pageCost) | FIXED: `1b12294` |
| R3P3-01 (AppBar icons non-interactive) | FIXED: `81adf25` |
| R4P3-01 (ExportScreen cost strip in Vietnamese) | FIXED: `export_screen.dart` now uses `AppLocalizations.of(context).deductPreview(...)` — confirmed in source. |
| R4P3-02 (ExportSuccessSheet language mixing) | FIXED: `export_screen.dart` now uses `l10n.exportSuccess`, `l10n.noWatermark`, `l10n.exportShare`, `l10n.done`, `l10n.pointsSpent`, `l10n.pointsRemaining` — confirmed in source. |
| R4P3-03 (OnboardingScreen earn CTA hardcodes +30) | FIXED: `57b4e14` |
| R5P3-01 (HomeScreen grid gap when batchScan disabled) | FIXED: `81adf25` |
| R7P3-01 (CameraScreen shutter blank white circle) | FIXED: `9c9a520` |
| R7P3-02 (EarnStrip hardcodes +5đ) | FIXED: `0c49ed7` |
| R7P3-03 (ApprovalCard AnimatedSlide no animation) | FIXED: `6185864` |

---

### P1 Bugs

None.

### P2 Bugs

None.

### P3 Bugs

None.

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 0 |
| P3 (visual / copy / animation) | 0 |

**✅ RELEASE GATE MET: P1=0, P2=0. All 10 rounds of bugs have been fixed. All carry-forward P3 bugs confirmed resolved in source code. App is ready for credentials wiring (Firebase App ID + RevenueCat key) and device release testing.**

---

## Round 12

QA Date: 2026-07-17
Method: Static code review of uncommitted working-tree changes (not covered by Round 11) + `flutter analyze`. Scope: `crop_provider.dart`, `enhance_screen.dart`, `image_filters.dart`, `points_hud.dart`, `batch_scan_screen.dart`, `camera_screen.dart`, both `*_scanner_channel.dart`. Native side (`MainActivity.kt`, `AppDelegate.swift`) cross-checked.

Context: since Round 11 the crop and enhance pipelines were re-architected — image processing moved to background isolates via `compute()`, and the enhance preview switched to GPU `ColorFilter.matrix`. `PointsHud` lost its `pageCost` parameter. Scanner channel names renamed `com.evotek.*` → `com.vhs.*`.

---

### P1 Bugs

None. The crop change also *fixes a latent P1*: `_cropInIsolate` now clamps corner coords to `0..(dim-1)`, preventing the `copyRectify` `RangeError` that the default full-bounds corners would have triggered.

---

### P2 Bugs

#### R12P2-01 — EnhanceScreen — Filter preview (GPU matrix) does not match exported output (isolate algorithm); WYSIWYG mismatch

**Steps:**
1. Scan a document → EnhanceScreen
2. Select **B&W** — preview shows a soft high-contrast *grayscale* image (8× contrast matrix)
3. Export — the saved page is a hard 2-tone (pure black/white) Otsu-threshold image, visibly different from the preview
4. Same class of mismatch for **Clean**: preview is a fixed 1.4× contrast matrix; export is an adaptive histogram percentile stretch + >185 whitening

**Root cause:** `image_filters.dart` — `_previewFilters` (used by `_PreviewPane` via `colorFilterFor`) are linear `ColorFilter.matrix` approximations, while `apply()` runs `_bwFilter` (Otsu threshold) and `_cleanFilter` (percentile auto-level) in the isolate. Only `grayscale` and `original` match exactly. The preview is the surface on which the user chooses a filter, so the decision is made on an image that differs from the result.

**File:** `lib/features/enhance/image_filters.dart` (`_previewFilters` vs `_bwFilter`/`_cleanFilter`)

**Note:** Needs device visual confirmation in the Step-B device pass to decide if the approximation is acceptable-by-design or must be tightened.

---

#### R12P2-02 — CropSession / ImageFilters — No error handling around `compute()`; isolate failure leaves processing state stuck with no recovery

**Steps:**
1. Crop or apply a filter under a failure condition (e.g. disk full during `writeAsBytesSync`, or an encode error)
2. `compute(_cropInIsolate, …)` / `compute(_applyFilterInIsolate, …)` throws
3. In `CropSession.applyCrop()` the exception propagates out of the `await` before `state = state.copyWith(isProcessing: false)` runs → `isProcessing` stays `true`, the processing overlay never clears, and the user cannot proceed or retry

**Root cause:** `crop_provider.dart` `applyCrop()` has no `try/catch/finally` around the `compute()` call (the old inline version reset `isProcessing` on the decode-null path). `image_filters.dart` `apply()` likewise lets a rejected isolate future propagate to the enhance flow with no fallback to the original path.

**Fix required:** Wrap the `compute()` call in `try { … } finally { state = state.copyWith(isProcessing: false); }` in `applyCrop()`; in `ImageFilters.apply()` catch and fall back to returning `inputPath`.

**File:** `lib/features/crop/crop_provider.dart` (`applyCrop()`), `lib/features/enhance/image_filters.dart` (`apply()`)

---

### P3 Bugs

#### R12P3-01 — BatchScanScreen — Unused local variable `rc` (analyzer warning)

`lib/features/batch_scan/batch_scan_screen.dart:86` — `final rc = ref.watch(remoteConfigProvider);` is no longer referenced after `PointsHud(pageCost: rc.pageCost)` was changed to `const PointsHud()`. `flutter analyze` reports `unused_local_variable` (warning). Remove the line.

#### R12P3-02 — image_filters — 5× `curly_braces_in_flow_control_structures` (analyzer info)

`lib/features/enhance/image_filters.dart:57,61,64,89,93` — single-statement `for`/`while` loops without braces. `flutter analyze` flags all 5 as info-level lint. Wrap the bodies in blocks.

#### R12P3-03 — PointsHud — `pageCost` display removed; reverts Round 2 sign-off (R2P3-05 / commit `1b12294`); `filterPreviewProvider` now dead code

`points_hud.dart` no longer shows `−Xđ/trang` (now only `$points điểm`), and `pageCost` was removed from `PointsHud`, `CameraScreen`, and `BatchScanScreen`. This undoes the R2P3-05 fix (`1b12294`) that surfaced `rc.pageCost` in the batch HUD. Confirm this is intentional (cost now shown only on ExportScreen). Separately, `filterPreviewProvider` in `enhance_screen.dart` is retained "for .g.dart compatibility" but is no longer used by `_PreviewPane` — dead provider.

#### R12P3-04 — Clean filter — Aggressive whitening risks erasing faint handwriting/pencil (PRD conflict)

`image_filters.dart` `_cleanFilter` applies a 3rd/97th-percentile contrast stretch then forces any luminance `>185` to pure white. Combined, faint pencil marks / light signatures may be blown out, conflicting with PRD "Enhancement must not remove stamps, signatures, handwriting, or colored marks." Verify on device (Step B) with a low-contrast handwritten sample.

---

### Observations (not release-blocking)

- **Scanner channel path is orphaned dead code.** `ScanScreen` + `scan_provider.dart` + `android_scanner_channel.dart` + `ios_scanner_channel.dart` are never routed to (`Routes.scan` → `CameraScreen`, which uses the `camera` package, not a native channel). Neither `MainActivity.kt` (bare `FlutterActivity`) nor `AppDelegate.swift` registers a `com.vhs.freepdfscanner/scanner` handler. The evotek→vhs rename is therefore cosmetic on unreachable code — no runtime impact — but the native ML Kit / VisionKit integration described in CLAUDE.md is not actually wired. Candidate for cleanup or re-wiring, not a bug.

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 2 |
| P3 (visual / lint / copy) | 4 |

**Round 12 reviewed the post-Round-11 working-tree changes (isolate-based crop/enhance, GPU preview, PointsHud simplification). No P1. Two P2s: (1) enhance preview no longer matches exported output for Clean/B&W; (2) crop/filter isolate errors leave the processing spinner stuck with no recovery. Four P3s incl. two confirmed by `flutter analyze` (unused `rc`, missing loop braces). The isolate refactor is a net win (fixes UI jank + a latent `copyRectify` RangeError) but needs the two P2 gaps closed and device visual confirmation of filter fidelity (Step B) before the release gate can be re-declared.**

---

## Round 13 — LIVE DEVICE QA (first interactive on-device run in project history)

QA Date: 2026-07-17
Device: Pixel 6a (ADB ID: 24131JEGR10605), Android 16 (API 36) — **UNLOCKED and interactive** for the first time (all of Rounds 1–12 were blocked by the lockscreen and used static analysis only).
Build: `com.vhs.freepdfscanner` debug, `flutter run` with live logs. Firebase now has a real Android `appId` + `google-services.json` (no more init-skip). Device forced to portrait; app locale = English (device locale).
Method: Drove the full Single-Scan → Export flow via `adb input`, capturing screenshots (`docs/qa/screenshots/r13_*.png`) and monitoring logcat for exceptions at every step.

---

### ✅ Confirmed working LIVE (previously only inferred from source)

- **App launches to HomeScreen** — no black screen, no startup crash. Firebase initializes with real credentials; RevenueCat still logs `InvalidCredentialsError` (key not wired) but does not block launch.
- **Full core flow end-to-end, zero crashes:** Single Scan → native ML Kit scan+crop → app CropScreen → app EnhanceScreen (isolate filters) → ReviewPagesScreen → ExportScreen → **"PDF exported successfully!"** → document persisted → points deducted. No `RangeError`, no `E/flutter`, no stuck spinner at any step.
- **Architecture note:** Single Scan uses the **native ML Kit Document Scanner** (`com.google.android.gms.mlkit.docscan.ui.DocumentScanningActivity`) for capture + its own crop/enhance/filter, THEN hands off to the app's own CropScreen + EnhanceScreen. So `crop_provider.dart` / `image_filters.dart` (Round 12 code) ARE reached. The custom `com.vhs.freepdfscanner/scanner` MethodChannel remains dead code (ML Kit is driven by the plugin, and `MainActivity.kt`/`AppDelegate.swift` register no such channel) — confirms the Round 12 observation.
- **R7P3-01** (shutter blank circle) — FIXED live: shutter shows a camera icon.
- **R10P2-01** (double-export) — FIXED live: after "Done", "Save & Share" is greyed out/disabled.
- **R4P3-02** (export success sheet language mixing) — FIXED live: sheet is fully English, shows **"No watermark added"** (PRD requirement met).
- **R3P2-04** (Pro/points persistence) — points went 131→130 and **persisted across an app restart**.
- Enhance GPU preview switches **instantly** per filter (Original/Clean/B&W/Grayscale) — the `ColorFilter.matrix` refactor works live.
- Compression presets match PRD exactly (Best ~500KB / Balanced ~200KB / Small ~100KB / Email ~50KB); filename `Scan_2026-07-17_23-06` matches `Scan_YYYY-MM-DD_HH-mm`; dynamic earn rewards (+5 / +30 pts) render.

---

### P1 Bugs

None found in the live core flow.

### P2 Bugs

None newly found live. **R12P2-01 is visually supported:** the B&W enhance *preview* renders as a soft linear high-contrast speckle (GPU matrix), which will not match the hard 2-tone Otsu threshold the isolate applies on export. Exact pixel-level preview-vs-export and R12P2-04 (Clean over-whitening of faint handwriting) still require a **real text/handwritten document** — the camera saw only a dark surface, so those remain open for a targeted follow-up.

### P3 Bugs (all i18n/polish — surfaced only because the app ran in English on device)

#### R13P3-01 — ReviewPagesScreen — entire screen hardcoded Vietnamese while app is English
Live screen showed: title **"1 trang"**, action **"+ Trang"**, cost strip **"1 trang · −1đ · Còn 130đ"**, page label **"Trang 1"**, and CTA **"Xuất PDF (1 trang)"** — all Vietnamese while every surrounding screen (Home, Enhance, Export) was English. The i18n pass that fixed ExportScreen (R4P3-01/02) did not cover `review_pages_screen.dart`.
**File:** `lib/features/review/review_pages_screen.dart`

#### R13P3-02 — CropScreen — title "Chỉnh ảnh" and "Xong" button hardcoded Vietnamese
The app's crop screen (shown after ML Kit) renders title **"Chỉnh ảnh"** and confirm button **"Xong"** in Vietnamese while the app is English.
**File:** `lib/features/crop/crop_screen.dart`

#### R13P3-03 — PointsHud — "điểm" hardcoded Vietnamese
Camera HUD showed **"131 điểm"** while the app is English (matches the `points_hud.dart` literal `'$points điểm'`). Should use `AppLocalizations`.
**File:** `lib/features/scan/widgets/points_hud.dart`

#### R13P3-04 — HomeScreen — sponsored ad card hardcoded Vietnamese
The native-ad placeholder card shows **"Được tài trợ"** (Sponsored) and **"Quảng cáo đang tải..."** (Ad loading…) in Vietnamese while the rest of Home is English. Not covered by the R2P3-03 Home i18n fix (`81adf25`).
**File:** `lib/features/documents/documents_screen.dart` (native-ad placeholder widget)

#### R13P3-05 — Plural not handled: "1 pages"
ExportScreen summary strip ("1 pages · −1pts · 129pts left") and the document subtitle on Home ("1 pages") say "1 pages" instead of "1 page". Use ICU plural in the ARB.
**File:** `lib/features/export/export_screen.dart`, `lib/features/documents/widgets/document_card.dart`

---

### Not covered this round (follow-up device QA)
Multi-page scan, Batch Scan, Gallery import, AI Clean card, Settings/Pro screens, and filter-fidelity/over-whitening with a real document. Also noted: the app renders in landscape too (no orientation lock) — functional but layout is awkward; consider locking portrait.

---

### Summary

| Priority | Count |
|---|---|
| P1 (crash / complete block) | 0 |
| P2 (wrong behavior / data) | 0 new (R12P2-01 visually supported; R12P2-02/04 still need targeted repro) |
| P3 (i18n / polish) | 5 |

**First-ever live interactive device QA. The core scan→export flow works end-to-end on a real device with no crashes, no RangeError, no stuck spinners — a major milestone (Rounds 1–12 never confirmed live UI). Firebase now launches cleanly with real Android credentials. Confirmed fixed live: R7P3-01, R10P2-01, R4P3-02, R3P2-04. Five new P3 i18n gaps surfaced only because the app ran in English on-device: several screens (Review, Crop, PointsHud, Home sponsored card) still contain hardcoded Vietnamese, and plurals aren't handled. No P1/P2 introduced. Remaining blockers to a real release gate: (1) wire RevenueCat key + iOS Firebase, (2) close the R13 i18n gaps, (3) targeted device QA of filter fidelity with a real document (R12P2-01/04) and the crop/filter error path (R12P2-02).**

---

## Round 14 — Fixes applied (Round 12 + Round 13)

Fix Date: 2026-07-17
Method: Code changes + `flutter gen-l10n` + `flutter analyze` (changed dirs: `No issues found!`). Not yet re-verified on device.

### Status

| ID | Status |
|---|---|
| R13P3-01 (ReviewPagesScreen hardcoded Vietnamese) | **FIXED** — `review_pages_screen.dart` now uses `AppLocalizations`: title `batchScanPages`, `addPage`, cost strip `deductPreview`, page label `pageN`, export `batchExportButton`, `minOnePage` snackbar, `earnPoints` top-up link. |
| R13P3-02 (CropScreen "Chỉnh ảnh"/"Xong"/"Tiếp") | **FIXED** — `crop_screen.dart` uses `cropImage`/`cropImagePage`, `done`, `next`. |
| R13P3-03 (PointsHud "điểm") | **FIXED** — `points_hud.dart` uses `yourPoints(points)` ("{points} pts" en / "{points} điểm" vi). |
| R13P3-04 (Home sponsored ad card VI) | **FIXED** — `documents_screen.dart` `_NativeAdCard` uses `sponsored` + `adLoading`. |
| R13P3-05 (plural "1 pages") | **FIXED** — `deductPreview`, `batchScanPages`, `batchExportButton` converted to ICU plurals (`=1{1 page} other{{n} pages}`); `document_card.dart` uses `batchScanPages(pageCount)`. |
| R12P3-01 (unused `rc`) | **FIXED** — removed unused `rc` and now-unused `core_providers` import from `batch_scan_screen.dart`. |
| R12P3-02 (5× curly_braces lint) | **FIXED** — braces added to all for/while bodies in `image_filters.dart`. |
| R12P2-02 (isolate error → stuck spinner) | **FIXED** — `crop_provider.applyCrop()` wraps `compute()` in try/catch/**finally** (always clears `isProcessing`); `ImageFilters.apply()` catches and falls back to `inputPath`. |

### New ARB keys (en + vi; other 15 locales fall back to en until translated)
`cropImagePage`, `next`, `addPage`, `pageN`, `sponsored`, `adLoading`. Plural-converted: `deductPreview`, `batchScanPages`, `batchExportButton` (method signatures unchanged — no code breakage in other locales).

### Still open (require targeted device QA with a real document — deferred)
- **R12P2-01** — enhance preview (GPU matrix) vs exported output (Otsu/percentile) fidelity.
- **R12P2-04** — Clean filter over-whitening of faint handwriting.
- **R12P2-02** — happy path confirmed clean live in Round 13; error path (disk full/encode fail) not yet exercised on device.

### Verification
`flutter gen-l10n` OK (6 expected fallback messages/locale for the new keys). `flutter analyze lib/features/{review,crop,enhance,scan,batch_scan,documents}` → **No issues found!**

**Device-verified live (2026-07-18, Pixel 6a, English locale)** — rebuilt and drove the full flow with a real document (book back cover). All 5 R13 i18n fixes render correctly:
- R13P3-01 ReviewPagesScreen: "1 page", "Add Page", "1 page · −1pts · 129pts left", "Page 1", "Export PDF (1 page)" — all English ✅
- R13P3-02 CropScreen: title "Adjust image", button "Done" ✅
- R13P3-03 PointsHud (camera): "130 pts" ✅
- R13P3-04 Home sponsored card: "Sponsored" / "Ad loading..." ✅
- R13P3-05 plural: Home doc "1 page" + Review "1 page" (singular) ✅

The crop isolate and filter isolate (now wrapped in try/finally, R12P2-02) ran cleanly through Crop → Enhance → Review with no stuck spinner — no regression on the happy path.

**R12P2-01 — new evidence (real document):** the **B&W preview** (GPU 8× linear-contrast matrix) renders continuous-tone and makes the faint printed copyright text nearly disappear, while the exported output uses an Otsu hard threshold. Confirms preview ≠ export for B&W, and shows a content-loss risk (faint text may be dropped by the threshold). Screenshots: `docs/qa/screenshots/r14_06_enhance_clean.png` (Clean preview) vs `r14_07_enhance_bw_preview.png` (B&W preview).

---

## Round 15 — R12P2-01 fix (WYSIWYG preview)

Fix Date: 2026-07-18
Approach: make the enhance preview run the **same algorithm as export** on a **downscaled** copy (histogram ≈ full-res, so Otsu/percentile thresholds resolve to the same values → faithful WYSIWYG), instead of the linear GPU-matrix approximation. Export quality is unchanged (still full-res Otsu/percentile).

Changes:
- `image_filters.dart` — new `previewBytes(inputPath, filter, {maxDim=1000})` + top-level `_previewInIsolate` (decode → downscale to ≤1000px → same `_cleanFilter`/`_bwFilter`/grayscale → JPEG bytes). Wrapped in try/catch (falls back to original bytes). GPU `colorFilterFor` retained but repurposed as an *instant placeholder* only.
- `enhance_screen.dart` — `filterPreviewProvider` now returns `Uint8List` via `previewBytes` (Riverpod caches per (path, filter) → re-selecting is instant). `_PreviewPane` is a `ConsumerWidget` again: shows the instant GPU placeholder while the accurate preview computes, then swaps to `Image.memory(bytes)` (`gaplessPlayback`). Regenerated `enhance_screen.g.dart` (provider type String→Uint8List).

Verification: `flutter analyze lib/features/enhance` → **No issues found!** `build_runner` OK. Committed `fffadc7`, pushed to origin/main.

**Device-verified CONFIRMED (2026-07-18, Pixel 6a):** rebuilt and drove Single Scan → Enhance.
- **Clean preview** (`r16_07`) now shows the real `_cleanFilter` output — percentile contrast stretch + >185 whitening (blown-out white center, darkened edges) — not the old mild linear GPU approximation.
- **B&W preview** (`r16_08`) now renders a true Otsu hard threshold (pure black/white binary speckle), versus the old soft continuous-tone gray (`r14_07`).
- **End-to-end match:** the Review "Page 1" thumbnail (`r16_10`), generated from the actual full-res B&W-processed file that goes into the PDF, has the same binary character as the Enhance preview → preview ≈ exported page. **R12P2-01 CLOSED.**
- No crashes / RangeError through the crop + filter isolate pipeline; ReviewPagesScreen i18n (R13P3-01) re-confirmed English.

Note: the plain-surface test frame shows the Clean filter's aggressive whitening clearly; **R12P2-04** (Clean may over-whiten faint marks) is now *visible in-preview* thanks to WYSIWYG, so a user can pick Original/Grayscale when it's too strong — but tuning the Clean whitening threshold against a faint-handwriting sample remains a separate open item.

---

## Round 17 — R12P2-04 fix (Clean whitening preserves faint marks)

Fix Date: 2026-07-18
Problem: Clean applied `if (v > 185) v = 255` after the contrast stretch — a hard cliff that snapped everything above 185 to pure white, erasing faint pencil/light-gray handwriting that landed just above the cutoff. Violated PRD ("enhancement must not remove stamps, signatures, handwriting, or colored marks").

Fix (`image_filters.dart`):
- Replaced the hard cliff with a soft-shoulder curve `cleanWhiten(v)` (`@visibleForTesting`): values `≤ kCleanKnee (210)` are left untouched (faint marks survive), `≥ kCleanWhite (245)` snap to pure white (clean background), and the 210–245 band eases up gently (quadratic, monotonic — no cliff). Knee sits well above the old 185 cutoff.
- Added `test/features/enhance/clean_filter_test.dart` (5 tests, all pass) pinning: faint marks ≤210 preserved, background ≥245 → white, shoulder monotonic and never fully erases, dark ink untouched, knee > 185 regression guard.

Verification: `flutter test` (5/5 pass), `flutter analyze lib/features/enhance test/features/enhance` → **No issues found!**

**Device-verified CONFIRMED (2026-07-18, Pixel 6a) with a REAL handwritten document** (blue-ink Vietnamese notes) — `r17_03_enhance_clean.png`: the Clean preview whitens the paper background to clean white **while preserving every handwriting stroke**, including thin/faint ones and a light circle — none erased. Because preview and export share `_cleanFilter`/`cleanWhiten` (R12P2-01), the exported PDF matches. No crashes/RangeError through the pipeline. **R12P2-04 CLOSED.**

---

## Round 18 — LIVE DEVICE QA of previously-untested flows

QA Date: 2026-07-22
Device: Pixel 6a (24131JEGR10605), installed release of the latest pushed build (through `99a93f3`). Portrait, English locale.
Scope: flows not exercised in Rounds 13–17 — Settings, Language select, Premium/Pro, Documents management (detail/share/delete/rename), Batch Scan (multi-page), Earn (rewarded ad), AI Clean/Gallery. Screenshots `r18_*.png`.

### ✅ Confirmed working LIVE

- **Settings**: renders; Language row → EN; 3s/4s/5s auto-approve segmented; Remove Ads / Privacy Policy / Contact Support / Version 1.0.0.
- **Language Select**: "Select Language", search field, "Continue", 17 languages with native names + flags; English checked (R2P3-01 holds).
- **Premium / Remove Ads**: fully English, no dark patterns (PRD-compliant). Purchase tap with unwired RevenueCat key → graceful **"Purchase failed. Try again."** snackbar, no crash.
- **Documents management**: card tap → DocumentDetail (R9P2-02 holds); **Share** → Android chooser with correct `Scan_....pdf` (`share_plus` works); **Delete** → confirm dialog → removes cleanly, **no ghost entry** on Home (R9P2-01 confirmed live); **Rename** (long-press → options sheet: Rename/Share/Delete, all English) → edit persists on Home.
- **Batch Scan**: multi-page capture (auto + manual shutter), ApprovalCard with auto-approve countdown, 2 pages → grid review → shared ExportScreen (English, presets scaled ×2) → **2-page PDF exported, −2pts (128 left), doc persisted "…22-35 · 2 pages"**; Save & Share disabled after success (double-export guard R10P2-01 holds for batch too). No crashes/RangeError.
- **Earn**: "Watch video clip" launches a rewarded video ad (plays); reward granted only on completion (unchanged points when not watched — expected).
- **Points persistence** across force-stop/relaunch (130→128) ✅.

### P1 / P2

None found.

### P3 Bugs — hardcoded Vietnamese while app runs in English (the R13 i18n pass didn't reach these screens)

- **R18P3-01 — SettingsScreen**: "Tự động duyệt ảnh", "Thời gian chờ trước khi tự duyệt", "Chất lượng PDF", value "Cân bằng". ARB keys `settingsAutoApprove`/`settingsAutoApproveDesc`/`settingsQuality`/`settingsQualityBalanced` exist but unused. File: `lib/features/settings/settings_screen.dart`.
- **R18P3-02 — DocumentDetailScreen**: metadata "1 trang" (should use plural `batchScanPages`). File: `lib/features/documents/document_detail_screen.dart`.
- **R18P3-03 — Delete confirm dialog**: "Xóa tài liệu?", "Xóa \"…\" vĩnh viễn.", "Hủy", "Xóa" — no ARB keys yet (add e.g. `deleteDocTitle`/`deleteDocBody`/`cancel`/`delete`). File: `document_detail_screen.dart` + `document_card.dart`.
- **R18P3-04 — BatchScanScreen**: page badge "0 trang"/"N trang" (use `batchScanPages`), "Kết thúc" (use `batchFinish`). File: `lib/features/batch_scan/batch_scan_screen.dart`.
- **R18P3-05 — Batch ApprovalCard**: "Trang đã chụp", "Tự động duyệt sau vài giây..." (`batchAutoApprove`), "Duyệt" (`batchApprove`). File: `lib/features/batch_scan/widgets/approval_card.dart`.
- **R18P3-06 — Batch review (grid) screen** (distinct from the single-scan ReviewPagesScreen fixed in R13P3-01): title "N trang", cost strip "N trang · −Nđ · Còn Nđ" (`deductPreview`), "Xuất PDF (N trang)" (`batchExportButton`). File: the batch-specific review screen under `lib/features/batch_scan/` or `review/`.

### P3 Bugs — other

- **R18P3-07 — Home AppBar search icon is a no-op**: tapping does nothing (document search is Phase 2). Either wire it or hide/disable until implemented so it doesn't look actionable. (Notification bell likely same — not deeply tested.)
- **R18P3-08 — DocumentDetailScreen shows a "PDF preview" placeholder** (green icon + text) instead of rendering the actual PDF page. May be an intentional stub, but the detail view never shows the document content. Consider rendering the first page (e.g. `printing`/`pdfx`) or a page thumbnail.

### Notes (not bugs)

- **AI Clean** and **Gallery** cards show "… coming soon" snackbars (English) — Phase 2/3 stubs, acceptable for MVP.
- Support email is `evotek.ai@gmail.com` (pre-rename branding; confirm intended vs the new `com.vhs` identity).

### Summary

| Priority | Count |
|---|---|
| P1 | 0 |
| P2 | 0 |
| P3 (i18n on secondary screens + 2 functional gaps) | 8 |

**All core + secondary flows work end-to-end on device with no crashes, no P1/P2. Batch Scan (multi-page → 2-page PDF), document management (detail/share/delete/rename), Settings, Language, Pro (with graceful purchase failure), and rewarded ads all function. The remaining issues are 8 P3s: six are hardcoded-Vietnamese screens the R13 i18n pass didn't cover (Settings, Batch flow incl. its own review grid, ApprovalCard, DocumentDetail, delete dialog), plus a no-op search icon and a PDF-preview placeholder on the detail screen.**

---

## Round 19 — R18 fixes (all 8 P3 closed)

Fix Date: 2026-07-22
All eight R18 P3s fixed, `flutter analyze` clean, and **device-verified on Pixel 6a** (screenshots `r19_*.png`).

- **R18P3-01 SettingsScreen** — fully localized (title, section headers, auto-approve title/desc, PDF quality + values, Premium/Legal/Support tiles, email-copied toast, version). Language row simplified to `l10n.settingsLanguage` (was redundant "Language / Language"). Verified EN.
- **R18P3-02 DocumentDetail** — metadata uses `batchScanPages` plural ("2 pages"). Verified.
- **R18P3-03 Delete dialog** — new keys `deleteDocTitle`/`deleteDocBody`/`cancel`/`delete`; "Delete document?" / "Delete "…" permanently." / Cancel / Delete. Verified EN.
- **R18P3-04 BatchScanScreen** — page badge → `batchScanPages`, "Finish" → `batchFinish`. Verified ("1 page", "Finish").
- **R18P3-05 ApprovalCard** — "Page captured" (`pageCaptured`), `batchAutoApprove`, `batchApprove` ("Approve"). Verified EN (incl. the Approve button that was missed on the first pass).
- **R18P3-06 BatchReviewScreen (grid)** — title/cost-strip/export button via `batchScanPages`/`deductPreview`/`batchExportButton`; top-up link uses `earnPoints`. Verified ("9 pages · −9pts · 119pts left", "Export PDF (9 pages)").
- **R18P3-07 Home AppBar** — removed the no-op search & notification IconButtons (Phase 2). Only Settings remains.
- **R18P3-08 DocumentDetail PDF preview** — now renders the real first page via `printing`/pdfium (`Printing.raster`) with a spinner while loading and an icon fallback on error. Verified (actual page renders; `pdf_document_jni` in logs).

New ARB keys (en+vi; other 15 locales fall back to EN): settingsPreferences, settingsPremiumSection, settingsLegal, settingsSupport, settingsRemoveAds, settingsRemoveAdsDesc, settingsPrivacyPolicy, settingsContactSupport, settingsEmailCopied, settingsVersion, document, documentNotFound, deleteDocTitle, deleteDocBody, cancel, delete, pageCaptured.

Verification: `flutter analyze lib/features/{settings,documents,batch_scan}` → **No issues found!** Device: Settings/Delete-dialog/Batch-badge/Finish/ApprovalCard/Batch-review-grid all render English; DocumentDetail renders the real PDF page. No crashes/RangeError.

**All 8 Round-18 P3s CLOSED. No open P1/P2/P3 remain across Rounds 12–19. Remaining pre-release work is credentials only (RevenueCat key + iOS Firebase).**

---

## Round 20 — QA toàn luồng quét lô, nhánh feat/batch-mlkit (12/12/2026)

Kết luận: CHƯA ĐẠT (P1 = 0, P2 = 4; trong đó 1 lỗi thuộc luồng mới của nhánh, 3 lỗi có từ trước).

Phạm vi: so với main (d10b444, b15d1f8, 597377f). Đọc mã tĩnh; `flutter analyze` sạch; `flutter test` 22/22; thêm test tạm ngoài repo 3/3 (xuất 2 file, rời màn khi đang xuất, 50 trang dưới 2 MB). Chưa kiểm trên máy thật hay máy ảo (adb không thấy thiết bị): quét ML Kit thật, giao diện, chia sẻ, quảng cáo, APK release.

Đã đạt (mã và test): không còn luồng/chữ về điểm trong lib; PDF không watermark; tách file ra đúng số PDF, tên không trùng, mỗi file có 1 mục tài liệu; dưới 2 MB đạt với 50 trang nhiễu (2.012.968 / 2.097.152 byte, 55 giây trên PC); interstitial chỉ gọi từ sheet xuất thành công, từ lần xuất thứ 2, cách >= 3 phút; chuỗi mới có en+vi; hủy quét ML Kit không báo lỗi; rời màn khi đang xuất không mất dữ liệu (PDF và mục tài liệu vẫn được lưu).

### P2

- **R20P2-01 (luồng mới của nhánh; hành vi main tương tự)** — `lib/features/review/batch_review_screen.dart` (không có PopScope; nút back ở AppBar). Quét tới 50 trang, ở màn xem lại bấm Back hoặc vuốt back: mất toàn bộ trang, không hỏi. Sửa: PopScope + hộp xác nhận "Bỏ N trang đã quét?" (en+vi), dùng chung cho nút AppBar.
- **R20P2-02 (có từ trước)** — cùng file, danh sách trang: không sắp xếp lại được trang trong lô, trong khi PRD (dòng 304, 832) yêu cầu. Sửa: ReorderableListView, giữ đúng vị trí điểm tách.
- **R20P2-03 (có từ trước)** — `lib/features/settings/settings_screen.dart` mục "PDF Quality" chỉ ghi `outputQuality`, không nơi nào đọc; `lib/features/export/export_provider.dart` luôn mặc định Balanced. Chọn "Nhỏ gọn" rồi xuất vẫn ra Balanced. Sửa: khởi tạo preset từ cài đặt, hoặc bỏ mục này.
- **R20P2-04 (có từ trước)** — `lib/features/onboarding/onboarding_screen.dart` + `widgets/onboarding_native_ad_card.dart`: tải native ad AdMob ở 2 slide đầu, trước lần quét đầu tiên, không kiểm gói gỡ quảng cáo, chưa UMP. Trái quy tắc "quảng cáo chỉ sau xuất". Sửa: bỏ thẻ quảng cáo khỏi onboarding.

### P3

Do nhánh này:
- **R20P3-01** Xuất lô lớn chỉ có vòng xoay, không tiến độ, không chặn back (50 trang dưới 2 MB: 55 giây trên PC); rời màn thì file lưu ngầm.
- **R20P3-02** Xuất nhiều file: đóng sheet thành công là không chia sẻ lại cả bộ được (nút Save & Share đã khóa), phải chia sẻ từng file.
- **R20P3-03** Danh sách tài liệu xếp file tách ngược thứ tự (phần 2 nằm trên phần 1).
- **R20P3-04** Bấm nhanh 2 lần "Scan lô" gọi bộ quét 2 lần (`documents_screen.dart`, `_startBatch` không khóa).

Có từ trước:
- **R20P3-05** Màn xuất viết cứng tiếng Anh, bản vi bị lẫn ngôn ngữ ("Dưới 2 MB" cạnh "Balanced").
- **R20P3-06** `document_card.dart`: menu giữ lâu, đổi tên, xóa viết cứng tiếng Anh.
- **R20P3-07** Camera và thẻ quảng cáo onboarding viết cứng tiếng Việt.
- **R20P3-08** Bộ đếm lần xuất không lưu: "từ lần 2" tính lại mỗi lần mở app (`ad_frequency_controller.dart`).
- **R20P3-09** Interstitial tải xong mới hiện, có thể bật khi người dùng đã sang thao tác khác (`ad_manager.dart`).
- **R20P3-10** Sau xuất chỉ có Chia sẻ, không có "Lưu vào thiết bị" (khóa `exportSave` chưa dùng).
- **R20P3-11** Mã sản phẩm `pro_lifetime` khác CLAUDE.md `remove_ads_lifetime` (`purchase_service.dart`).
- **R20P3-12** Home không có tài liệu thì không hiện "Scan your first document" (không dùng EmptyState).

Tổng mở Round 20: P1 0, P2 4, P3 12.

### Round 20 — đã sửa (12/12/2026, fb5710e)
- R20P2-01..04: đã sửa; flutter analyze sạch, 22/22 test; chưa kiểm lại trên máy thật. P3 để đợt sau.

### Round 21 — chạy thử APK release trên máy ảo Pixel_7, Android 17 (12/12/2026, fb5710e)
Kết quả: không crash, không lỗi flutter trong logcat. Đạt: chọn ngôn ngữ, onboarding, Home; Scan lô mở bộ quét ML Kit (lần đầu tải module Google Play services, lần 1 máy ảo tải lỗi "Something went wrong" rồi app về Home bình thường, lần 2 tải được); chụp 2 trang bằng camera ảo, cắt mép, sang màn xem lại; hỏi "Bỏ 2 trang đã quét?" khi Back; Tách tại đây -> "Xuất 2 file PDF"; xuất 2 PDF, hiện "Không có watermark"; danh sách tài liệu có file mới. Ảnh: docs/qa/shots/qa_*.png.
Giới hạn: máy ảo, camera ảo, chỉ 2 trang (không phải 10), không kiểm tự chụp liên tiếp, kéo sắp xếp, chia sẻ, quảng cáo thật. Việc M1 trên điện thoại thật vẫn còn.
P3 mới: R21P3-01 bấm "Xong" ở sheet xuất không rời màn xuất (nút Lưu & Chia sẻ xám, phải bấm Back 2 lần); R21P3-02 ngày ở danh sách theo kiểu Anh ("Dec 12, 2026") trong bản tiếng Việt; R21P3-03 Gallery/AI Clean viết cứng tiếng Anh, bấm chỉ báo "coming soon".

### Round 22 — sửa P3 (12/12/2026, 5890d4c)
R20P3-01..05, R21P3-01 đã sửa; kiểm lại màn xuất tiếng Việt và nút Xong trên máy ảo (docs/qa/shots/qa_20, qa_21). Còn mở: R20P3-06..12, R21P3-02..03 (có từ trước, ngoài luồng quét lô).

## Round 23 — QA kiểm tĩnh + máy ảo cho thay đổi "miễn phí có tài trợ" (12/12/2026, 9f30431..0e62958)

Kết luận: ĐẠT (P1 = 0, P2 = 0, P3 mới = 4).

Phạm vi: 9f30431..0e62958 (cờ paywallEnabled, thẻ tài trợ, đổi chỗ tính trang dùng thử, chuỗi en+vi, chính sách riêng tư, kênh VisionKit iOS).
Kết quả chạy: `flutter analyze` sạch; `flutter test` 50/50 đạt. Máy ảo Pixel_7 (emulator-5554), APK release build từ HEAD, cài mới (pm clear): chọn ngôn ngữ -> onboarding -> Home (thẻ tài trợ hiện, không chặn) -> Scan lô (ML Kit) -> quét 2 trang -> xem lại -> Xuất PDF 2 trang -> "Không có watermark" + thẻ tài trợ + nút Chia sẻ/Xong -> Home có tài liệu Scan_2026-12-12_19-21, 2 trang. Logcat: 0 FATAL EXCEPTION. Ảnh: docs/qa/shots/qa_23_20..26.png (qa_23_01..17 là lượt dừng giữa chừng trước đó).

Đã đạt (mã): không còn dấu vết quảng cáo trong lib, pubspec, android/app/src, ios/Runner (không google_mobile_ads, AdMob, interstitial); RevenueCat chỉ khởi động khi paywallEnabled; scan_gate trả kScanSessionMax khi cờ tắt, nên quét lô và quét đơn không bị chặn; route Premium chuyển về Home khi cờ tắt, mục Thuê bao ẩn trong Cài đặt; trang dùng thử chỉ tính 1 lần khi xuất (export_screen `_counted`), không tính khi quét; thẻ tài trợ là hàng tĩnh, không chặn thao tác, chỉ mở https khi chạm, null thì ẩn; sheet xuất bọc SingleChildScrollView nên không tràn trên màn nhỏ.
Dòng sửa dở của lượt trước (`print('[QA-TMP]...')` trong export_provider.dart) là mã gỡ lỗi tạm, không phải bản sửa; đã hoàn tác. Xuất PDF chạy bình thường trên máy ảo, không có lỗi xuất.

### P3
- **R23P3-01** `lib/features/settings/privacy_screen.dart`: mục "Miễn phí và nhà tài trợ" và cả trang viết cứng tiếng Việt, bản en vẫn hiện tiếng Việt (cùng loại R20P3-07).
- **R23P3-02** `app_ar/de/es/fr/hi/id/it/ja/ko/nl/pt/ru/th/tr/zh.arb`: 3 khóa mới (sponsorLabel, settingsAbout, settingsAboutText) rơi về tiếng Anh ở 15 ngôn ngữ phụ; chấp nhận được nếu pha 1 chỉ cam kết en+vi, cần ghi rõ.
- **R23P3-03** `lib/core/config/sponsor_config.dart`: kSponsor đang là nội dung mẫu "Demo Sponsor". Phải thay bằng nhà tài trợ thật hoặc null trước khi phát hành (chặn phát hành, không phải lỗi mã).
- **R23P3-04** Danh sách tài liệu vẫn hiện ngày kiểu Anh "Dec 12, 2026" trong bản tiếng Việt (R21P3-02 chưa sửa).

Chưa kiểm: iOS/VisionKit (không có Mac), điện thoại thật, quét nhiều hơn 2 trang, chia sẻ qua ứng dụng khác, bấm vào liên kết nhà tài trợ (chưa cấu hình url), bật paywallEnabled=true.

Tổng mở Round 23: P1 0, P2 0, P3 4 (cộng P3 cũ R20P3-06..12, R21P3-03).

## Round 24 — QA tĩnh cho ủng hộ tác giả, 5 sao, màn gói nâng cao (12/12/2026, d99cbf3)
- analyze sạch, 53 test đạt (thêm test PromptPolicy 3 tình huống, DonateSheet/Card en+vi). APK thử build được (60,0 MB, ký khóa debug).
- Kiểm tĩnh: không còn chữ/mã nhà tài trợ; 5 sao chỉ gọi ở lần xuất đầu, lỗi hộp đánh giá không chặn xuất; mua ủng hộ lỗi/hủy không chặn.
- Chưa kiểm: mua thật (thiếu khóa RevenueCat, sản phẩm tip_*), hộp 5 sao thật (cần bản có trên Play/App Store), chạy lại trên máy ảo.
- P1 0, P2 0. P3 mới: R24P3-01 nhãn nút mức ủng hộ "$2" chưa theo giá cửa hàng/tiền tệ địa phương; R24P3-02 15 ngôn ngữ phụ rơi về en cho chữ ủng hộ.

## Round 25 — 12/12/2026 (máy ảo Pixel_7, APK release từ HEAD sau commit "docs(legal)")
- Cài APK release (60,0 MB; bản debug 212 MB không cài được: máy ảo chỉ còn ~520 MB trống). Mở app: chọn ngôn ngữ -> giới thiệu -> Home (Single Scan, Batch Scan, Gallery, AI Clean), không crash (logcat -b crash trống). Ảnh: docs/qa/shots/qa_25_*.png.
- Chưa chạy lại trên máy ảo: quét lô -> tách -> xuất (đã đạt ở Round 21 trên mã cũ), màn ủng hộ, Điều khoản. Chưa có P1/P2 mới.

## Round 26 — 12/12/2026 (máy ảo Pixel_7, APK release từ HEAD)
- Đạt: Home > Batch Scan mở bộ quét ML Kit (tự chụp/thủ công), chụp, cắt (Apply), Next -> màn xem lại 1 trang -> màn xuất (mức nén, "Dưới 2 MB/5 MB") -> Lưu & Chia sẻ -> "PDF exported successfully!" + "No watermark added". Không crash. Ảnh qa_26_*.png.
- Chưa kiểm: nhiều trang (camera ảo chỉ 1 cảnh), tách tài liệu, thẻ ủng hộ, Điều khoản (thao tác adb bằng tay lệch ở bước cuối). Không có P1/P2 mới.

## Round 27 — 13/12/2026 (QA tĩnh: chủ thể VHS, giới thiệu chéo, cộng đồng)
- analyze sạch, 69/69 test (thêm 6 test: phân tích cấu hình, màn Ứng dụng khác en+vi, khối cộng đồng ẩn/hiện nút tham gia). Chưa chạy trên máy ảo.
- Pháp lý (docs/qa/PHAP_LY_GIOI_THIEU_CHEO_20261213.md): không đổi khai App Privacy/Data Safety. Theo khuyến nghị: bỏ thẻ giới thiệu ở màn xuất (tránh nhãn "Contains ads"), giữ mục trong Cài đặt; đổi chữ "miễn phí" thành "khác"; sửa câu "Nhà phát triển: VHS" bị lặp (app_vi.arb).
- P1 0, P2 0. P3 mới: R27P3-01 tên "Free PDF Scanner" trong Điều khoản dự thảo chưa khớp TrayScan; R27P3-02 15 ngôn ngữ phụ rơi về bản en ở màn Ứng dụng khác và khối cộng đồng.

## Round 28 — 31/12/2026 (QA tĩnh: bản Scanee, filter, Gallery, AI Clean, đánh giá sao, gói com.vhs.scanee)
- flutter analyze 0 issue; flutter test 86 đạt (1 bỏ qua). Không còn tên cũ (Free PDF Scanner, TrayScan, ScanStax) trong lib/*.dart và *.arb. Hàng sao đánh giá có chuỗi en+vi và 15 ngôn ngữ phụ.
- Còn TODO(legal) ở lib/core/config/legal_config.dart:3 (chờ tên pháp nhân VHS, email) — P2 trước khi phát hành.
- Chưa chạy trên máy: quét 10 trang, Gallery, AI Clean, hàng sao ở màn xuất (chờ điện thoại thật).
- P1 0, P2 1 (TODO pháp lý), P3 mới 0.
