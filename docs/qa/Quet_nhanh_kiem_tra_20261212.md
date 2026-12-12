# Quét nhanh, tự xoay thẳng — báo cáo kiểm (13/12/2026)

Trạng thái: kiểm tĩnh và test trên ảnh giả lập; chưa kiểm ảnh thật, chưa kiểm máy ảo/máy thật.

## Số chạm (quét lẻ, từ màn chính đến có PDF)
Trước: Scan > chụp > cắt > lọc > xem lại > xuất > chọn mức > lưu/chia sẻ (khoảng 8 chạm).
Sau: Scan > chụp > Xuất PDF (3 chạm; sau khi chụp xong chỉ 1 chạm). Nếu bật "mở camera/quét lô khi mở app" thì bớt thêm 1 chạm.

## Cân nghiêng (10 ảnh giả lập, trang 22 dòng chữ, test/core/image/straighten_samples_test.dart)
| Góc lệch đặt | Góc còn lại sau xử lý | Kết quả |
|---|---|---|
| -15, -10, -6, -3, -1, 1, 4, 7, 11, 15 | 0,0 cả 10 ảnh | đạt (≤2°) |

Trang nằm ngang 90°: nhận đúng trên ảnh mẫu. Ngược 180°: so lượng chữ ML Kit đọc được 2 chiều; chỉ test ngưỡng quyết định, chưa chạy thật.

## Giới hạn
- Ảnh giả lập là các vạch đen, chưa phải ảnh chụp thật (bóng, nhiễu, ảnh có hình). Cần kiểm lại trên 10 ảnh chụp thật.
- Xoay 90° luôn theo một chiều, chưa phân biệt trái/phải (180° sau đó có thể sửa nếu ngược).
- Chưa đo thời gian xử lý mỗi trang trên máy thật.
