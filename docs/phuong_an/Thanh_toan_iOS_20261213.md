# Thanh toán iOS: ủng hộ tác giả và gói Pro (13/12/2026)

Trạng thái: dự thảo, chưa thử trên máy thật (không có Mac). Bundle ID: `com.vhs.freepdfscanner` [đã kiểm: ios/Runner.xcodeproj/project.pbxproj:393]. Mã sản phẩm trong code: `tip_2/5/10/20` [đã kiểm: lib/core/support/donate_service.dart:9-12], `pro_yearly`, entitlement `pro` [đã kiểm: lib/core/iap/purchase_service.dart:8,11].

## 1. App Store Connect

Cần Apple Developer Program, đã ký Paid Applications Agreement, khai ngân hàng và thuế (Agreements, Tax, and Banking) [suy luận: yêu cầu chung của Apple, kiểm lại trên giao diện].

Ủng hộ (consumable), mục Monetization > In-App Purchases > "+":
| Product ID | Loại | Giá (bậc giá USD) |
|---|---|---|
| tip_2 | Consumable | 2.00 |
| tip_5 | Consumable | 5.00 |
| tip_10 | Consumable | 10.00 |
| tip_20 | Consumable | 20.00 |

Mỗi sản phẩm: Reference Name (vd "Tip 2 USD"), Display Name + Description (en, vi) nói rõ "ủng hộ tác giả, không mở khóa tính năng", Availability, ảnh chụp màn hình review (màn hình hộp ủng hộ `donate_sheet`), ghi chú review. Product ID không đổi được sau khi tạo.

Gói Pro, mục Subscriptions > tạo Subscription Group "TrayScan Pro" > thêm:
- Product ID `pro_yearly`, Duration 1 Year, giá 20.00 USD.
- Introductory Offer: loại Free, 7 days, mọi quốc gia, khách mới.
- Localization (tên, mô tả) en + vi; ảnh chụp màn hình review là màn thuê bao (paywall).
- Mục Subscription Group Localization (tên nhóm hiển thị cho khách).

Lần đầu gửi: sản phẩm phải ở trạng thái "Ready to Submit" và được chọn vào mục "In-App Purchases and Subscriptions" của phiên bản app khi nộp [suy luận: theo quy trình Apple, kiểm lại trên giao diện].

## 2. RevenueCat

1. Project > Apps > thêm app Apple App Store, nhập bundle ID.
2. Dán App-Specific Shared Secret (App Store Connect > App > General > App Information) hoặc, nếu RevenueCat đòi, khóa In-App Purchase (.p8, Issuer ID) tạo ở Users and Access > Integrations [suy luận: RevenueCat hiện hướng dẫn khóa In-App Purchase cho StoreKit 2; làm theo màn hình hướng dẫn của họ].
3. Product catalog > Products: thêm `pro_yearly`, `tip_2`, `tip_5`, `tip_10`, `tip_20`.
4. Entitlements: tạo `pro`, gắn `pro_yearly` (không gắn tip nào: tip không mở khóa gì).
5. Offerings: offering `default` là "current", thêm package Annual (`$rc_annual`) trỏ `pro_yearly`. Code lấy `offerings.current.annual` [đã kiểm: lib/core/iap/purchase_service.dart:51-56]. Tip mua trực tiếp theo product ID, không cần offering [đã kiểm: lib/core/support/donate_service.dart:22].
6. Lấy Public SDK key iOS (dạng `appl_...`) ở API keys. Dán vào hằng `_iosKey` tại lib/core/iap/purchase_service.dart:17 (đang là `REPLACE_REVENUECAT_IOS_KEY`; khi còn tiền tố `REPLACE_` thì không khởi tạo, dòng 32). Không ghi khóa vào tài liệu hay log.

## 3. Thử trong Xcode (không cần tài khoản)

Cần Mac. Mở `ios/Runner.xcworkspace`, kéo `ios/Configuration.storekit` vào dự án (không thêm vào target), Product > Scheme > Edit Scheme > Run > Options > StoreKit Configuration = Configuration.storekit. File gồm 4 tip và `pro_yearly` 20.00 USD/năm, thử miễn phí 7 ngày (P1W), nhóm "TrayScan Pro". Dùng Debug > StoreKit > Manage Transactions để hủy, hoàn tiền, tua thời gian. Các trường `internalID`, `_applicationInternalID`, `_developerTeamID` là giá trị tạm; Xcode tự sửa khi mở [suy luận: schema theo mẫu StoreKit 3.0 đã biết, chưa mở bằng Xcode].
Lưu ý: khi dùng file này, RevenueCat vẫn cần khóa API thật để khởi tạo; sao đổi sang sandbox thật sau khi tạo xong sản phẩm [suy luận].

## 4. Sandbox thật

App Store Connect > Users and Access > Sandbox > Testers: tạo email chưa dùng làm Apple ID. Trên iPhone: Settings > Developer > Sandbox Apple Account, đăng nhập tester. Cài bản TestFlight hoặc bản chạy Xcode. Trong sandbox, 1 năm quy đổi khoảng vài giờ và tự gia hạn tối đa vài lần [suy luận: theo tài liệu Apple, kiểm lại].

## 5. Danh sách kiểm trước khi nộp

- [ ] Mua từng tip 2/5/10/20: thanh toán xong hiện cảm ơn, không mở khóa gì, mua lại được nhiều lần.
- [ ] Hủy ở hộp thanh toán: không báo lỗi (code xử lý `purchaseCancelledError` [đã kiểm: donate_service.dart:28]).
- [ ] Mua pro_yearly: màn thuê bao hiện giá lấy từ store, dùng thử 7 ngày, tính năng Pro mở ngay.
- [ ] Nút Khôi phục trên màn thuê bao hoạt động [đã kiểm: lib/features/premium/paywall_screen.dart:88]. Bắt buộc với app có thuê bao (guideline 3.1.1) [suy luận].
- [ ] Hủy thuê bao trong Settings > Apple ID > Subscriptions: hết hạn thì tính năng Pro khóa, tính năng cơ bản vẫn dùng.
- [ ] Màn thuê bao ghi rõ: tên gói, thời hạn, giá, 7 ngày dùng thử rồi tự gia hạn 20 USD/năm, cách hủy; có link Điều khoản và Chính sách riêng tư [đã kiểm: paywall_screen.dart:94,100] (guideline 3.1.2) [suy luận].
- [ ] Điền Privacy Policy URL và Terms (EULA) ở App Store Connect.
- [ ] Mở `paywallEnabled` (lib/core/config/app_flags.dart) chỉ khi bản nộp đã có sản phẩm.

## 6. Điểm Apple hay từ chối (đối chiếu guideline, [suy luận] chưa kiểm bản mới nhất)

- 3.1.1: mọi thứ mở khóa tính năng phải qua IAP; tip phải ghi rõ không mở khóa gì, không dẫn ra trang thanh toán ngoài.
- 3.1.2: thuê bao phải nói rõ giá, kỳ hạn, tự gia hạn, cách hủy ngay trên màn mua; không giấu hay làm mờ điều khoản; không đếm ngược giả.
- 5.1.1: chính sách riêng tư đúng thực tế (Crashlytics, Remote Config, RevenueCat); mô tả quyền camera chỉ nêu đúng mục đích.
- Tính năng cơ bản vẫn dùng được không cần mua; không khóa app sau dùng thử.
- Nhập tài khoản review demo không cần thiết (app không đăng nhập). Ghi rõ trong Review Notes cách vào màn thuê bao và hộp ủng hộ.
- App Privacy trên App Store Connect phải khớp PrivacyInfo.xcprivacy: Crash Data, Other Diagnostic Data, Device ID, Purchase History, không liên kết danh tính, không theo dõi [đã kiểm: ios/Runner/PrivacyInfo.xcprivacy].

## 7. Kiểm tra cấu hình iOS đã làm

- In-App Purchase không cần entitlement hay Capability trong file `.entitlements`; hiện không có file này và không cần [suy luận: theo Apple, IAP chỉ cần bật trong App ID, mặc định đã bật]. Nếu Xcode đòi, thêm Capability "In-App Purchase" trong Signing & Capabilities.
- Info.plist chỉ có `NSCameraUsageDescription` và `NSPhotoLibraryAddUsageDescription` [đã kiểm: ios/Runner/Info.plist]; OCR ML Kit chạy trên máy, không cần thêm mô tả quyền.
- PrivacyInfo.xcprivacy: thêm Purchase History (RevenueCat), Device ID đã có, `NSPrivacyTracking=false`. Còn việc chờ: xác nhận Remote Config có tính là vị trí gần đúng không (TODO sẵn trong file).
- Mức iOS tối thiểu nâng lên 15.5 ở ios/Podfile (platform và post_install) và 3 chỗ trong project.pbxproj (trước đó pbxproj là 13.0, Podfile 15.0, lệch nhau). Lý do: ML Kit text recognition bản hiện tại đòi iOS 15.5 [suy luận: theo ghi chú phát hành ML Kit, chưa kiểm được vì không có Podfile.lock; sẽ biết chắc khi `pod install` chạy ở GitHub Actions]. purchases_flutter 8.11.0 cần thấp hơn mức này [suy luận].
- Workflow ios-build.yml không cần sửa.

## Việc người dùng phải làm

1. Đăng ký/duyệt Apple Developer Program, ký Paid Applications, khai thuế và ngân hàng.
2. Tạo app trên App Store Connect (bundle ID trên), 4 tip và pro_yearly như mục 1.
3. Tạo project RevenueCat và dán khóa iOS (mục 2); tôi/ người điều hành sửa `_iosKey`, không để khóa vào tài liệu.
4. Cung cấp URL chính sách riêng tư và điều khoản công khai.
