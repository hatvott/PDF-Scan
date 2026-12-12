# Bảng khai App Privacy (Apple) và Data Safety (Google Play) — DỰ THẢO 13/12/2026

Trạng thái: dự thảo soạn từ danh sách SDK trong pubspec.yaml; chưa nhập vào App Store Connect/Play Console; cần đối chiếu lại với bản build cuối và chính sách bảo mật. Chưa qua pháp chế.

## SDK có thể thu hoặc xử lý dữ liệu
| SDK | Dữ liệu | Mục đích | Gắn với danh tính |
|---|---|---|---|
| purchases_flutter (RevenueCat) | Lịch sử mua (Purchases), ID ẩn danh của người dùng | Xác nhận thuê bao, ủng hộ tác giả | Không (ID ẩn danh) |
| firebase_crashlytics | Báo cáo lỗi (Crash data), thông tin thiết bị, ID cài đặt Firebase | Phân tích lỗi | Không |
| firebase_remote_config | ID cài đặt Firebase | Cấu hình ứng dụng | Không |
| google_mlkit_document_scanner, google_mlkit_text_recognition | Không gửi dữ liệu; xử lý trên máy | Quét, nhận chiều chữ | — |
| in_app_review, share_plus, permission_handler, shared_preferences | Không thu | — | — |

Ảnh, PDF, nội dung tài liệu: không rời thiết bị trừ khi người dùng tự chia sẻ.

## Apple — App Privacy
- Purchases: có thu, không dùng để theo dõi, không gắn danh tính, mục đích App Functionality.
- Diagnostics (Crash Data, Performance Data): có thu, không theo dõi, mục đích Analytics/App Functionality.
- Identifiers (Device ID): chỉ khai nếu Crashlytics/Remote Config dùng ID thiết bị; mặc định khai "Other Identifiers", không theo dõi.
- Không thu: vị trí, danh bạ, ảnh/video, tệp người dùng, tên, email.
- Tracking: không (không có quảng cáo, không SDK đo lường quảng cáo).
- Điểm cần chốt: Crashlytics đang bật mặc định (xem TASKS.md, việc chờ "Crashlytics tắt mặc định"); nếu đổi thành tắt mặc định hỏi đồng ý thì sửa bảng này.

## Google Play — Data Safety
- Dữ liệu thu: Purchase history; App info and performance (Crash logs, Diagnostics); Device or other IDs (ID cài đặt).
- Chia sẻ với bên thứ ba: RevenueCat, Google (Firebase) là bên xử lý thay mặt; khai "collected", không bán, không dùng cho quảng cáo.
- Mã hóa khi truyền: có (HTTPS). Cho phép xóa dữ liệu: có yêu cầu qua email trong Cài đặt.
- Quyền: CAMERA (quét), READ_EXTERNAL_STORAGE (nhập ảnh, kiểm lại nếu còn dùng).
- Không có quảng cáo: khai "Contains ads = No".

## Ghi chú 13/12/2026 (tính năng giới thiệu chéo app VHS và "Cùng lan tỏa")
- Không đổi khai dữ liệu: không thêm SDK, không thu, không gửi dữ liệu. `url_launcher` (mở link cửa hàng/cộng đồng) không thu dữ liệu, bổ sung vào nhóm "Không thu".
- "Contains ads = No" chỉ đúng nếu thẻ giới thiệu app VHS ở màn xuất thành công bị bỏ (chỉ giữ mục trong Cài đặt). Nếu giữ thẻ, Google Play coi là quảng bá app khác, phải khai "Yes". Chờ quyết định; xem `docs/qa/PHAP_LY_GIOI_THIEU_CHEO_20261213.md`.

## Việc còn lại trước khi nộp
- Chốt Crashlytics mặc định bật hay tắt.
- Kiểm quyền READ_EXTERNAL_STORAGE còn cần không (đã bỏ READ_MEDIA_IMAGES).
- Nhập vào App Store Connect/Play Console khi có tài khoản.
