# Rà pháp lý: giới thiệu chéo app VHS và khối "Cùng lan tỏa" — 13/12/2026

Trạng thái: DỰ THẢO, chưa qua luật sư. Phạm vi: `lib/features/crosspromo/*`, `assets/config/vhs_apps.json`, chuỗi `moreApps*`/`community*` trong `app_vi.arb`.

## Kết luận
1. Không phải sửa nội dung khai App Privacy/Data Safety về dữ liệu: tính năng không thêm SDK, không thu, không gửi dữ liệu. Chỉ có một điểm phụ thuộc: khai "Contains ads" trên Google Play (mục 2).
2. Làm được nếu có điều kiện: (a) quyết định thẻ ở màn xuất; (b) sửa chữ "miễn phí"; (c) điền đủ thông tin pháp nhân VHS trước khi nộp cửa hàng.
3. Chưa có link cửa hàng nào (`vhs_apps.json:9-10` rỗng, danh sách chỉ còn app hiện tại nên màn và thẻ đều ẩn) nên rủi ro hiện tại thấp; các điều kiện dưới đây cần xử lý trước khi điền link đầu tiên.

## 1. Khai App Privacy / Data Safety
- Danh sách mở link: `launchUrl(..., externalApplication)` [đã kiểm: more_apps_screen.dart:53-54, 112-113]. Dữ liệu cấu hình đọc từ asset đóng gói trong app, không gọi mạng [đã kiểm: vhs_apps.dart:60, 87].
- Chia sẻ: `Share.share` chỉ gửi chuỗi văn bản, không kèm tài liệu [đã kiểm: more_apps_screen.dart:94-96]. Người dùng tự chọn nơi nhận.
- Xin đánh giá: `InAppReview` [đã kiểm: more_apps_screen.dart:103-104]; không có mã theo dõi trong tính năng. Bảng khai đã ghi `in_app_review, share_plus` là "không thu" [đã kiểm: Khai_bao…:12].
- `url_launcher` chưa có trong bảng khai; không thu dữ liệu. Đã thêm ghi chú vào bảng khai.
- Đổi sang trình duyệt/cửa hàng: dữ liệu phát sinh ở đó thuộc chính sách của bên thứ ba, không thuộc App Privacy của TrayScan [suy luận].
- Tracking: giữ "không". Không có SDK đo quảng cáo, không có tham số theo dõi trong link (cần giữ khi điền link: không gắn UTM/ID người dùng) [đề xuất].

## 2. Quy tắc cửa hàng
| Cửa hàng | Quy tắc | Đánh giá |
|---|---|---|
| Google Play, khai "Contains ads" | Trả lời "Yes" nếu app hiển thị banner, interstitial, ad wall hoặc widget quảng bá app khác của mình; trả lời "No" nếu chỉ có mục "More Apps" trong menu chính dẫn tới app khác. Truy cập 13/12/2026: https://support.google.com/googleplay/android-developer/answer/9859455 | Mục Cài đặt (`settings_screen.dart:95`) thuộc loại "No". Thẻ ở màn xuất thành công (`export_screen.dart:459`) là điểm xám: dễ bị coi là widget quảng bá app khác [suy luận]. Bảng khai đang ghi "Contains ads = No". |
| Apple 3.2.2(i) | Cấm giao diện hiển thị app bên thứ ba kiểu App Store/bộ sưu tập chung. Truy cập 13/12/2026: https://developer.apple.com/app-store/review/guidelines/ | Chỉ liệt kê app của chính VHS, không rơi vào điều cấm [suy luận]. Nên giữ danh sách chỉ app của VHS. |
| Apple 3.2.2(x) | Không buộc người dùng đánh giá, tải app khác để dùng tính năng | Đạt: các nút là tùy chọn, không khóa tính năng [đã kiểm: more_apps_screen.dart:90-114]. |
| Apple 3.1.1 | Cấm nút/link dẫn tới cách mua khác IAP (ngoài Hoa Kỳ) | Link chỉ tới trang cửa hàng của app khác, không bán hàng; tránh link tới trang web bán gói [suy luận]. |
| Apple 5.6.1 (yêu cầu đánh giá) | Không đọc được ở lần tải này (trang bị cắt) | [Cần kiểm] theo văn bản gốc. Lưu ý kỹ thuật: `requestReview` có thể không hiện gì (hạn mức hệ thống), nút sẽ như "chết" [đã kiểm: more_apps_screen.dart:104]. Đề xuất: khi `isAvailable` sai hoặc không hiện, mở `openStoreListing`. |
| Link cộng đồng | Mở ngoài app, app không lưu nội dung người dùng | Không thuộc yêu cầu UGC (Apple 1.2) vì không lưu trữ nội dung trong app [suy luận]. Nếu sau này nhúng WebView/diễn đàn trong app thì phải xét lại. |

Điều kiện nhãn quảng cáo: chọn một trong hai. (A) Bỏ thẻ ở màn xuất, giữ mục trong Cài đặt: giữ "Contains ads = No", đúng ý "không quảng cáo". (B) Giữ thẻ: đổi khai thành "Contains ads = Yes", đổi câu "Không có quảng cáo" trong bảng khai, và rà lại câu "không dùng mạng quảng cáo" trong chính sách (vẫn đúng vì là house promotion, nhưng cần ghi rõ). Đề xuất A.

## 3. Chữ trong app
| Chuỗi | Vấn đề | Đề xuất |
|---|---|---|
| `moreAppsTitle`, `settingsMoreApps`: "Ứng dụng miễn phí từ VHS" (`app_vi.arb:237,241`; bản en: "Free apps from VHS") | Hứa mọi app trong danh sách đều miễn phí. App sau này có mua trong app hay thuê bao sẽ thành thông tin sai về giá (Apple 2.3.1(a) nêu "promoting a false price"; luật Việt Nam về quảng cáo/người tiêu dùng [Cần kiểm], chưa tra văn bản). | "Ứng dụng khác từ VHS" / "More apps from VHS" |
| `moreAppsIntro`, `communityBody`: "Chúng tôi làm các ứng dụng miễn phí" (`:238, 243`) | Cùng vấn đề; TrayScan còn có ủng hộ và gói nâng cao dự kiến 20 USD/năm (`CLAUDE.md`), nên câu này không khớp chính TrayScan. | "Các ứng dụng khác do VHS phát triển. Giá và tính năng xem trên trang cửa hàng." |
| `communityShareText`: "quét PDF miễn phí của VHS, không watermark" (`:247`) | Đúng với tính năng cơ bản hiện nay; chỉ cần sửa khi có gói nâng cao. | Giữ; rà lại khi bật `paywallEnabled`. |
| `desc_vi`/`desc_en` của app khác | Mỗi mô tả ("không watermark", "miễn phí"...) phải kiểm chứng được cho từng app khi thêm. | Người thêm link xác nhận từng câu mô tả. |
| `settingsAboutText` (`:158`) | Lặp "Nhà phát triển: VHS. Nhà phát triển: VHS." | Xóa một câu (lỗi chữ, không phải pháp lý nhưng hiển thị trong Giới thiệu). |
| Điều khoản (`Dieu_khoan_su_dung_DU_THAO_20261212.md:5,15`) | Dùng tên "Free PDF Scanner", app hiển thị là "TrayScan". | Thống nhất tên. |

## 4. Chủ thể VHS: còn thiếu gì
[đã kiểm: Dieu_khoan_su_dung_DU_THAO_20261212.md:13, 23; Khai_bao…:3,34]
- Tên pháp nhân đầy đủ, địa chỉ, mã số doanh nghiệp, email liên hệ: còn là chỗ trống ở điều khoản và chính sách (`privacyController`, `{email}`). Cần trước khi nộp cửa hàng.
- URL chính sách bảo mật công khai: cửa hàng yêu cầu; chưa thấy trong kho tài liệu.
- Điều khoản cần thêm điều khoản "liên kết và nội dung bên thứ ba": VHS không chịu trách nhiệm về app, trang cộng đồng ngoài VHS; app khác có điều khoản và chính sách riêng. Nếu cộng đồng là nhóm do VHS quản lý, ghi rõ.
- Chính sách bảo mật cần thêm 1 đoạn: app mở link ra ngoài (cửa hàng, trang cộng đồng) khi bạn bấm; dữ liệu ở đó theo chính sách của bên đó; app không gắn mã theo dõi vào link.
- Tài khoản Apple Developer/Google Play đứng tên VHS (tổ chức); thông tin nhà phát triển ở cửa hàng phải khớp pháp nhân trong điều khoản [suy luận]. Yêu cầu thông tin "trader" khi phát hành tại EU: [Cần kiểm].
- Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 (hiệu lực 01/01/2026, kho: `00_Kho_tri_thuc/Phap_luat/Luat_91_2025.md`): tính năng này không thêm việc xử lý dữ liệu cá nhân nên không phát sinh nghĩa vụ mới; nghĩa vụ chung của VHS (thông báo, đánh giá tác động, chuyển ra nước ngoài do dùng Firebase/RevenueCat) không thuộc phạm vi tài liệu này, cần luật sư xác nhận.

## Việc cần làm
| Việc | Ai | Hạn |
|---|---|---|
| Chọn phương án A/B cho thẻ màn xuất | Chủ sản phẩm | Trước khi điền link cửa hàng đầu tiên |
| Đổi chuỗi "miễn phí" (vi + en + các ngôn ngữ khác trong `app_*.arb`) | Dev | Trước build nộp |
| Thêm điều khoản bên thứ ba và đoạn link ngoài vào Điều khoản/Chính sách | Pháp chế soạn, VHS duyệt | Trước nộp |
| Điền pháp nhân, email, URL chính sách | VHS | Trước nộp |
| Đọc Apple 5.6.1 và trang Data Safety Play hiện hành | Pháp chế | Trước nộp |

Căn cứ đã dùng: Apple App Store Review Guidelines (truy cập 13/12/2026, bản đọc bị cắt sau mục 5.2.5); Google Play Console Help 9859455 (truy cập 13/12/2026); Luat_91_2025 trong kho.
