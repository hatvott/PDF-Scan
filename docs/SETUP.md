# Setup Guide — Free PDF Scanner

Hướng dẫn từng bước để chạy được project và chuẩn bị release.

---

## 1. Yêu cầu môi trường

| Tool | Version tối thiểu | Kiểm tra |
|------|--------------------|----------|
| Flutter | 3.44.x | `flutter --version` |
| Dart | 3.12.x | `dart --version` |
| Android Studio | Ladybug+ | Build Android |
| Xcode | 15+ | Build iOS (Mac only) |
| CocoaPods | 1.15+ | `pod --version` |
| Node.js | 18+ | Cần cho FlutterFire CLI |
| Firebase CLI | latest | `npm install -g firebase-tools` |
| FlutterFire CLI | latest | `dart pub global activate flutterfire_cli` |

---

## 2. Cài dependencies

```bash
flutter pub get
```

Nếu lần đầu trên Mac/iOS:

```bash
cd ios && pod install && cd ..
```

---

## 3. Chạy code generation

Phải chạy sau mỗi lần thay đổi Riverpod provider, Drift schema, hoặc routes:

```bash
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

---

## 4. Chạy thử (Development)

```bash
# Android hoặc iOS emulator/device
flutter run

# Chỉ kiểm tra UI không cần native scanner
flutter run -d chrome
```

Ở chế độ dev, ads dùng test ID (không cần AdMob account), Firebase crashlytics tắt tự động.

---

## 5. Cấu hình bắt buộc trước khi release

### 5.1 Firebase

**Tại sao cần:** Crashlytics crash reporting. Nếu chưa configure, app vẫn chạy được nhưng crash log không gửi về.

**Bước làm:**

1. Tạo project tại [console.firebase.google.com](https://console.firebase.google.com)
2. Thêm Android app với package name: `com.vhs.freepdfscanner`
3. Thêm iOS app với bundle ID: `com.vhs.freepdfscanner`
4. Chạy lệnh configure:

```bash
firebase login
flutterfire configure --project=<your-firebase-project-id>
```

Lệnh này tự động sinh và ghi đè `lib/firebase_options.dart`, đặt `google-services.json` vào `android/app/`, và `GoogleService-Info.plist` vào `ios/Runner/`.

**Sau khi xong, kiểm tra:**
- `android/app/google-services.json` tồn tại
- `ios/Runner/GoogleService-Info.plist` tồn tại
- `lib/firebase_options.dart` không còn giá trị `REPLACE_*`

---

### 5.2 RevenueCat (In-App Purchase)

**File:** `lib/core/iap/purchase_service.dart`

1. Tạo account tại [app.revenuecat.com](https://app.revenuecat.com)
2. Tạo project → lấy API key (Public SDK key, không phải Secret key)
3. Tạo product `remove_ads_lifetime` trên Google Play Console và App Store Connect
4. Tạo Entitlement ID `remove_ads` trong RevenueCat dashboard
5. Thay 2 dòng trong `purchase_service.dart`:

```dart
static const _androidKey = 'appl_xxxxxxxxxxxxxxx';  // thay REPLACE_REVENUECAT_ANDROID_KEY
static const _iosKey    = 'appl_xxxxxxxxxxxxxxx';    // thay REPLACE_REVENUECAT_IOS_KEY
```

---

### 5.3 AdMob

**File:** `lib/core/ads/ad_manager.dart`

1. Tạo AdMob account tại [admob.google.com](https://admob.google.com)
2. Tạo App (Android + iOS riêng)
3. Tạo 2 Ad Unit cho mỗi platform: Banner + Interstitial
4. Lấy App ID và thêm vào manifest:

**Android** — `android/app/src/main/AndroidManifest.xml`:
```xml
<application ...>
  <meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-xxxxxxxxxxxxxxxx~xxxxxxxxxx"/>
```

**iOS** — `ios/Runner/Info.plist`:
```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-xxxxxxxxxxxxxxxx~xxxxxxxxxx</string>
```

5. Thay 4 hằng số trong `ad_manager.dart`:

```dart
static const _bannerUnitAndroid      = 'ca-app-pub-xxx/xxxxxxxxxx';
static const _bannerUnitIos          = 'ca-app-pub-xxx/xxxxxxxxxx';
static const _interstitialUnitAndroid = 'ca-app-pub-xxx/xxxxxxxxxx';
static const _interstitialUnitIos     = 'ca-app-pub-xxx/xxxxxxxxxx';
```

---

### 5.4 Android Release Signing

1. Tạo keystore (chỉ làm 1 lần, lưu ở nơi an toàn — KHÔNG commit vào git):

```bash
keytool -genkey -v -keystore ~/keystores/vhs-release.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias vhs-release
```

2. Tạo file `android/key.properties` (đã có trong `.gitignore`):

```properties
storePassword=<password của keystore>
keyPassword=<password của key alias>
keyAlias=vhs-release
storeFile=<đường dẫn tuyệt đối tới file .jks>
```

3. Cập nhật `android/app/build.gradle.kts` — thay block `release`:

```kotlin
val keyProps = Properties().apply {
    file(rootProject.file("key.properties")).inputStream().use { load(it) }
}

android {
    signingConfigs {
        create("release") {
            keyAlias = keyProps["keyAlias"] as String
            keyPassword = keyProps["keyPassword"] as String
            storeFile = file(keyProps["storeFile"] as String)
            storePassword = keyProps["storePassword"] as String
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}
```

---

### 5.5 iOS Signing

Trong Xcode:
1. Mở `ios/Runner.xcworkspace`
2. Chọn Runner target → Signing & Capabilities
3. Chọn Team (Apple Developer account)
4. Bundle Identifier: `com.vhs.freepdfscanner`
5. Bật **Automatically manage signing**

---

## 6. Native Scanner — Cần implement thêm

Đây là phần **chưa có code thật**. Hiện tại platform channel là stub — gọi sẽ không làm gì.

### Android (Kotlin)

File: `android/app/src/main/kotlin/com/vhs/freepdfscanner/MainActivity.kt`

Cần tích hợp Google ML Kit Document Scanner API:

```kotlin
// Thêm dependency vào android/app/build.gradle.kts
implementation("com.google.android.gms:play-services-mlkit-document-scanner:16.0.0-beta1")
```

Rồi implement MethodChannel `com.vhs.freepdfscanner/scanner` → `startScan`.

### iOS (Swift)

File: `ios/Runner/AppDelegate.swift`

Cần implement VNDocumentCameraViewController (VisionKit, iOS 13+) qua MethodChannel `com.vhs.freepdfscanner/scanner` → `startScan`.

Cả hai channel trả về `List<String>` là đường dẫn các file ảnh đã scan.

---

## 7. Build release

```bash
# Android APK
flutter build apk --release

# Android AAB (upload Play Store)
flutter build appbundle --release

# iOS (cần Mac + Xcode)
flutter build ipa --release
```

---

## 8. Checklist trước khi submit store

- [ ] `firebase_options.dart` không còn giá trị `REPLACE_*`
- [ ] `google-services.json` và `GoogleService-Info.plist` đã có
- [ ] RevenueCat API keys đã thay
- [ ] AdMob App ID và Ad Unit IDs production đã thay
- [ ] Android keystore đã tạo và `key.properties` đã cấu hình
- [ ] iOS signing đã chọn team trong Xcode
- [ ] `flutter analyze` cho kết quả `No issues found!`
- [ ] App chạy được trên real device (không chỉ emulator)
- [ ] Scan → export → share hoạt động end-to-end
- [ ] Interstitial ad hiện sau export thứ 2 (không hiện ở export đầu tiên)
- [ ] Remove Ads IAP hoạt động (dùng sandbox account)
- [ ] Privacy Policy URL hoạt động
