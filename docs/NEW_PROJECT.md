# Tạo project mới từ base này

Hướng dẫn tái sử dụng codebase Free PDF Scanner làm base cho app Flutter mới (scanner, document tools, hoặc bất kỳ app nào dùng Clean Architecture + Riverpod + Drift + go_router).

---

## Cái gì đã có sẵn trong base

| Thành phần | Chi tiết |
|------------|---------|
| Architecture | Clean Architecture, feature-sliced folders |
| State management | Riverpod v2 (code-gen, `@riverpod`) — boilerplate đã setup |
| Navigation | go_router với named routes — router file đã có |
| Local DB | Drift (SQLite) — schema, migration, generated code đã có |
| Theme | AppColors, AppTextStyles đã định nghĩa |
| Localization | en + vi ARB files + generated classes |
| Ads | AdManager với frequency control, GDPR consent flow |
| IAP | PurchaseService wrap RevenueCat v10 |
| Crash reporting | Firebase Crashlytics đã wired vào app_startup |
| Permissions | PermissionService wrapper |
| PDF generation | PdfBuilder với 4 compression preset |
| Image filters | Original / Clean / B&W / Grayscale |
| Platform channels | Stub scanner channel (Android + iOS) |
| CI-ready | `flutter analyze` clean, tất cả `.g.dart` đã generate |

---

## Bước 1 — Copy repository

```bash
# Option A: clone rồi tách git history
git clone <repo-url> my-new-app
cd my-new-app
rm -rf .git
git init && git add -A && git commit -m "init: base from free-pdf-scanner"

# Option B: dùng template (nếu đã push lên GitHub)
gh repo create my-new-app --template <org/free-pdf-scanner>
```

---

## Bước 2 — Đổi package name / bundle ID

### 2.1 Xác định package name mới
Format: `com.<company>.<appname>` — toàn chữ thường, không dấu gạch dưới.

Ví dụ: `com.mycompany.invoicescanner`

### 2.2 Android

**`android/app/build.gradle.kts`:**
```kotlin
namespace = "com.mycompany.invoicescanner"
applicationId = "com.mycompany.invoicescanner"
```

**Di chuyển MainActivity.kt:**
```bash
# Tạo thư mục mới
mkdir -p android/app/src/main/kotlin/com/mycompany/invoicescanner

# Copy và xóa cũ
cp android/app/src/main/kotlin/com/vhs/freepdfscanner/MainActivity.kt \
   android/app/src/main/kotlin/com/mycompany/invoicescanner/MainActivity.kt

rm -rf android/app/src/main/kotlin/com/vhs
```

**Sửa package declaration trong MainActivity.kt:**
```kotlin
package com.mycompany.invoicescanner
```

### 2.3 iOS

```bash
# Thay tất cả trong project.pbxproj
sed -i 's/com\.vhs\.freepdfscanner/com.mycompany.invoicescanner/g' \
    ios/Runner.xcodeproj/project.pbxproj
```

### 2.4 Dart code

```bash
# Tìm tất cả chỗ còn tham chiếu package cũ
grep -r "com.vhs.freepdfscanner" lib/ --include="*.dart"
```

Thường chỉ có ở `android_scanner_channel.dart`, `ios_scanner_channel.dart`, và `firebase_options.dart`.

### 2.5 Kiểm tra

```bash
grep -r "com\.vhs" android/ ios/ lib/ --include="*.kt" \
  --include="*.kts" --include="*.xml" --include="*.plist" \
  --include="*.pbxproj" --include="*.dart"
# Kết quả phải trống
```

---

## Bước 3 — Đổi tên app

**`android/app/src/main/AndroidManifest.xml`:**
```xml
android:label="Invoice Scanner"
```

**`ios/Runner/Info.plist`:**
```xml
<key>CFBundleName</key>
<string>Invoice Scanner</string>
<key>CFBundleDisplayName</key>
<string>Invoice Scanner</string>
```

**`pubspec.yaml`:**
```yaml
name: invoice_scanner
description: Your app description
```

---

## Bước 4 — Cập nhật pubspec.yaml

```yaml
name: invoice_scanner        # snake_case
description: "..."
version: 1.0.0+1

environment:
  sdk: '>=3.4.0 <4.0.0'
```

Giữ nguyên tất cả dependencies — chỉ thêm/bớt nếu app mới không dùng một feature nào đó.

---

## Bước 5 — Xóa feature không dùng (tùy chọn)

Nếu app mới không cần một feature, xóa folder trong `lib/features/` và bỏ route tương ứng trong `core/router/app_router.dart`.

Ví dụ không dùng onboarding:
```bash
rm -rf lib/features/onboarding/
# Bỏ Routes.onboarding và OnboardingScreen khỏi app_router.dart
```

---

## Bước 6 — Chạy code generation

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
flutter analyze
```

Kết quả phải là `No issues found!`

---

## Bước 7 — Cấu hình services

Làm theo `docs/SETUP.md` phần 5:

| Service | File cần sửa | Ưu tiên |
|---------|-------------|---------|
| Firebase | `lib/firebase_options.dart` | Cần trước release |
| RevenueCat | `lib/core/iap/purchase_service.dart` | Cần nếu có IAP |
| AdMob | `lib/core/ads/ad_manager.dart` | Cần nếu có ads |
| Android signing | `android/key.properties` | Cần khi build release |

---

## Bước 8 — Cập nhật ARB localization

**`lib/core/l10n/arb/app_en.arb`** và **`app_vi.arb`** — thay tất cả copy liên quan đến "PDF Scanner" thành tên app mới.

Sau đó:
```bash
flutter gen-l10n
```

---

## Bước 9 — Implement native scanner (nếu app cần scan)

Xem hướng dẫn tích hợp trong `docs/SETUP.md` phần 6.

Nếu app mới không cần camera scan, xóa:
- `lib/features/scan/`
- `lib/features/scan/platform/` và 2 channel files

---

## Cấu trúc thư mục cần chú ý khi thêm feature mới

```
lib/features/<tên_feature>/
  <feature>_screen.dart      # UI
  <feature>_provider.dart    # Riverpod provider (@riverpod)
  <feature>_provider.g.dart  # Generated (không sửa tay)
  widgets/                   # Các widget con
  models/                    # Data models nếu cần
```

Sau khi thêm provider mới:
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Thêm route mới

1. Thêm constant vào `Routes` class trong `core/router/app_router.dart`
2. Thêm `GoRoute` vào `_routes` list
3. Dùng `context.go(Routes.newRoute)` hoặc `context.push(Routes.newRoute)`

---

## Thêm ngôn ngữ mới

1. Copy `lib/core/l10n/arb/app_en.arb` → `app_<locale>.arb`
2. Dịch tất cả string values
3. Thêm locale vào `app.dart`:
```dart
supportedLocales: const [
  Locale('en'),
  Locale('vi'),
  Locale('ja'),  // thêm mới
],
```
4. Chạy `flutter gen-l10n`

---

## Thêm bảng DB mới (Drift)

1. Tạo file table trong `lib/core/storage/tables/`:
```dart
@DataClassName('Invoice')
class InvoicesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  DateTimeColumn get createdAt => dateTime()();
}
```

2. Đăng ký trong `AppDatabase` ở `lib/core/storage/database.dart`:
```dart
@DriftDatabase(tables: [DocumentsTable, PagesTable, InvoicesTable])
class AppDatabase extends _$AppDatabase { ... }
```

3. Chạy code gen:
```bash
dart run build_runner build --delete-conflicting-outputs
```

---

## Checklist tạo project mới

- [ ] Package name đã đổi (Android + iOS + Dart files)
- [ ] Tên app đã đổi (AndroidManifest + Info.plist + pubspec)
- [ ] `flutter analyze` cho kết quả `No issues found!`
- [ ] Firebase đã configure
- [ ] RevenueCat keys đã thay (nếu dùng IAP)
- [ ] AdMob IDs đã thay (nếu dùng ads)
- [ ] ARB strings đã cập nhật theo app mới
- [ ] Android signing đã cấu hình
- [ ] iOS team đã chọn trong Xcode
- [ ] Chạy thật trên device ít nhất 1 lần trước khi submit
