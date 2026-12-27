# NOTES — PDF Scan

## Bối cảnh gần nhất (15/12/2026, cập nhật cuối phiên)
Nhánh feat/ios-subscription, HEAD a7df7d7 (local). Đã push tới d2dca78 (chia sẻ PDF); a7df7d7 chưa push (chờ duyệt). Analyze sạch, 83 test đạt, APK debug build được.

Vừa xong (15/12/2026):
- Viết lại bộ lọc giữ màu trong lib/features/enhance/image_filters.dart: 7 filter (Gốc, Tự động=clean, Màu rực=magic, Đen trắng, Xám, Sắc nét, Sáng). Cách làm: ước lượng nền giấy, chia từng pixel để khử bóng, trắng nền, giữ màu dấu/chữ ký; vùng đậm màu lớn không bị tăng sáng. Test: test/features/enhance/filters_engine_test.dart.
- UI: lib/features/enhance/filter_strip.dart (dải filter có ảnh xem trước), lib/features/batch_scan/page_editor_screen.dart (chỉnh từng trang, xoay 90°, "Áp cho tất cả"), batch_review_screen.dart (dải filter cho cả lô, bake filter song song khi xuất, xuất một chạm vẫn giữ). Quét lẻ và lô cùng đi qua màn này. l10n en+vi (ngôn ngữ khác rơi về en).
- Màn enhance/crop/review cũ vẫn còn trong mã nhưng không nằm trong luồng chính.

Quy ước/giả định: mặc định filter Gốc (ML Kit/VisionKit đã làm sạch sơ bộ); filter lưu theo đường dẫn trang; ngưỡng Đen trắng (<168 sau khi làm phẳng nền) và floor bóng 50% là giả định, chưa chỉnh trên ảnh thật. Không chạy dart format cả lib/test (làm đổi style hàng loạt, sinh lint curly_braces).

Việc mở:
- Kiểm trên ảnh/máy thật; chỉnh ngưỡng filter, tốc độ trên máy yếu.
- Push a7df7d7 để CI build ipa (CAN_DUYET đã ghi; lệnh: git -c credential.helper= -c credential.helper=manager push origin feat/ios-subscription — dùng tài khoản hatvott, hatvosp bị 403).
- Kiểm nút Chia sẻ trên iPhone sau khi có ipa mới (d2dca78).

Đang chờ người dùng (trong TASKS.md): 10 ảnh tài liệu thật hoặc máy Android cắm USB; duyệt push; tên pháp nhân VHS, email chung, URL chính sách, danh sách app VHS + link cửa hàng, link cộng đồng; chốt icon (gợi ý B), cách ghi "tính năng cơ bản miễn phí"; tài khoản Apple Developer, khóa RevenueCat; luật sư xác nhận trước khi bật paywallEnabled.

Mô hình và nhận diện (giữ nguyên): TrayScan, style C (tối, nhấn #C8F169); miễn phí cơ bản, ủng hộ tác giả 2/5/10/20 USD, gói nâng cao 20 USD/năm dùng thử 7 ngày (paywallEnabled=false); chủ thể VHS.
File hiện hành: TASKS.md, QUYET_DINH.md, docs/qa/BUG_LOG.md (Round 27), docs/qa/Hieu_nang_20261213.md, output/2026-12/filter_demo/loc_anh_mau.jpg (ảnh thử filter, ảnh màn hình chứ không phải tài liệu).

## 13/12/2026 — Chủ thể VHS, giới thiệu chéo
- App thuộc VHS (ngoài Kolia thuộc OSP). Tên pháp nhân đầy đủ, email chung chưa có: `kLegalEntityName='VHS'` tạm.
- Màn "Ứng dụng khác từ VHS" (Cài đặt) đọc `assets/config/vhs_apps.json` (danh sách app, `communityUrl`, `shareUrl`); trống thì nút/ thẻ tự ẩn. Không có thẻ ở màn xuất (theo pháp lý, tránh "Contains ads"). Pháp lý: [[PHAP_LY_GIOI_THIEU_CHEO_20261213]], đối chiếu: [[Dong_bo_chu_the_VHS_20261213]]. APK thử: output/2026-12/FreePDFScanner_thu_vhs_20261213.apk.
