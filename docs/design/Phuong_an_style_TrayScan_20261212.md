# TrayScan: 3 hướng style, gợi ý A "Khay giấy" vì khác app quét phổ biến và khớp icon B

| Ngày | Người lập | Trạng thái | Gửi ai |
|---|---|---|---|
| 12/12/2026 | nv:brand-aso (làm theo chuẩn), điều hành | Dự thảo, chờ người dùng chọn | Người dùng |

Hiện trạng [đã kiểm: lib/core/theme/app_colors.dart, app_theme.dart]: Material 3 phẳng, xanh #147D64, nền #F7F8FA, nút bo 12, chưa có nét riêng. Icon B: khay xanh đậm #0A3F31, giấy trắng, giấy xanh nhạt #8FD9C0/#C6EFE0.
Ràng buộc: font hệ thống, không thêm tài sản nặng, tương phản AA, tiếng Việt không vỡ dòng.

## A. Khay giấy (gợi ý)
Định vị: "xấp giấy vào khay, gọn và ấm".
- Màu: nền kem giấy #F6F2EA, bề mặt #FFFFFF, chính #147D64, khay tối #0A3F31, nhấn cam giấy #E8833A, viền #E4DDD0, chữ #1B2420.
- Chữ: font hệ thống, tiêu đề đậm 700, số trang và dung lượng đậm, cỡ lớn.
- Hình khối: thẻ bo 16–20, đổ bóng nhẹ như tờ giấy xếp lớp; thanh dưới là "khay" xanh đậm bo cong.
- Nhận diện: nút chụp là tờ giấy rơi vào khay, số trang tăng như xấp dày lên; vạch quét cam chạy qua trang.

## B. Tối giản kỹ thuật
Định vị: "công cụ chính xác, tin cậy".
- Màu: nền #FFFFFF/#F3F5F7, chính #147D64, mực #0B1220, nhấn xanh quét #19C37D, viền 1 px #D5DAE0.
- Chữ: hệ thống; số trang, dung lượng dùng chữ đơn cách (monospace hệ thống).
- Hình khối: góc bo 6–8, đường kẻ mảnh, không bóng.
- Nhận diện: vạch quét xanh chạy qua trang, lưới điểm nhẹ ở khung ngắm.

## C. Đậm, tương phản cao
Định vị: "quét một tay, nhanh, nổi bật".
- Màu: nền tối #0E1512 khi quét, bề mặt #17211C, chính #147D64, nhấn lá chanh #C8F169, chữ #F2F7F4.
- Chữ: hệ thống đậm, cỡ lớn.
- Hình khối: nút tròn lớn ở vùng ngón cái, khung ngắm 4 góc dày màu chanh.
- Nhận diện: khung ngắm dày chanh; kết quả hiện trên nền sáng để đọc rõ.

## Đề xuất
A: ít app quét dùng nền kem và ngôn ngữ giấy-khay, đóng khung được bằng 1 hình (khay), giữ đúng màu icon. Ảnh xem trước: output/2026-12/style/ (3 phương án x 3 màn: Quét lô, Xem lại, Xuất xong).
Điểm cần chọn: A/B/C hoặc trộn; chốt icon B; có đổi nút chụp chính không (gợi ý: có).
