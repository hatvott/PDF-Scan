# TASKS — PDF Scan

Mục tiêu: key feature là quét theo lô nhanh, tiện và luôn không watermark (11/12/2026).

## Kế hoạch: Quét lô ML Kit, bỏ điểm, tách file, nén theo dung lượng (duyệt 11/12/2026)

Phương án: [[PA_20261211_2341]] — chọn 1a (thêm A và B), 2a (kiểm trên điện thoại Android thật).

### Mục tiêu: M1 Quét lô thật — đạt khi: 10 trang quét trong 1 phiên, cắt đúng mép, ra được PDF trên máy thật
- [x] Tạo nhánh feat/batch-mlkit, chụp hiện trạng analyze/test — 11/12/2026, analyze sạch, 32/32 test đạt
- [x] Thay màn quét lô giả lập bằng bộ quét nhiều trang ML Kit (tối đa 50 trang) -> màn xem lại -> xuất; xóa mã quét giả lập — 12/12/2026, analyze sạch, 29/29 test, build APK debug được (thêm kotlin.incremental=false)
- [ ] Build APK debug, kiểm trên điện thoại thật: 10 trang, tự chụp liên tiếp, cắt mép, ra PDF (chờ: máy tính chưa nhận điện thoại, chỉ có máy ảo. Cắm điện thoại Android, bật Gỡ lỗi USB; gợi ý: cắm khi M4 xong để kiểm 1 lần)

### Mục tiêu: M2 Bỏ điểm — đạt khi: không còn chữ/luồng nào về điểm, analyze và test sạch
- [x] Gỡ điểm khỏi luồng quét/xuất/home/cài đặt/onboarding/pro; xóa màn kiếm điểm, quảng cáo đổi điểm, tự duyệt, test và chữ liên quan — 12/12/2026, xóa cả màn Pro cũ (không còn lối vào)
- [x] Giữ quảng cáo sau xuất (từ lần 2, cách >= 3 phút) và gói gỡ quảng cáo; kiểm lại analyze/test — 12/12/2026, luật quảng cáo giữ nguyên trong AdManager, analyze sạch, 18/18 test (14 test của phần đã xóa bỏ đi)

### Mục tiêu: M3 Tách file và nén theo dung lượng — đạt khi: quét 10 trang, tách ở trang 4, ra 2 PDF mỗi file dưới 2 MB, không watermark
- [x] A: tách tài liệu giữa 2 trang ở màn xem lại, xuất nhiều PDF 1 lần (en+vi, có test) — 12/12/2026, màn xem lại đổi từ lưới sang danh sách để chạm giữa 2 trang
- [x] B: mức nén "dưới 2 MB" / "dưới 5 MB" ở màn xuất (en+vi, có test) — 12/12/2026, test 10 trang dưới 2 MB đạt; sửa luôn lỗi mức nén cũ không có tác dụng

### Mục tiêu: M4 Kiểm lại toàn luồng, đóng APK — đạt khi: analyze/test sạch, không còn lỗi P1/P2, có APK và mục mới trong BUG_LOG
- [x] qa-lead kiểm toàn luồng, ghi docs/qa/BUG_LOG.md; sửa P1/P2 — 12/12/2026, Round 20: P1=0, 4 P2 đã sửa (fb5710e), analyze sạch, 22/22 test; còn 12 P3
- [x] Build APK release thử, báo cáo kết quả (không push, không phát hành) — 12/12/2026, output/2026-12/FreePDFScanner_thu_fb5710e_20261212.apk (61,8 MB, ký bằng khóa debug, chưa phát hành được)

## Bổ sung sau đối chiếu mục tiêu (12/12/2026)
- [x] Chạy thử APK release trên máy ảo Pixel_7 — 12/12/2026, không crash; quét ML Kit 2 trang -> tách -> xuất 2 PDF không watermark chạy được; Round 21 trong BUG_LOG, ảnh ở docs/qa/shots
- [x] Sửa P3 R20P3-01..05 và R21P3-01 — 12/12/2026, 5890d4c: báo "Đang tạo PDF…" và chặn Back khi xuất, nút Chia sẻ lại sau khi xuất, file tách đúng thứ tự, chặn bấm đúp Scan lô, màn xuất en+vi, Xong đóng màn xuất; analyze sạch, 22/22 test; APK thử mới output/2026-12/FreePDFScanner_thu_5890d4c_20261212.apk, kiểm trên máy ảo (ảnh qa_20, qa_21)

## Kế hoạch: Bản iPhone, thuê bao năm, không quảng cáo (duyệt 12/12/2026)
Phương án: [[PA_20261212_1837]]. Nhánh feat/ios-subscription (không push).
- [x] M1: khảo sát giá — 12/12/2026, dự thảo docs/phuong_an/Gia_thue_bao_20261212.md (đề xuất 34,99 USD/năm, 3,99 USD/tháng; Codex lỗi model, giá 4 app chưa kiểm)
- [x] M2: gỡ quảng cáo, thuê bao pro_yearly, dùng thử 50 trang, màn mua en+vi — 12/12/2026, 9f30431, analyze sạch, 38/38 test (chưa chạy lại trên máy ảo)
- [x] M3: kênh iOS VisionKit (Swift + Dart) — 12/12/2026, c208b93, CHƯA build được (cần Mac)
- [ ] M4: QA + pháp lý (privacy label, điều khoản thuê bao), cập nhật BUG_LOG
- [ ] M5: TestFlight (chờ: cần tài khoản Apple Developer 99 USD/năm, App Store Connect, khóa RevenueCat; chưa có thì dừng ở bản chạy thử)
- [ ] Sửa CLAUDE.md project: thay "quảng cáo + gỡ quảng cáo" bằng "thuê bao năm + dùng thử 50 trang" sau khi M2 xong
- [ ] Màn Điều khoản sử dụng (Apple yêu cầu cho thuê bao) + rà lại Chính sách bảo mật
- [ ] Chỉ tính trang dùng thử khi người dùng xác nhận lô, không tính khi bỏ lô
- [ ] Chạy lại APK trên máy ảo Pixel_7 sau khi gỡ quảng cáo; ghi BUG_LOG
- [ ] Kiểm plugin google_mlkit_document_scanner có làm hỏng build iOS không (chờ: cần Mac/Codemagic)
- [ ] Thay khóa RevenueCat giữ chỗ (chờ: bạn cung cấp khóa và mã sản phẩm thật trên App Store Connect)
