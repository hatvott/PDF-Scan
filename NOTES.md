# NOTES — PDF Scan

## Bối cảnh gần nhất (12/12/2026)

Hướng hiện hành (duyệt [[PA_20261212_1931]], thay [[PA_20261212_1852]]): bản free có tính năng cơ bản (quét lô ML Kit, tách file, nén, không watermark, không quảng cáo); ủng hộ tác giả 2/5/10/20 USD qua giao dịch trong app (tip_2/5/10/20, không mở khóa gì, chữ "Tặng tác giả — không phải quyên góp từ thiện"); xuất lần 1 hỏi đánh giá 5 sao, từ lần 2 mời ủng hộ (cách >= 7 ngày và >= 5 lần xuất, PromptPolicy); gói nâng cao 20 USD/năm, dùng thử 7 ngày, tự gia hạn, tính năng = AI chạy trên máy (chưa có), tắt bằng cờ `paywallEnabled=false` (lib/core/config/app_flags.dart). Chi tiết bước: [[TASKS]]; quyết định: [[QUYET_DINH]]; chiến lược cũ: [[Chien_luoc_mien_phi_tai_tro_20261212]].

Đã xong (nhánh feat/ios-subscription, commit local, chưa push/merge):
- Bỏ thẻ tài trợ và quảng cáo; mã ủng hộ ở lib/features/support (DonateCard, DonateSheet), lib/core/support (donate_service, prompt_policy); nút "Tặng tác giả" trong Cài đặt; in_app_review ở màn xuất.
- RevenueCat khởi tạo luôn ở app_startup (cần cho tip), khóa vẫn là giữ chỗ trong lib/core/iap/purchase_service.dart.
- Màn Điều khoản (Cài đặt > Pháp lý) en+vi, bản nháp; chính sách bảo mật 1 màn en+vi; PrivacyInfo.xcprivacy.
- Kênh iOS VisionKit (ios/Runner/ScannerChannel.swift) chỉ viết, chưa build (cần Mac).
- QA: Round 24 ([[BUG_LOG]]) P1=0, P2=0, chỉ kiểm tĩnh; analyze sạch, 52/52 test. Rà pháp lý: [[PHAP_LY_20261212]] và [[PHAP_LY_UNGHO_20261212]].

Bản hiện hành: mã ở nhánh trên (HEAD sau d99cbf3); APK thử mới nhất output/2026-12/FreePDFScanner_thu_d99cbf3_20261212.apk (chưa gồm sửa RevenueCat/chữ "Tặng tác giả", ký khóa debug, chưa chạy máy ảo).

Việc mở không chặn (TASKS.md): cập nhật Chính sách bảo mật (RevenueCat, Apple/Google xử lý thanh toán, ID ẩn danh) và Điều khoản (tip, hoàn tiền, gia hạn); thêm liên kết Điều khoản + Chính sách ở màn thuê bao; sửa docs/legal/Dieu_khoan còn chữ "thẻ nhà tài trợ"; build lại APK và chạy máy ảo Pixel_7 (Round 25); P3 R24P3-01/02.

Chờ người dùng:
1. Khóa RevenueCat + tạo sản phẩm tip_2/5/10/20 và pro_yearly (20 USD, thử 7 ngày) trên App Store Connect/Play Console.
2. Tài khoản Apple Developer 99 USD/năm, môi trường Mac/Codemagic cho TestFlight.
3. Tên pháp nhân, email nhận yêu cầu dữ liệu, URL công khai chính sách bảo mật.
4. Crashlytics tắt mặc định và hỏi đồng ý? (gợi ý: có). Đổi "No watermark, ever" thành "Không watermark"? (gợi ý: có).
5. Luật sư xác nhận Luật 19/2023, NĐ 55/2024 về tự gia hạn trước khi bật paywallEnabled; khai nhãn App Privacy/Data Safety (Purchases, ID ẩn danh).
6. Điện thoại Android thật để kiểm quét 10 trang (M1 cũ).

Quy ước: không push/merge/phát hành khi chưa duyệt; Codex lỗi model mặc định nên tra web bằng tìm kiếm; quét lô Android tối đa 50 trang mỗi lần; ủng hộ phải qua IAP, không dùng link ngoài (Apple 3.1.1); tính năng nâng cao chưa tồn tại nên chưa bật thuê bao.
