# NOTES — PDF Scan

## Bối cảnh gần nhất (29/12/2026)
Nhánh feat/ios-subscription, HEAD 704f93b (2 commit chưa push: 615c8d0, 704f93b). App đổi tên Scanee (com.vhs.scanee). Analyze 0 issue, 86 test đạt.
- Đã có: Gallery + AI Clean (image_picker), 7 filter giữ màu, TestFlight build 4 VALID (workflow build mới đã chạy cho c449246), AAB ký 75,2 MB: output/2026-12/Scanee_android_v1.0.0+1_c449246_20261229.aab.
- Chưa có: chưa app nào lên Google Play hay App Store. Play Console trắng trong Chrome cổng 9222 do tiện ích chặn quảng cáo (ERR_BLOCKED_BY_CLIENT).
- Chờ bạn: tắt chặn quảng cáo cho play.google.com (hoặc tự kéo AAB vào Kiểm thử nội bộ), tick 2 tuyên bố app com.vhs.scanee; máy thật để kiểm quét 10 trang; tên pháp nhân VHS, email chính thức; sản phẩm IAP trên Play, RevenueCat.
- Giả định: ngưỡng filter Đen trắng (<168) và floor bóng 50% chưa chỉnh trên ảnh thật. Không chạy dart format cả lib/test.
- Review 29/12/2026: nv:kiem-duyet CHƯA ĐẠT (2/8), việc cần làm đã vào TASKS.md.

- Giả định 31/12/2026: chủ thể "VHS" + email Hatvott@gmail.com cho chính sách quyền riêng tư (https://hatvott.github.io/PDF-Scan/privacy-en.html, -vi.html, nhánh gh-pages); chờ tên pháp nhân đầy đủ. Play: app com.vhs.scanee đã tạo (id 4974143677434511588), đang điền Nội dung ứng dụng. Cách vào Play: xem TASKS mục "Phát hành store 31/12/2026".

## 13/12/2026 — Chủ thể VHS, giới thiệu chéo
- App thuộc VHS (ngoài Kolia thuộc OSP). Tên pháp nhân đầy đủ, email chung chưa có: `kLegalEntityName='VHS'` tạm.
- Màn "Ứng dụng khác từ VHS" (Cài đặt) đọc `assets/config/vhs_apps.json` (danh sách app, `communityUrl`, `shareUrl`); trống thì nút/ thẻ tự ẩn. Không có thẻ ở màn xuất (theo pháp lý, tránh "Contains ads"). Pháp lý: [[PHAP_LY_GIOI_THIEU_CHEO_20261213]], đối chiếu: [[Dong_bo_chu_the_VHS_20261213]]. APK thử: output/2026-12/FreePDFScanner_thu_vhs_20261213.apk.
29/12/2026 — Đã review: nv:kiem-duyet — CHƯA ĐẠT (2/8 tiêu chí; lint 0 issue, 86 test đạt; lần 5, đã mở lại các dòng [x] hủy thành [ ] chờ bạn quyết)

31/12/2026 — Đã review: nv:kiem-duyet — CHƯA ĐẠT (3/10 tiêu chí; analyze 0 issue, 86 test đạt; thiếu máy thật, pháp lý, IAP, store)

31/12/2026 — Đã review: nv:kiem-duyet — CHƯA ĐẠT (3/10 tiêu chí): thiếu kiểm máy thật, IAP, hồ sơ store, nộp duyệt
