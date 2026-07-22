# Feature Implementation Specifications

---

## 1. Points System

### PointsService

```dart
// lib/core/services/points_service.dart
class PointsNotifier extends StateNotifier<int> {
  static const _key = 'scan_points';
  static const _initialPoints = 100;
  final SharedPreferences _prefs;

  PointsNotifier(this._prefs)
    : super(_prefs.getInt(_key) ?? _initialPoints);

  bool canScan(int pages) => state >= pages;

  Future<void> deductForScan(int pages) async {
    final next = (state - pages).clamp(0, 99999);
    state = next;
    await _prefs.setInt(_key, next);
  }

  Future<void> addPoints(int amount) async {
    final next = state + amount;
    state = next;
    await _prefs.setInt(_key, next);
  }
}

final pointsProvider = StateNotifierProvider<PointsNotifier, int>((ref) {
  final prefs = ref.watch(prefsProvider);
  return PointsNotifier(prefs);
});
```

### Points Gate (before scan)

```dart
// Before starting scan or batch export, always check:
Future<bool> checkAndDeductPoints(WidgetRef ref, int pages, BuildContext ctx) async {
  final notifier = ref.read(pointsProvider.notifier);
  if (!notifier.canScan(pages)) {
    // Navigate to earn points screen with message
    ctx.push('/earn-points', extra: 'not_enough');
    return false;
  }
  await notifier.deductForScan(pages);
  return true;
}
```

---

## 2. Ads Service

### Rewarded Ad (+5 points) and Rewarded Interstitial (+30 points)

```dart
// lib/core/services/ads_service.dart
class AdsService {
  RewardedAd? _rewardedAd;
  RewardedInterstitialAd? _rewardedInterstitialAd;

  // Load on EarnPointsScreen init
  Future<void> loadRewardedAd() async {
    await RewardedAd.load(
      adUnitId: Platform.isAndroid
        ? 'ca-app-pub-ANDROID_SHORT_AD_ID'
        : 'ca-app-pub-IOS_SHORT_AD_ID',
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) => _rewardedAd = ad,
        onAdFailedToLoad: (err) => debugPrint('Rewarded load failed: $err'),
      ),
    );
  }

  Future<void> loadRewardedInterstitialAd() async {
    await RewardedInterstitialAd.load(
      adUnitId: Platform.isAndroid
        ? 'ca-app-pub-ANDROID_CLIP_AD_ID'
        : 'ca-app-pub-IOS_CLIP_AD_ID',
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (ad) => _rewardedInterstitialAd = ad,
        onAdFailedToLoad: (err) => debugPrint('Interstitial load failed: $err'),
      ),
    );
  }

  // Show short ad → +5 points
  Future<void> showRewardedAd({required Function(int) onEarned}) async {
    if (_rewardedAd == null) { await loadRewardedAd(); }
    _rewardedAd?.show(
      onUserEarnedReward: (_, reward) => onEarned(5),
    );
    _rewardedAd = null;
  }

  // Show video clip → +30 points
  Future<void> showVideoClipAd({required Function(int) onEarned}) async {
    if (_rewardedInterstitialAd == null) { await loadRewardedInterstitialAd(); }
    _rewardedInterstitialAd?.show(
      onUserEarnedReward: (_, reward) => onEarned(30),
    );
    _rewardedInterstitialAd = null;
  }
}
```

---

## 3. Document Scanner

### Single-page scan (using ML Kit DocumentScanner)

```dart
// lib/core/services/scanner_service.dart
class ScannerService {
  Future<List<File>?> scanSinglePage() async {
    final scanner = DocumentScanner(
      options: DocumentScannerOptions(
        documentFormat: DocumentFormat.jpeg,
        mode: ScannerMode.full,
        pageLimit: 1,
        isGalleryImport: false,
      ),
    );
    final result = await scanner.startDocumentScanning();
    return result.images.map((img) => File(img.path)).toList();
  }
}
```

---

## 4. Batch Scan (Custom auto-detect flow)

This is the most complex feature. Two countdown loops:

### Loop 1 — Auto-capture (1.5s after detection stabilizes)

```dart
// lib/features/batch_scan/batch_scan_provider.dart
class BatchScanNotifier extends StateNotifier<BatchScanState> {
  final CameraController _camera;
  final PointsNotifier _points;
  Timer? _captureTimer;
  Timer? _approveTimer;

  BatchScanNotifier(this._camera, this._points)
    : super(const BatchScanState());

  // Called on each camera frame
  void onFrameAnalyzed(double confidence) {
    state = state.copyWith(detectionConfidence: confidence);

    if (confidence >= 0.85 && !state.isCountingDownCapture) {
      _startCaptureCountdown();
    } else if (confidence < 0.85) {
      _captureTimer?.cancel();
      state = state.copyWith(isCountingDownCapture: false, captureProgress: 0);
    }
  }

  void _startCaptureCountdown() {
    state = state.copyWith(isCountingDownCapture: true);
    // Animate captureProgress from 0 → 1 over 1.5s
    _captureTimer = Timer(const Duration(milliseconds: 1500), _capturePhoto);
  }

  Future<void> _capturePhoto() async {
    state = state.copyWith(isCountingDownCapture: false, captureProgress: 0);
    final xFile = await _camera.takePicture();
    final file = File(xFile.path);
    _startApprovalCountdown(file);
  }

  // Loop 2 — Auto-approve (user-configured 3-5s)
  void _startApprovalCountdown(File page) {
    final delay = state.autoApproveDelay;  // from settings
    state = state.copyWith(
      pendingPage: page,
      isCountingDownApproval: true,
      approvalProgress: 0,
    );
    _approveTimer = Timer(delay, () => _approvePage(page));
    // Also animate approvalProgress from 0 → 1 over `delay`
  }

  void approvePage() {
    _approveTimer?.cancel();
    _approvePage(state.pendingPage!);
  }

  void rejectPage() {
    _approveTimer?.cancel();
    state = state.copyWith(
      pendingPage: null,
      isCountingDownApproval: false,
      approvalProgress: 0,
    );
    // Return to camera viewfinder automatically
  }

  void _approvePage(File page) {
    final updated = [...state.approvedPages, page];
    state = state.copyWith(
      approvedPages: updated,
      pendingPage: null,
      isCountingDownApproval: false,
      approvalProgress: 0,
    );
  }

  void finishSession() {
    _captureTimer?.cancel();
    _approveTimer?.cancel();
    // Navigate to batch review with approvedPages
  }
}

class BatchScanState {
  final List<File> approvedPages;
  final File? pendingPage;
  final double detectionConfidence;   // 0.0 → 1.0
  final bool isCountingDownCapture;
  final double captureProgress;       // 0.0 → 1.0 (ring animation)
  final bool isCountingDownApproval;
  final double approvalProgress;      // 0.0 → 1.0 (bar animation, yellow)
  final Duration autoApproveDelay;    // from settings, default 3s
  // ...
}
```

### Batch Scan UI Key Elements

```dart
// On the shutter button — ring countdown animation
AnimatedBuilder(
  animation: _captureAnimation,
  builder: (_, __) => SizedBox(
    width: 80, height: 80,
    child: CircularProgressIndicator(
      value: state.captureProgress,
      strokeWidth: 3,
      color: AppColors.primary,
    ),
  ),
)

// Approval card (slides up from bottom)
if (state.isCountingDownApproval)
  ApprovalCard(
    thumbFile: state.pendingPage!,
    progress: state.approvalProgress,  // yellow progress bar
    onApprove: () => ref.read(batchScanProvider.notifier).approvePage(),
    onReject: () => ref.read(batchScanProvider.notifier).rejectPage(),
  ),
```

---

## 5. PDF Generation (No Watermark)

```dart
// lib/core/services/pdf_service.dart
class PdfService {
  Future<Uint8List> imagesToPdf(
    List<File> images, {
    String quality = 'balanced',  // 'compact' | 'balanced' | 'best'
  }) async {
    final pdf = pw.Document(compress: quality != 'best');

    for (final file in images) {
      final bytes = await file.readAsBytes();
      final image = pw.MemoryImage(bytes);
      pdf.addPage(pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Image(image, fit: pw.BoxFit.contain),
      ));
    }

    return pdf.save();  // clean PDF, no watermark, no server call
  }

  Future<File> savePdf(Uint8List bytes, String name) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/pdfs/$name.pdf';
    final file = File(path)..createSync(recursive: true);
    await file.writeAsBytes(bytes);
    return file;
  }
}
```

---

## 6. AI Enhancement

### Basic (pure Dart, no model)

```dart
// lib/core/services/enhance_service.dart
import 'package:image/image.dart' as img;

class EnhanceService {
  img.Image autoEnhance(img.Image input) {
    var out = img.adjustColor(input,
      contrast: 1.45,
      brightness: 1.05,
      saturation: 0.0,   // desaturate slightly for document feel
    );
    return out;
  }

  img.Image toBW(img.Image input) => img.grayscale(input);

  img.Image sharpen(img.Image input) => img.convolution(input, filter: [
    0, -1, 0,
    -1, 5, -1,
    0, -1, 0,
  ]);
}
```

### AI Clean (TFLite model — Phase 2)

```dart
// Enable when model asset `assets/models/doc_clean.tflite` is bundled
Future<img.Image> aiClean(img.Image input) async {
  final interpreter = await Interpreter.fromAsset('models/doc_clean.tflite');
  final inputTensor = _preprocessImage(input);
  final outputTensor = List.filled(1 * 1024 * 1024 * 3, 0.0).reshape([1, 1024, 1024, 3]);
  interpreter.run(inputTensor, outputTensor);
  return _postprocessOutput(outputTensor);
}
```

---

## 7. Settings

Key user settings stored in Hive:

| Setting | Type | Default | UI |
|---------|------|---------|-----|
| `autoApproveDelay` | int (seconds) | 3 | Segmented: 3s / 4s / 5s |
| `outputQuality` | String | 'balanced' | Segmented: Nhỏ gọn / Cân bằng / Cao nhất |
| `showEarnStripInCamera` | bool | true | Toggle |
| `language` | String | 'vi' | Select (Phase 2 i18n) |

---

## 8. Document Library

```dart
// lib/core/storage/document_store.dart
class DocumentStore {
  final Box<ScannedDocument> _box;

  Future<void> save(ScannedDocument doc) => _box.put(doc.id, doc);
  List<ScannedDocument> getAll() =>
    _box.values.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  Future<void> delete(String id) => _box.delete(id);
  ScannedDocument? getById(String id) => _box.get(id);
}
```

---

## 9. Export Flow

```dart
// Export PDF button tapped from ExportPdfScreen
Future<void> handleExport(WidgetRef ref, BuildContext ctx, List<File> pages) async {
  final quality = ref.read(settingsProvider).outputQuality;
  final canScan = await checkAndDeductPoints(ref, pages.length, ctx);
  if (!canScan) return;

  final bytes = await PdfService().imagesToPdf(pages, quality: quality);
  final name = 'scan_${DateTime.now().millisecondsSinceEpoch}';
  final file = await PdfService().savePdf(bytes, name);

  final doc = ScannedDocument(
    id: const Uuid().v4(),
    name: name,
    pdfPath: file.path,
    thumbPaths: pages.map((f) => f.path).toList(),
    pageCount: pages.length,
    createdAt: DateTime.now(),
    fileSizeBytes: await file.length(),
  );
  await ref.read(documentStoreProvider).save(doc);

  final result = ExportResult(
    pdfPath: file.path,
    pageCount: pages.length,
    pointsSpent: pages.length,
    pointsRemaining: ref.read(pointsProvider),
  );
  ctx.go('/export/success', extra: result);
}
```

---

## 10. Onboarding & First Launch

```dart
// Show onboarding only on first launch
final isFirstLaunch = prefs.getBool('first_launch') ?? true;
if (isFirstLaunch) {
  await prefs.setBool('first_launch', false);
  // Initialize points
  await ref.read(pointsProvider.notifier).addPoints(0);  // sets 100 default
  context.go('/onboarding');
}
```

Onboarding slide 3 triggers pre-load of RewardedInterstitialAd so it's ready when user taps "Xem clip".
