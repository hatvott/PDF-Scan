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
- [ ] qa-lead kiểm toàn luồng, ghi docs/qa/BUG_LOG.md; sửa P1/P2
- [ ] Build APK release thử, báo cáo kết quả (không push, không phát hành)
