# Gap Analysis — Free PDF Scanner Implementation Plans vs UXUI-RQ

**Date:** 2026-06-27
**Reviewer:** PM Agent

---

## Summary of What the 5 Plans Cover

| Plan | Scope |
|------|-------|
| Plan 1 — Foundation Services | PointsService, AdsService, EnhanceService, LanguageService, DocumentStore, AppSettings (Hive), RemoteConfig, core Riverpod providers, pubspec deps, app startup |
| Plan 2 — Camera + Crop | Custom CameraScreen with ML Kit document detection, real-time overlay, earn strip, points HUD, CropScreen with 4-corner perspective warp via `image.copyRectify()` |
| Plan 3 — Screens | 14 screens: Onboarding (3 slides), Home (action grid, earn section, native ad), EarnPoints, ExportPDF, ExportSuccess, Settings, AI Clean, Pro/Language-select screens |
| Plan 4 — Batch Scan | BatchScanScreen (dual timer loop: 1.5s capture ring + 3-5s approval card), BatchReviewScreen with cost preview strip, full batch to export wiring |
| Plan 5 — i18n + PM Workflow | 17-locale ARB files (en, vi + 15 languages), RTL support for Arabic, MaterialApp locale wiring, master PM orchestration script |

---

## Gaps vs UXUI-RQ

### Gap 1: ReviewPages screen (Screen 06) not in any plan

SCREENS_SPEC.md defines Screen 06 — Review Pages (`/review`) with a 2-column reorderable page grid, add-page card, points info row, and "Xuat PDF" button. Plan 3's file map lists no `review_pages_screen.dart` among new or modified files. There is no dedicated ReviewPagesScreen task across Plans 1-5.

### Gap 2: Document Detail screen (Screen 09) not explicitly planned

SCREENS_SPEC.md defines Screen 09 — Document Detail (`/document/:id`) with PDF preview, metadata row, page thumbnail grid, and share/delete actions. Neither Plan 3 nor any other plan includes a task for `document_detail_screen.dart`.

### Gap 3: Privacy screen (Screen 12) missing

SCREENS_SPEC.md defines Screen 12 — Privacy (`/privacy`) with 3 commitment cards and a scrollable full policy text. No plan includes a task for `privacy_screen.dart`.

### Gap 4: Hive vs drift storage conflict unresolved

The UXUI-RQ ARCHITECTURE.md specifies Hive 2 for document storage and SharedPreferences for points. The existing CLAUDE.md architecture specifies `drift` (type-safe SQLite). Plan 1 follows the UXUI-RQ spec (Hive), which means the existing drift-based `database.dart` in `core/storage/` will conflict unless explicitly migrated or removed. No plan addresses this migration.

### Gap 5: Onboarding native ad cards (slides 1 and 2) not tasked in Plan 3

SCREENS_SPEC.md requires native app promo cards (60px, labeled "Duoc tai tro") embedded in onboarding slides 1 and 2. Plan 3 rewrites OnboardingScreen but its task list focuses on slide copy and CTA logic; there is no explicit task for loading or rendering the native ad unit on slides 1-2.

---

## Gaps Not Found (Confirmed Covered)

- Points system (deduct/earn/gate) — Plan 1
- Rewarded ad (+5) and rewarded interstitial (+30) — Plan 1 + Plan 3
- PDF generation with no watermark — Plan 1 (pdf_service.dart, referenced in export flow)
- Batch scan dual-timer loop — Plan 4
- Export flow with points deduction — Plan 3 (export_provider.dart)
- 17-locale i18n — Plan 5
- Settings screen (auto-approve delay, output quality, earn strip toggle) — Plan 3
- Earn Points screen — Plan 3
- AI Clean screen (before/after split view) — Plan 3
- Batch Review with cost preview strip — Plan 4

---

## Go / No-Go Recommendation

**No-Go — resolve 5 gaps before execution.**

Critical gaps (1, 2, 3) mean three required MVP screens have no implementation task assigned across any plan. Gap 4 (Hive vs drift storage conflict) will cause runtime failures if not resolved before Plan 1 executes. Gap 5 is lower severity but required for onboarding monetization.

**Required actions before execution:**

1. Add ReviewPagesScreen task to Plan 3 (or a new Plan 3b addendum).
2. Add DocumentDetailScreen task to Plan 3.
3. Add PrivacyScreen task to Plan 3.
4. Add explicit storage migration/cleanup task in Plan 1 (remove drift or document coexistence decision).
5. Add native ad loading tasks for onboarding slides 1 and 2 to Plan 3.

Once these 5 items are addressed, all 14 MVP screens will have task coverage and the plans are ready to execute.
