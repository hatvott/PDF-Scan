# Flutter Architecture Guide

## Tech Stack

| Layer | Choice | Reason |
|-------|--------|--------|
| Framework | Flutter 3.x | Single codebase, adaptive UI |
| State management | Riverpod 2.x | Compile-safe, testable, no boilerplate |
| Local DB | Hive 2 | Fast, no-SQL, works offline |
| Camera | `camera` + `google_mlkit_document_scanner` | Native doc detection |
| PDF | `pdf` + `printing` | Generates PDF from images, no server |
| Image processing | `image` 4.x + `tflite_flutter` (AI clean) | Pure Dart processing, optional TFLite |
| Ads | `google_mobile_ads` | Rewarded + Interstitial |
| Adaptive UI | `flutter_platform_widgets` | Switches M3 ↔ Cupertino per platform |
| Storage (points) | `shared_preferences` | Simple KV, synchronous read |

---

## Folder Structure

```
lib/
├── main.dart                    ← app entry, theme setup, routing
├── core/
│   ├── theme/
│   │   ├── tokens.dart          ← color, typography constants
│   │   ├── android_theme.dart   ← Material 3 ThemeData
│   │   └── ios_theme.dart       ← Cupertino ThemeData
│   ├── services/
│   │   ├── points_service.dart  ← read/write points (SharedPreferences)
│   │   ├── ads_service.dart     ← load/show rewarded ads
│   │   ├── pdf_service.dart     ← image list → PDF bytes
│   │   ├── scanner_service.dart ← camera, document detection
│   │   └── enhance_service.dart ← image filters, AI clean
│   ├── storage/
│   │   ├── document_store.dart  ← Hive box: saved documents
│   │   └── settings_store.dart  ← Hive box: user preferences
│   └── widgets/
│       ├── platform_widget.dart ← PlatformWidget helper
│       ├── points_badge.dart    ← shared points chip
│       └── ad_strip.dart        ← dismissible earn strip
├── features/
│   ├── onboarding/
│   │   └── onboarding_screen.dart
│   ├── home/
│   │   ├── home_screen.dart
│   │   ├── home_provider.dart
│   │   └── widgets/
│   │       ├── action_grid.dart
│   │       ├── earn_section.dart
│   │       ├── native_ad_card.dart
│   │       └── recent_docs.dart
│   ├── scan/
│   │   ├── camera_screen.dart
│   │   ├── camera_provider.dart
│   │   ├── crop_screen.dart
│   │   ├── enhance_screen.dart
│   │   └── ai_clean_screen.dart
│   ├── batch_scan/
│   │   ├── batch_scan_screen.dart
│   │   ├── batch_scan_provider.dart  ← auto-detect + countdown logic
│   │   └── batch_review_screen.dart
│   ├── review/
│   │   └── review_pages_screen.dart
│   ├── export/
│   │   ├── export_pdf_screen.dart
│   │   └── export_success_screen.dart
│   ├── library/
│   │   ├── library_screen.dart
│   │   └── document_detail_screen.dart
│   └── settings/
│       ├── settings_screen.dart
│       ├── earn_points_screen.dart
│       └── privacy_screen.dart
└── app_router.dart              ← GoRouter config
```

---

## Routing (GoRouter)

```dart
final router = GoRouter(routes: [
  GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
  GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingScreen()),
  GoRoute(path: '/scan', builder: (_, __) => const CameraScreen()),
  GoRoute(path: '/scan/batch', builder: (_, __) => const BatchScanScreen()),
  GoRoute(path: '/crop', builder: (_, state) => CropScreen(file: state.extra as File)),
  GoRoute(path: '/enhance', builder: (_, state) => EnhanceScreen(file: state.extra as File)),
  GoRoute(path: '/ai-clean', builder: (_, state) => AiCleanScreen(file: state.extra as File)),
  GoRoute(path: '/review', builder: (_, state) => ReviewPagesScreen(pages: state.extra as List<File>)),
  GoRoute(path: '/batch-review', builder: (_, state) => BatchReviewScreen(pages: state.extra as List<File>)),
  GoRoute(path: '/export', builder: (_, state) => ExportPdfScreen(pages: state.extra as List<File>)),
  GoRoute(path: '/export/success', builder: (_, state) => ExportSuccessScreen(result: state.extra as ExportResult)),
  GoRoute(path: '/library', builder: (_, __) => const LibraryScreen()),
  GoRoute(path: '/document/:id', builder: (_, state) => DocumentDetailScreen(id: state.pathParameters['id']!)),
  GoRoute(path: '/earn-points', builder: (_, __) => const EarnPointsScreen()),
  GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
  GoRoute(path: '/privacy', builder: (_, __) => const PrivacyScreen()),
]);
```

---

## Data Models

```dart
// Document saved to Hive
@HiveType(typeId: 0)
class ScannedDocument {
  @HiveField(0) final String id;
  @HiveField(1) final String name;
  @HiveField(2) final String pdfPath;      // local file path
  @HiveField(3) final List<String> thumbPaths;
  @HiveField(4) final int pageCount;
  @HiveField(5) final DateTime createdAt;
  @HiveField(6) final int fileSizeBytes;
}

// User settings
@HiveType(typeId: 1)
class AppSettings {
  @HiveField(0) int autoApproveDelaySeconds;  // 3, 4, or 5
  @HiveField(1) bool showEarnStripInCamera;
  @HiveField(2) String outputQuality;         // 'compact' | 'balanced' | 'best'
}

// Export result passed to success screen
class ExportResult {
  final String pdfPath;
  final int pageCount;
  final int pointsSpent;
  final int pointsRemaining;
}
```

---

## Key Providers (Riverpod)

```dart
// Points — read from SharedPreferences, global
final pointsProvider = StateNotifierProvider<PointsNotifier, int>((ref) {
  return PointsNotifier();
});

// Current scan session
final scanSessionProvider = StateNotifierProvider<ScanSessionNotifier, ScanSessionState>((ref) {
  return ScanSessionNotifier();
});

// Batch scan state (auto-detect + countdown)
final batchScanProvider = StateNotifierProvider<BatchScanNotifier, BatchScanState>((ref) {
  return BatchScanNotifier(ref.read(pointsProvider.notifier));
});

// Documents library
final documentsProvider = FutureProvider<List<ScannedDocument>>((ref) {
  return ref.read(documentStoreProvider).getAll();
});
```

---

## Scan Flow (Single Page)

```
CameraScreen
  └─ user taps shutter → CropScreen(file)
       └─ user confirms crop → EnhanceScreen(file)
            └─ user picks filter → AiCleanScreen(file) [optional]
                 └─ user taps "Lưu" → ReviewPagesScreen(pages)
                      └─ user taps "Xuất PDF" → ExportPdfScreen(pages)
                           └─ export completes → ExportSuccessScreen(result)
```

## Scan Flow (Batch)

```
BatchScanScreen
  ├─ [auto-detect loop: frame analysis → confidence > 0.85 → 1.5s countdown → auto-capture]
  ├─ [per-page: show approval card with 3–5s countdown bar → auto-approve OR user rejects]
  ├─ repeat until user taps "Kết thúc"
  └─ BatchReviewScreen(pages)
       └─ user taps "Xuất PDF" → ExportPdfScreen(pages)
```

---

## pubspec.yaml (key dependencies)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Camera & document scanning
  camera: ^0.11.0
  google_mlkit_document_scanner: ^0.1.0
  
  # PDF generation
  pdf: ^3.10.0
  printing: ^5.12.0
  
  # Image processing
  image: ^4.1.0
  # tflite_flutter: ^0.10.0   ← enable when AI clean model is ready
  
  # Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.2.0
  path_provider: ^2.1.0
  
  # Ads
  google_mobile_ads: ^4.0.0
  
  # State
  flutter_riverpod: ^2.4.0
  
  # Routing
  go_router: ^12.0.0
  
  # Adaptive UI
  flutter_platform_widgets: ^6.0.0
  
  # Utilities
  uuid: ^4.0.0
  intl: ^0.18.0

dev_dependencies:
  hive_generator: ^2.0.0
  build_runner: ^2.4.0
```
