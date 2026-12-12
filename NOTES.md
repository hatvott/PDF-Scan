# NOTES — PDF Scan

## Bối cảnh gần nhất (13/12/2026, cập nhật cuối phiên)
Nhánh: feat/ios-subscription (repo public hatvott/PDF-Scan cho GitHub Actions). Đã push 13/12 đến 0d4c136; chưa merge main. Commit sau đó (nếu có) chưa push.
Quyết định đã chốt (chi tiết [[QUYET_DINH]]):
- Tên app TrayScan. Style C: nền #0E1512, nhấn lá chanh #C8F169; AppTheme.dark duy nhất, màu qua AppColors. Tài liệu [[Phuong_an_style_TrayScan_20261212]].
- Thu tiền: miễn phí giai đoạn 1, ủng hộ tác giả 2/5/10/20 USD, gói nâng cao 20 USD/năm sau cờ paywallEnabled (đang tắt).
Kế hoạch "Quét nhanh, tự xoay thẳng, tự mở khi mở app" ([[PA_20261212_2359]]): M1–M4 XONG ngày 13/12/2026, 62/62 test, analyze sạch.
- M1 mở app: launch_prefs.dart, launch_prefs_sheet.dart, công tắt Cài đặt, HomeScreen._handleLaunch.
- M2 rút ngắn: camera_screen/scan_screen đẩy thẳng sang batchReview; nút Xuất PDF chạy `/export?auto=1` (ExportScreen.autoStart), có nút "Tùy chọn xuất".
- M3 xoay thẳng: lib/core/image/auto_straighten.dart (cân ±15°, nhận trang ngang 90°, chưa phân biệt trái/phải), upside_down.dart (180° bằng ML Kit Text, chỉ Android/iOS); batch_review_screen tự chạy nền.
- M4: báo cáo docs/qa/Quet_nhanh_kiem_tra_20261212.md (10 ảnh giả lập đạt; chưa có ảnh thật). Thêm android/app/proguard-rules.pro cho R8 (ML Kit Text).
- Soạn docs/legal/Khai_bao_App_Privacy_Data_Safety_DU_THAO_20261213.md.
Bản hiện hành (output/2026-12/): APK output/2026-12/FreePDFScanner_thu_c9c73cc_20261213.apk (90 MB, ký debug); ipa chưa ký TrayScan_ios_unsigned_20261213.ipa (CI run 49003646502, chưa thử trên iPhone). Các apk/ipa cũ hơn là bản cũ.
Đang chờ người dùng:
1. Crashlytics tắt mặc định + hỏi đồng ý, hay giữ bật (gợi ý: tắt mặc định).
2. Lời hứa "Luôn không watermark": giữ hay đổi "Không watermark" (gợi ý: đổi).
3. 10 ảnh chụp thật (nghiêng/ngang/ngược) hoặc điện thoại Android cắm USB để kiểm xoay thẳng, quét lô 10 trang, đo thời gian.
4. Chốt icon (gợi ý B khay) và cách ghi "tính năng cơ bản miễn phí" khớp gói 20 USD/năm; sau đó làm icon Android adaptive + iOS 1024.
5. TestFlight: Apple Developer 99 USD/năm, khóa RevenueCat thật, nhà tài trợ/email/pháp nhân/URL chính sách.
6. Luật sư xác nhận tự gia hạn trước khi bật paywallEnabled.
Quy ước: style mới luôn lập 2–3 phương án có ảnh để chọn; ngôn ngữ ngoài en/vi dùng bản en cho chuỗi mới. Push luôn cần người dùng duyệt từng lần (CAN_DUYET). Lấy artifact CI bằng `gh run download` (repo hatvott).
Lưu ý: nv:brand-aso chưa qua nv:kiem-duyet; APK 90 MB do ML Kit Text.

## 13/12/2026 — Chủ thể VHS, giới thiệu chéo
- App thuộc VHS (ngoài Kolia thuộc OSP). Tên pháp nhân đầy đủ, email chung chưa có: `kLegalEntityName='VHS'` tạm.
- Màn "Ứng dụng khác từ VHS" (Cài đặt) đọc `assets/config/vhs_apps.json` (danh sách app, `communityUrl`, `shareUrl`); trống thì nút/ thẻ tự ẩn. Không có thẻ ở màn xuất (theo pháp lý, tránh "Contains ads"). Pháp lý: [[PHAP_LY_GIOI_THIEU_CHEO_20261213]], đối chiếu: [[Dong_bo_chu_the_VHS_20261213]]. APK thử: output/2026-12/FreePDFScanner_thu_vhs_20261213.apk.
