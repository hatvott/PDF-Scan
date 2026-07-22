# Thêm tính năng mới vào base

Hướng dẫn step-by-step để bổ sung feature vào codebase Free PDF Scanner theo đúng architecture pattern đã có.

---

## Anatomy của một feature

```
lib/features/<feature>/
  <feature>_screen.dart       # ConsumerWidget / ConsumerStatefulWidget
  <feature>_provider.dart     # @riverpod class + state class
  <feature>_provider.g.dart   # GENERATED — không sửa tay
  widgets/                    # Widget con dùng riêng trong feature này
  models/                     # Data classes nếu không lưu DB
```

Quy tắc:
- Screen chỉ đọc state qua `ref.watch()`, gọi action qua `ref.read().notifier`
- Logic nằm trong provider notifier, không trong widget
- Nếu cần DB → dùng `DocumentRepository` (hoặc tạo repository mới)
- Nếu cần navigate → `context.go(Routes.x)` hoặc `context.push(Routes.x)`

---

## Ví dụ đầy đủ: Thêm tính năng "Gallery Import"

Mục tiêu: Người dùng chọn ảnh từ thư viện → vào luồng Enhance → Review → Export như bình thường.

---

### Bước 1 — Tạo provider

`lib/features/gallery/gallery_provider.dart`

```dart
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'gallery_provider.g.dart';

enum GalleryStatus { idle, picking, done, error }

class GalleryState {
  const GalleryState({
    required this.status,
    this.imagePaths = const [],
    this.error,
  });
  final GalleryStatus status;
  final List<String> imagePaths;
  final String? error;
}

@riverpod
class GallerySession extends _$GallerySession {
  @override
  GalleryState build() => const GalleryState(status: GalleryStatus.idle);

  Future<void> pickImages() async {
    state = const GalleryState(status: GalleryStatus.picking);
    try {
      final picker = ImagePicker();
      final files = await picker.pickMultiImage(imageQuality: 90);
      if (files.isEmpty) {
        state = const GalleryState(status: GalleryStatus.idle);
        return;
      }
      state = GalleryState(
        status: GalleryStatus.done,
        imagePaths: files.map((f) => f.path).toList(),
      );
    } catch (e) {
      state = GalleryState(status: GalleryStatus.error, error: e.toString());
    }
  }
}
```

---

### Bước 2 — Chạy code gen

```bash
dart run build_runner build --delete-conflicting-outputs
```

File `gallery_provider.g.dart` được tạo tự động.

---

### Bước 3 — Tạo screen

`lib/features/gallery/gallery_screen.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import 'gallery_provider.dart';

class GalleryScreen extends ConsumerWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(gallerySessionProvider);

    ref.listen(gallerySessionProvider, (_, next) {
      if (next.status == GalleryStatus.done && next.imagePaths.isNotEmpty) {
        // Vào enhance giống hệt scan flow
        context.push(Routes.enhance, extra: next.imagePaths);
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Import from Gallery')),
      body: Center(
        child: state.status == GalleryStatus.picking
            ? const CircularProgressIndicator()
            : ElevatedButton.icon(
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Choose Photos'),
                onPressed: () =>
                    ref.read(gallerySessionProvider.notifier).pickImages(),
              ),
      ),
    );
  }
}
```

---

### Bước 4 — Thêm route

`lib/core/router/app_router.dart`

```dart
// 1. Thêm constant
abstract final class Routes {
  static const gallery = '/gallery';   // thêm dòng này
  // ... các route cũ
}

// 2. Thêm GoRoute vào _routes
GoRoute(
  path: Routes.gallery,
  name: 'gallery',
  builder: (context, state) => const GalleryScreen(),
),
```

Sau khi chỉnh router, chạy lại code gen:

```bash
dart run build_runner build --delete-conflicting-outputs
```

---

### Bước 5 — Gắn entry point (ví dụ: thêm nút vào home screen)

`lib/features/documents/documents_screen.dart`

```dart
// Trong AppBar hoặc FAB, thêm nút gallery
IconButton(
  icon: const Icon(Icons.photo_library_outlined),
  onPressed: () => context.push(Routes.gallery),
),
```

---

### Bước 6 — Kiểm tra

```bash
flutter analyze
flutter test
flutter run
```

---

## Template: Feature chỉ có UI (không cần provider)

Khi feature chỉ hiển thị thông tin tĩnh hoặc chỉ gọi repository:

```dart
// Không cần _provider.dart nếu feature đơn giản
class SimpleScreen extends ConsumerWidget {
  const SimpleScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(documentsProvider);
    return docs.when(
      data: (list) => ListView(...),
      loading: () => const CircularProgressIndicator(),
      error: (e, _) => Text('Error: $e'),
    );
  }
}
```

---

## Template: Feature cần lưu DB

Luôn đi qua `DocumentRepository` — không gọi Drift trực tiếp trong widget/screen.

```dart
// Trong provider notifier
Future<void> saveResult(String pdfPath, int pageCount) async {
  final repo = ref.read(documentRepositoryProvider);
  await repo.insert(DocumentsTableCompanion(
    name: Value('Scan_${DateTime.now().millisecondsSinceEpoch}'),
    createdAt: Value(DateTime.now()),
    pageCount: Value(pageCount),
    pdfPath: Value(pdfPath),
  ));
}
```

---

## Template: Thêm bảng DB mới

1. Tạo `lib/core/storage/tables/receipts_table.dart`:
```dart
import 'package:drift/drift.dart';

@DataClassName('Receipt')
class ReceiptsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get merchantName => text()();
  RealColumn get totalAmount => real().nullable()();
  DateTimeColumn get scannedAt => dateTime()();
  TextColumn get imagePath => text()();
}
```

2. Đăng ký vào `lib/core/storage/database.dart`:
```dart
@DriftDatabase(tables: [DocumentsTable, PagesTable, ReceiptsTable])
class AppDatabase extends _$AppDatabase {
  @override
  int get schemaVersion => 2;  // tăng version khi thêm bảng

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(receiptsTable);
    },
  );
}
```

3. Chạy code gen:
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Template: Thêm string localization

1. Thêm vào `lib/core/l10n/arb/app_en.arb`:
```json
{
  "galleryImport": "Import from Gallery",
  "galleryImportHint": "Select photos to scan"
}
```

2. Thêm translation vào `app_vi.arb`:
```json
{
  "galleryImport": "Nhập từ thư viện ảnh",
  "galleryImportHint": "Chọn ảnh để quét"
}
```

3. Regenerate:
```bash
flutter gen-l10n
```

4. Dùng trong widget:
```dart
import '../../core/l10n/l10n.dart';

Text(AppLocalizations.of(context)!.galleryImport)
```

---

## Template: Thêm ad placement mới

Chỉ được đặt ad tại những màn hình đã được cho phép (xem CLAUDE.md).

Muốn thêm native ad vào document list:

```dart
// Trong features/documents/documents_screen.dart
// Sau khi load ad trong initState:
final _adManager = AdManager();
NativeAd? _nativeAd;

@override
void initState() {
  super.initState();
  _adManager.loadNativeAd().then((ad) => setState(() => _nativeAd = ad));
}
```

Tham khảo `AdManager` trong `core/ads/ad_manager.dart` để thêm method `loadNativeAd()`.

---

## Quy tắc khi thêm feature

| ✅ Làm | ❌ Không làm |
|--------|-------------|
| Provider per feature | Global state ngoài Riverpod |
| `context.go()` / `context.push()` | Navigator.push trực tiếp |
| `ref.read(repo).method()` | Gọi Drift trực tiếp trong widget |
| `ref.listen()` cho navigation side-effects | setState cho navigation |
| Chạy `flutter analyze` sau mỗi thay đổi | Bỏ qua analyzer warnings |
| Tăng `schemaVersion` khi thay DB schema | Xóa DB cũ thay vì migrate |
| Chạy code gen sau khi sửa `@riverpod` | Commit file `.g.dart` cũ |
