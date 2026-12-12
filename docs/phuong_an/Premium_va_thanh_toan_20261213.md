# Tính năng premium, thanh toán và ủng hộ (13/12/2026, đã triển khai, chưa thử mua thật)

## Phân loại
Miễn phí mãi cho giai đoạn 1: quét lô, tách file, nén, chia sẻ, không watermark, Gallery.
Premium (gói nâng cao 20 USD/năm, dùng thử 7 ngày, chạy trên máy): PDF tìm kiếm được (OCR ML Kit), tự đặt tên file theo chữ đọc được, AI Làm sạch.
Mã: lib/core/premium/premium_feature.dart. Cờ paywallEnabled=false thì mọi tính năng mở; bật cờ thì cần entitlement "pro". Khóa kiểm 2 lớp: UI (khóa + mở màn thuê bao) và export_provider (bỏ tùy chọn bị khóa).
Màn xuất có mục "Nâng cao" 3 công tắt; màn thuê bao liệt kê 3 tính năng, ghi dùng thử 7 ngày, nút Quản lý/hủy thuê bao, Khôi phục, Điều khoản, Chính sách.

## Thanh toán và ủng hộ
RevenueCat: entitlement pro, gói pro_yearly; ủng hộ tip_2/5/10/20 (consumable, không mở khóa gì). Hướng dẫn cửa hàng: [[Thanh_toan_Android_20261213]], [[Thanh_toan_iOS_20261213]].
Chưa làm được (cần bạn): khóa RevenueCat thật (purchase_service.dart dòng 16-17), tạo sản phẩm Play Console/App Store Connect, jks ký release, tài khoản Apple Developer.

## Chưa có
Mật khẩu PDF (pdf 3.13 chưa có mã hóa sẵn, để giai đoạn 3), OCR tiếng Việt dùng bộ latin của ML Kit nên dấu có thể sai, chưa thử OCR trên máy thật.
