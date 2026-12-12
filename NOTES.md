# NOTES — PDF Scan

## Bối cảnh gần nhất (12/12/2026, cập nhật cuối phiên)
Nhánh làm việc: feat/ios-subscription (đã push origin hatvott/PDF-Scan; repo đã chuyển public để GitHub Actions chạy được). Chưa merge main.
Đã xong:
- CI iOS: .github/workflows/ios-build.yml (macOS, analyze, test 55, build ios --no-codesign, artifact Runner-unsigned). Run xanh 48994010388. Lấy .ipa chưa ký: tải artifact bằng token từ `git credential fill` (gh đăng nhập tài khoản hatvosp không thấy repo).
- Sửa lỗi build iOS: nâng firebase_core 5.2, crashlytics 6.1, remote_config 7.1; thêm ios/Podfile.
- Sửa nghi phạm crash khi mở trên iOS: bỏ qua Firebase/RevenueCat khi khóa còn placeholder (PurchaseService.configured, app_startup.dart). Đây là suy đoán, chưa có log crash.
- .ipa chưa ký để cài bằng Sideloadly (Apple ID miễn phí, hết hạn 7 ngày; mua ủng hộ và Firebase không chạy): output/2026-12/FreePDFScanner_ios_unsigned_20261212_v2.ipa (bản hiện hành).
- Nhân viên mới nv:brand-aso (00_Nhan_vien/agents/brand-aso.md) đã làm tên, icon, ASO: docs/aso/Ten_va_ASO_20261212.md; icon xem trước output/2026-12/icon/xem_truoc_3_phuong_an.png.
Đang chờ người dùng:
1. Chọn tên và icon (gợi ý: "TrayScan: Batch PDF Scanner", icon B khay giấy) và cách ghi "tính năng cơ bản miễn phí" cho khớp gói 20 USD/năm. Chọn xong làm M5: sửa label Android, tên iOS, icon, l10n, build lại APK và ipa.
2. Nếu .ipa v2 vẫn crash: gửi log (iPhone > Cài đặt > Quyền riêng tư > Phân tích > file Runner).
3. TestFlight cần tài khoản Apple Developer 99 USD/năm (ký + fastlane + secrets).
4. Kiểm 10 trang quét trên máy thật Android (cắm máy, bật Gỡ lỗi USB) hoặc chấp nhận kiểm trên máy ảo.
Lưu ý: tra nhãn hiệu mới có Mỹ (WIPO bị CAPTCHA, Cục SHTT chưa tra); chưa chạy nv:kiem-duyet cho file ASO. Kế hoạch: xem cuối TASKS.md.
