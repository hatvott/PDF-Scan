# Thanh toán Android: thiết lập Play Console và RevenueCat (13/12/2026)

Trạng thái: dự thảo hướng dẫn. Phần cấu hình trên Play Console/RevenueCat chưa kiểm được trên giao diện thật (cần tài khoản); tên menu có thể đổi theo bản Console. Mã nguồn đã kiểm.

## 1. Hiện trạng mã nguồn

- Application ID `com.vhs.freepdfscanner`; dùng đúng ID này khi tạo app trên Play Console và RevenueCat [đã kiểm: android/app/build.gradle.kts:28].
- Id sản phẩm trong code: tip_2, tip_5, tip_10, tip_20 (mua một lần, không mở khóa gì) [đã kiểm: lib/core/support/donate_service.dart:9-12]; thuê bao `pro_yearly` [đã kiểm: lib/core/iap/purchase_service.dart:8]; entitlement `pro` [đã kiểm: lib/core/iap/purchase_service.dart:11]; gói lấy từ `offerings.current?.annual` [đã kiểm: lib/core/iap/purchase_service.dart:56].
- Khóa Android đang là chuỗi giữ chỗ `REPLACE_REVENUECAT_ANDROID_KEY`; khi còn giữ chỗ, RevenueCat không được cấu hình và tính năng mua tự tắt [đã kiểm: lib/core/iap/purchase_service.dart:16,32].
- Quyền `com.android.vending.BILLING` do thư viện RevenueCat tự thêm khi gộp manifest, không cần khai tay [đã kiểm: build/app/intermediates/merged_manifest/release/processReleaseMainManifest/AndroidManifest.xml:53, bản build trước]. Cần đối chiếu lại manifest gộp sau lần build kế tiếp.
- minSdk lấy từ Flutter, mặc định 24 [đã kiểm: android/app/build.gradle.kts:`minSdk = flutter.minSdkVersion`; C:/flutter/.../FlutterExtension.kt:26]. purchases_flutter 8.11.0 cần tối thiểu 21 [đã kiểm: purchases_flutter-8.11.0/android/build.gradle:46]; ML Kit text-recognition 1.0.3 cần 21 [đã kiểm: google_mlkit_text_recognition-1.0.3/android/build.gradle:45]. Đủ.
- Đã gỡ quyền RECORD_AUDIO do plugin camera tự thêm, vì app dùng `enableAudio: false` [đã kiểm: lib/features/scan/camera_provider.dart:48,58; android/app/src/main/AndroidManifest.xml].
- Quy tắc R8: proguard-rules.pro đã có `-dontwarn` cho các biến thể ML Kit text (Trung, Devanagari, Nhật, Hàn). RevenueCat và Play Billing mang quy tắc consumer đi kèm thư viện nên chưa thêm quy tắc riêng [suy luận]. Cần chạy thử bản release có bật thu nhỏ mã, mua thử trên thiết bị, để chắc chắn không bị R8 cắt.

## 2. Ký bản release

1. Tạo khóa upload một lần (giữ file .jks ngoài git, sao lưu 2 nơi): `keytool -genkey -v -keystore upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`.
2. Tạo `android/key.properties` (đã nằm trong .gitignore) với 4 dòng: `storeFile` (đường dẫn tới .jks, tính từ thư mục android/), `storePassword`, `keyAlias`, `keyPassword`.
3. build.gradle.kts đọc key.properties khi file tồn tại; thiếu file thì rơi về khóa debug để vẫn build được. Bản ký debug không đưa lên Play được [đã kiểm: android/app/build.gradle.kts, khối signingConfigs].
4. Nên bật Play App Signing khi tạo app; khóa trên là khóa upload [suy luận, theo hướng dẫn chuẩn của Google Play].
5. Build bản đưa lên Play: `flutter build appbundle --release` (người điều hành chạy).

## 3. Tạo sản phẩm trên Google Play Console

Điều kiện: app đã tạo, hồ sơ thanh toán (payments profile) đã có, và đã tải lên ít nhất 1 bản AAB (kênh Internal testing) có quyền BILLING thì mới tạo được sản phẩm [suy luận, theo hành vi Console].

Sản phẩm mua một lần (Monetize with Play, mục Products, In-app products):
1. Tạo 4 sản phẩm, Product ID lần lượt `tip_2`, `tip_5`, `tip_10`, `tip_20`. ID không sửa được sau khi tạo.
2. Tên: "Ủng hộ tác giả 2 USD" (tương tự 5, 10, 20); mô tả: "Ủng hộ tác giả, không mở khóa tính năng".
3. Giá: đặt 2,00 / 5,00 / 10,00 USD làm giá mặc định, để Console tự quy đổi các nước khác.
4. Kích hoạt (Activate). Loại "consumable" nằm ở cách app xử lý: RevenueCat tiêu thụ giao dịch sau khi ghi nhận khi sản phẩm là consumable trong cấu hình RevenueCat; để mua lại được tip nhiều lần cần kiểm trên thiết bị thật (xem mục 6) [suy luận].

Thuê bao pro_yearly (Subscriptions):
1. Tạo thuê bao, Product ID `pro_yearly`, tên "TrayScan Pro".
2. Thêm base plan: ID `yearly` (hoặc `annual`), thanh toán định kỳ, chu kỳ 1 năm (P1Y), tự gia hạn, giá 20 USD. Kích hoạt.
3. Thêm offer cho base plan: loại "Free trial", thời gian 7 ngày (P7D), đối tượng "New customer acquisition" (chỉ người chưa từng đăng ký). Kích hoạt.
4. Kiểm giá và chính sách hoàn/hủy hiển thị đúng trong màn paywall trước khi bật cờ `paywallEnabled` [đã kiểm: cờ ở lib/core/config/app_flags.dart, hiện false].

## 4. Gắn vào RevenueCat

1. Dashboard RevenueCat, project hiện có (đã dùng cho iOS), thêm app: Play Store, Package name `com.vhs.freepdfscanner`.
2. Tạo Service account credentials: trong Google Cloud tạo service account, bật Google Play Android Developer API, cấp quyền trong Play Console (Users and permissions) gồm xem dữ liệu tài chính và quản lý đơn hàng, đăng ký; tải khóa JSON lên RevenueCat. Quyền có thể mất tới vài chục phút để có hiệu lực [suy luận].
3. Mục Products: thêm `pro_yearly` (thuê bao; RevenueCat Android có dạng `pro_yearly:yearly`, chọn đúng base plan) và `tip_2`, `tip_5`, `tip_10`, `tip_20` (loại consumable / non-subscription).
4. Entitlements: dùng entitlement `pro` đã có, gắn sản phẩm `pro_yearly` Android vào.
5. Offerings: offering `default` đặt là Current; thêm package `annual` ($rc_annual) trỏ tới `pro_yearly`. App đọc `offerings.current?.annual` nên đặt tên gói đúng loại Annual [đã kiểm: lib/core/iap/purchase_service.dart:56].
6. Tip không cần nằm trong offering: app gọi trực tiếp `getProducts` theo Id [đã kiểm: lib/core/support/donate_service.dart:22-25]; chỉ cần sản phẩm đã khai trên RevenueCat và đang hoạt động trên Play.
7. Lấy khóa API công khai của app Android (dạng `goog_...`, mục API keys) và dán vào `_androidKey` trong lib/core/iap/purchase_service.dart, dòng 16, thay chuỗi `REPLACE_REVENUECAT_ANDROID_KEY` [đã kiểm: dòng 16]. Không ghi khóa vào tài liệu hay log. Khóa này là khóa công khai của SDK, cho phép nằm trong app; không dùng khóa bí mật (secret key) trong app.

## 5. Tài khoản thử

1. Play Console, Settings, License testing: thêm Gmail của người thử vào danh sách license tester; đặt phản hồi giấy phép "RESPOND_NORMALLY".
2. Thêm cùng Gmail vào danh sách tester của kênh Internal testing, mở link tham gia bằng đúng tài khoản đó, cài app từ link Play (không cài APK sideload) [suy luận: cần cài từ Play để Billing nhận đúng người thử].
3. Thiết bị đăng nhập Gmail đó làm tài khoản Play chính. Giao dịch của license tester không trừ tiền. Thuê bao thử gia hạn rất nhanh (năm gia hạn trong khoảng vài chục phút, tối đa vài lần) [suy luận, theo tài liệu Google về thuê bao thử nghiệm].

## 6. Danh sách kiểm thử hộp cát

Điều kiện: khóa Android đã dán, bản AAB đã lên Internal testing, tạm bật `paywallEnabled` cho bản thử.

1. Mua tip_2: hiện bảng thanh toán Play, hoàn tất, app báo cảm ơn, không có tính năng nào mở thêm.
2. Mua lại tip_2 ngay sau đó: phải mua được lần nữa (xác nhận sản phẩm đã tiêu thụ đúng, consumable).
3. Mua rồi hủy giữa chừng (tip và pro): app trả `cancelled`, không báo lỗi, không đổi trạng thái [đã kiểm: lib/core/support/donate_service.dart:28-31 xử lý lỗi hủy].
4. Mua tip_5, tip_10, tip_20: giá hiển thị đúng 5/10/20 USD.
5. Mua pro_yearly: thấy ưu đãi "dùng thử 7 ngày", sau khi xác nhận entitlement `pro` bật, các tính năng AI Clean, PDF tìm kiếm được, tự đặt tên, mật khẩu PDF mở.
6. Dùng thử: kiểm trên RevenueCat dashboard giao dịch ở trạng thái trial; xác nhận ngày hết hạn trial 7 ngày (hoặc rút ngắn theo tài khoản thử).
7. Khôi phục: gỡ app, cài lại, đăng nhập cùng Gmail, bấm Khôi phục mua hàng; entitlement `pro` trở lại; tip không được khôi phục (đúng, vì consumable).
8. Hủy thuê bao: Play Store, Payments and subscriptions, Subscriptions, hủy TrayScan Pro; entitlement còn hiệu lực đến hết kỳ, rồi tắt; kiểm app khóa lại tính năng pro mà tài liệu đã tạo vẫn mở được.
9. Mất mạng: mở app đã mua pro khi không có mạng, tính năng pro vẫn dùng được nhờ bộ nhớ đệm của RevenueCat [suy luận; kiểm trên thiết bị].
10. Trước khi phát hành: kiểm manifest gộp bản release không còn quyền thừa, bản ký bằng khóa upload, và R8 không làm hỏng luồng mua (các mục 1, 5, 7).

## 7. Việc người dùng phải làm

- Tạo khóa .jks và `android/key.properties` (mục 2).
- Làm toàn bộ mục 3 và mục 4 trên Play Console và RevenueCat (cần tài khoản và hồ sơ thanh toán).
- Dán khóa API Android vào `_androidKey` (người điều hành sửa lib/, không làm trong phạm vi này).
- Điền Data Safety khớp danh sách SDK (RevenueCat, ML Kit, Firebase) theo bản dự thảo đã có.
