# Feature Map — Cái gì đã có, cái gì còn thiếu

Trạng thái từng module tính đến lần commit gần nhất.

---

## Luồng core: Scan → Crop → Enhance → Review → Export → Save

```
[Camera]──►[Crop]──►[Enhance]──►[Review]──►[Export]──►[DB + File]──►[Home]
```

| Bước | File chính | Trạng thái | Ghi chú |
|------|-----------|------------|---------|
| Scan (UI + provider) | `features/scan/scan_screen.dart` | ✅ Thật | Gọi platform channel |
| Scan (Android channel) | `features/scan/platform/android_scanner_channel.dart` | ⚠️ Bridge only | Native Kotlin chưa viết |
| Scan (iOS channel) | `features/scan/platform/ios_scanner_channel.dart` | ⚠️ Bridge only | Native Swift chưa viết |
| Crop / page review | `features/crop/` | ✅ Thật | Xem ảnh, xóa trang |
| Enhance filters | `features/enhance/` | ✅ Thật | 4 filter thật với `image` package |
| Review & reorder | `features/review/` | ✅ Thật | Drag-to-reorder, add page, delete |
| Export PDF | `features/export/export_provider.dart` | ✅ Thật | Build PDF xong, lưu vào DB + disk |
| Share PDF | `features/export/export_screen.dart` | ✅ Thật | `share_plus` XFile |

---

## Core Modules

| Module | File | Trạng thái | Ghi chú |
|--------|------|------------|---------|
| Router (10 routes) | `core/router/app_router.dart` | ✅ Thật | |
| Theme / Colors | `core/theme/` | ✅ Thật | |
| DB schema | `core/storage/database.dart` | ✅ Thật | Drift SQLite |
| DocumentRepository | `core/storage/repositories/` | ✅ Thật | CRUD đầy đủ |
| PDF builder (4 preset) | `core/pdf/pdf_builder.dart` | ✅ Thật | Không watermark |
| Image filters | `features/enhance/image_filters.dart` | ✅ Thật | Sophisticated Clean filter |
| Ads (AdMob) | `core/ads/ad_manager.dart` | ✅ Logic thật | IDs là test, cần đổi trước release |
| Ad frequency control | `core/ads/ad_frequency_controller.dart` | ✅ Thật | 3 min cooldown, bỏ qua export đầu |
| UMP consent (GDPR) | `core/ads/ad_consent_service.dart` | ✅ Thật | |
| IAP (RevenueCat) | `core/iap/purchase_service.dart` | ✅ Logic thật | Keys là placeholder |
| IAP provider | `core/iap/iap_provider.dart` | ✅ Thật | Cache SharedPreferences, fallback offline |
| Permissions | `core/permissions/permission_service.dart` | ✅ Thật | Camera + Photos |
| Localization (en+vi) | `core/l10n/arb/` | ✅ Thật | ARB + generated classes |
| App startup sequence | `app/app_startup.dart` | ✅ Thật | Firebase → Ads → IAP |
| Filename generator | `core/utils/filename_generator.dart` | ✅ Thật | `Scan_YYYYMMDD_HHmmss.pdf` |
| File size formatter | `core/utils/file_size_formatter.dart` | ✅ Thật | |

---

## Feature Screens

| Screen | File | Trạng thái | Ghi chú |
|--------|------|------------|---------|
| Home (document list) | `features/documents/documents_screen.dart` | ✅ Thật | Grid 2 cột, sort, banner ad |
| Document card | `features/documents/widgets/document_card.dart` | ✅ Thật | Rename / Share / Delete hoạt động |
| Settings | `features/settings/settings_screen.dart` | ✅ Thật | Contact email chưa launch mailto |
| Remove Ads | `features/premium/remove_ads_screen.dart` | ✅ Thật | |
| Restore Purchases | `features/premium/restore_button.dart` | ✅ Thật | |
| Onboarding | `features/onboarding/` | ✅ Thật | Hiện sau export đầu tiên |
| Privacy Policy | `features/legal/privacy_screen.dart` | ✅ Thật | Mở URL bằng url_launcher |

---

## Cái chưa có (Phase 2+)

| Tính năng | Ghi chú |
|-----------|---------|
| Native Android scanner (Kotlin) | Cần viết ML Kit Document Scanner trong `MainActivity.kt` |
| Native iOS scanner (Swift) | Cần viết VNDocumentCameraViewController trong `AppDelegate.swift` |
| Gallery import | `image_picker` đã có trong pubspec, chưa có UI |
| OCR / searchable PDF | Phase 3 |
| Document rename inline | Đã implement qua long-press options sheet |
| In-app rating prompt | Phase 2 — chỉ sau N successful exports |
| Contact Support (mailto) | `settings_screen.dart` onTap còn trống |
| Dark mode theming | `app_theme.dart` có dark theme stub, chưa test |

---

## Dependency graph (tham khảo khi thêm feature mới)

```
main.dart
  └─ app/app.dart (MaterialApp.router)
       └─ core/router/app_router.dart
            └─ features/*/*_screen.dart
                 └─ features/*/*_provider.dart  (@riverpod)
                      └─ core/storage/repositories/
                           └─ core/storage/database.dart (Drift)
```

Provider hierarchy:
```
databaseProvider (AppDatabase)
  └─ documentRepositoryProvider (DocumentRepository)
       ├─ documentsProvider (Stream<List<Document>>)    ← home screen
       └─ ExportSession.buildPdf()                     ← saves to DB after export
```
