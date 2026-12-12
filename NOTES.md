# NOTES — PDF Scan

## Bối cảnh gần nhất (13/12/2026, cập nhật cuối phiên)
Nhánh feat/ios-subscription, HEAD 7be8ed3, chưa push (đã push nhánh 1 lần trước đó để chạy workflow iOS). Analyze sạch, 69/69 test.

Đã xong gần đây:
- Gộp 2 nhánh song song (xem trước PDF cuộn + nút chia sẻ lớn; nút Scan góc phải mặc định quét lô), đã xóa worktree.
- Kế hoạch VHS (PA_20261213_0053) xong M1–M4: chủ thể VHS ở docs, Giới thiệu, Chính sách (kLegalEntityName='VHS' tạm); màn "Ứng dụng khác từ VHS" + khối "Cùng lan tỏa" (chia sẻ, đánh giá, link cộng đồng theo cờ); Round 27 P1=0 P2=0.
- APK thử hiện hành: output/2026-12/FreePDFScanner_thu_vhs_20261213.apk (90 MB, ký debug). ipa mới nhất: TrayScan_ios_unsigned_20261213.ipa (chưa gồm module VHS).

Quyết định và quy ước:
- Ngoài Kolia (OSP), mọi app thuộc VHS; app có giới thiệu chéo + cộng đồng (QUYET_DINH 13/12/2026).
- Bỏ thẻ giới thiệu ở màn xuất (theo pháp lý, tránh "Contains ads"); chỉ giữ mục trong Cài đặt. Chữ dùng "Ứng dụng khác", không "miễn phí".
- Cấu hình ở assets/config/vhs_apps.json (apps, communityUrl, shareUrl); trống thì nút/thẻ tự ẩn.
- Mô hình: miễn phí cơ bản, ủng hộ tác giả 2/5/10/20 USD, gói nâng cao 20 USD/năm dùng thử 7 ngày (cờ paywallEnabled=false). Tên app TrayScan, style C (tối, nhấn #C8F169).

File hiện hành: TASKS.md, QUYET_DINH.md, docs/qa/BUG_LOG.md (Round 27), docs/qa/PHAP_LY_GIOI_THIEU_CHEO_20261213.md, docs/qa/Dong_bo_chu_the_VHS_20261213.md, docs/legal/ (Điều khoản, Khai báo App Privacy nháp), docs/aso/Ten_va_ASO_20261212.md.

Đang chờ người dùng (đều ghi trong TASKS.md):
- Tên pháp nhân VHS đầy đủ, email chung, URL chính sách bảo mật công khai.
- Danh sách app VHS khác + link cửa hàng; link cộng đồng (communityUrl, shareUrl).
- Chốt icon (gợi ý B khay) và cách ghi "tính năng cơ bản miễn phí"; Crashlytics tắt mặc định; đổi "Luôn không watermark" thành "Không watermark".
- Máy Android thật hoặc 10 ảnh chụp thật để kiểm tự xoay/cân nghiêng; tài khoản Apple Developer, khóa RevenueCat; luật sư xác nhận trước khi bật paywallEnabled.
- Còn P3: R27P3-01 (tên "Free PDF Scan" trong Điều khoản nháp chưa khớp TrayScan), R27P3-02 (15 ngôn ngữ phụ rơi về bản en ở màn VHS).

## 13/12/2026 — Chủ thể VHS, giới thiệu chéo
- App thuộc VHS (ngoài Kolia thuộc OSP). Tên pháp nhân đầy đủ, email chung chưa có: `kLegalEntityName='VHS'` tạm.
- Màn "Ứng dụng khác từ VHS" (Cài đặt) đọc `assets/config/vhs_apps.json` (danh sách app, `communityUrl`, `shareUrl`); trống thì nút/ thẻ tự ẩn. Không có thẻ ở màn xuất (theo pháp lý, tránh "Contains ads"). Pháp lý: [[PHAP_LY_GIOI_THIEU_CHEO_20261213]], đối chiếu: [[Dong_bo_chu_the_VHS_20261213]]. APK thử: output/2026-12/FreePDFScanner_thu_vhs_20261213.apk.
