# NOTES — PDF Scan

## Bối cảnh gần nhất (12/12/2026)

Hướng hiện hành (người dùng duyệt [[PA_20261212_1852]]): giai đoạn 1 miễn phí cho mọi người, không quảng cáo, chỉ có thẻ nhà tài trợ tĩnh; giai đoạn 2 thêm AI nâng cao chạy trên máy và thu phí thuê bao (khoảng 29,99 USD/năm, giả định). Trước đó đã làm phương án thuê bao 50 trang ([[PA_20261212_1837]]), mã còn nguyên nhưng tắt bằng cờ `paywallEnabled = false` (lib/core/config/app_flags.dart). Chi tiết bước: [[TASKS]]; chiến lược: [[Chien_luoc_mien_phi_tai_tro_20261212]]; giá đối thủ: [[Gia_thue_bao_20261212]].

Đã xong trên nhánh feat/ios-subscription (commit local, chưa push, chưa merge main):
- Gỡ AdMob/UMP; PurchaseService sang thuê bao `pro_yearly` (RevenueCat, khóa còn giữ chỗ); TrialQuota 50 trang; PaywallScreen en+vi.
- Kênh iOS VisionKit (ios/Runner/ScannerChannel.swift + ios_scanner_channel.dart): chỉ viết, chưa build vì máy Windows.
- (12/12/2026, PA_20261212_1931) Bỏ thẻ nhà tài trợ; có ủng hộ tác giả 2/5/10/20 USD (lib/features/support, lib/core/support), 5 sao ở lần xuất đầu, mời ủng hộ từ lần 2 (PromptPolicy); gói nâng cao 20 USD/năm, thử 7 ngày, tắt bằng paywallEnabled. Điều khoản đã nối vào Cài đặt.
- Sửa theo pháp lý ([[PHAP_LY_20261212]]): chính sách bảo mật gộp 1 màn vi+en, bỏ quyền ảnh, thêm PrivacyInfo.xcprivacy.
- QA Round 23 ([[BUG_LOG]]): P1=0, P2=0, 4 P3; analyze sạch, 53/53 test; máy ảo Pixel_7 quét 2 trang -> xuất PDF đạt.
- Plugin google_mlkit_document_scanner chỉ là stub iOS, không làm hỏng build iOS.
- Dự thảo Điều khoản sử dụng: docs/legal/Dieu_khoan_su_dung_DU_THAO_20261212.md (chưa qua luật sư).

Bản hiện hành: mã ở nhánh feat/ios-subscription; APK thử cũ (chưa gỡ quảng cáo) ở output/2026-12/FreePDFScanner_thu_5890d4c_20261212.apk, chưa có APK mới sau khi gỡ quảng cáo; ảnh QA docs/qa/shots/qa_23_*.png.

Chờ người dùng (đều ghi ở TASKS.md):
1. Crashlytics tắt mặc định và hỏi đồng ý? (gợi ý: có).
2. Đổi "No watermark, ever" thành "Không watermark"? (gợi ý: có).
3. Tạo 4 sản phẩm tiêu thụ tip_2/5/10/20 và pro_yearly (giá 20 USD, thử 7 ngày) trên App Store Connect/Play Console + RevenueCat.
4. Tên pháp nhân, email nhận yêu cầu dữ liệu (hiện dùng lại email ở Cài đặt), URL công khai chính sách bảo mật.
5. Tài khoản Apple Developer (99 USD/năm), App Store Connect, môi trường build Mac hoặc Codemagic, khóa RevenueCat và mã sản phẩm thật -> mới làm được TestFlight.
6. Điện thoại Android thật để kiểm quét 10 trang (M1 cũ).
7. Giá giai đoạn 2: chốt sau khi kiểm giá Scanner Pro, Tiny Scan, Genius Scan trên App Store VN/US.

Còn mở, không chặn: P3 (chữ viết cứng ngoài privacy, 15 ngôn ngữ phụ rơi về en, ngày kiểu Anh trong bản vi), READ_EXTERNAL_STORAGE và NSPhotoLibraryAddUsageDescription có thể thừa, chưa kiểm dữ liệu ML Kit gửi Google để khai nhãn App Privacy.

Quy ước: không push/merge/phát hành khi chưa duyệt; Codex (nv:nghien-cuu-gpt) lỗi model mặc định nên tra giá bằng tìm kiếm web; giá đối thủ chỉ là dự thảo; quét lô Android dùng ML Kit tối đa 50 trang mỗi lần.
