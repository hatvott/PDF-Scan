# Rà pháp lý mô hình ủng hộ tác giả và gói nâng cao: làm được nếu có điều kiện, 3 điểm chặn trước khi nộp bản

| Ngày | Người lập | Trạng thái | Gửi ai |
|---|---|---|---|
| 12/12/2026 | Pháp chế OSP (nv:security-phapche) | Dự thảo ý kiến nội bộ, chưa qua luật sư | Giám đốc điều hành, PO, Dev |

## Tóm tắt

- Tip 2/5/10/20 USD bằng giao dịch trong app (consumable): làm được. Apple cho phép tip qua IAP (Guideline 3.1.1); Google yêu cầu dùng Play Billing, ngoại lệ chỉ cho "tax exempt donations" nên tip của cá nhân không thuộc ngoại lệ [suy luận]. Không dùng link thanh toán ngoài.
- Chữ "Ủng hộ" dễ bị hiểu là quyên góp từ thiện. Apple cấm app thu tiền từ thiện nếu không phải tổ chức phi lợi nhuận được duyệt (3.2.2(iv)). Phải ghi rõ đây là tiền thưởng cho nhà phát triển, không phải từ thiện.
- Thuê bao 20 USD/năm, dùng thử 7 ngày, tự gia hạn: làm được nếu hiển thị đủ điều khoản. Chuỗi `paywallTerms` đã đủ ý chính nhưng thiếu liên kết Điều khoản ở màn thuê bao.
- Điểm chặn: (1) RevenueCat chỉ được cấu hình khi `paywallEnabled` bật nên tip hiện không mua được; sửa thì RevenueCat chạy từ giai đoạn 1, kéo theo nhãn và Chính sách; (2) Chính sách chưa nêu RevenueCat; (3) Điều khoản chưa có mục tip, chưa có tên pháp nhân.

## 1. Tip: dùng IAP, đổi cách gọi để không bị coi là quyên góp

| Văn bản | Nội dung | Nhãn |
|---|---|---|
| Apple App Review Guidelines 3.1.1 | "Apps may use in-app purchase currencies to enable customers to 'tip' the developer" | [Kiểm chứng], developer.apple.com/app-store/review/guidelines, 12/12/2026 |
| Apple 3.2.2(iv) | App thu tiền cho tổ chức từ thiện phải là tổ chức được duyệt, nếu không chỉ thu ngoài app | [Kiểm chứng], cùng nguồn |
| Google Play Payments policy, mục 2 và 3 | Hàng hóa số phải dùng Play Billing; ngoại lệ gồm "tax exempt donations" | [Kiểm chứng], support.google.com/googleplay/android-developer/answer/9858738, 12/12/2026. Trang không nói riêng về tip |

Ý kiến:

- `donate_service.dart:17-23` mua qua RevenueCat bằng `purchaseStoreProduct`, loại non-subscription: đúng hướng của cả hai cửa hàng [đã kiểm].
- Google không nêu tip trong trang chính sách đã đọc. Tip không phải khoản quyên góp miễn thuế nên không vào ngoại lệ [suy luận]. Giữ IAP. [Cần kiểm] trong Play Console khi khai sản phẩm.
- Chuỗi hiện tại: "Ủng hộ tác giả", "Ủng hộ" (`app_vi.arb:218-224`). Đề xuất đổi: tiêu đề "Tặng tác giả", nút "Tặng tác giả", thêm câu "Khoản tặng tự nguyện cho nhà phát triển, không phải quyên góp từ thiện, không được hoàn lại khấu trừ thuế và không mở khóa tính năng". Bản en: "Tip the developer" và "This is a voluntary tip to the developer, not a charitable donation."
- Mô tả cửa hàng và tên sản phẩm (`tip_*`) không dùng "donation", "charity".
- Hoàn tiền: theo chính sách cửa hàng; ghi trong Điều khoản.
- Thuế đối với doanh thu tip và thuê bao: ngoài phạm vi, giao kế toán/luật sư thuế [Cần kiểm].

## 2. Thuê bao tự gia hạn: bổ sung liên kết Điều khoản, giá hiển thị theo cửa hàng

| Yêu cầu | Hiện trạng | Đánh giá |
|---|---|---|
| Apple 3.1.2(a): kỳ tối thiểu 7 ngày, có giá trị liên tục; dùng thử khai trong App Store Connect | Kỳ 1 năm; dùng thử 7 ngày | Đạt |
| Apple 3.1.2(c): nêu rõ người dùng nhận gì với mức giá | `paywallIntro`, `paywallFeature*` (`app_vi.arb:62-64, 226`) | Đạt. "Công cụ AI nâng cao" nên liệt kê tên công cụ thật khi có |
| Google: nêu thời hạn dùng thử, giá, nội dung, thời điểm chuyển thành trả phí, cách hủy | `paywallTerms` (`app_vi.arb:81`) có đủ | Đạt [Kiểm chứng: blog Android Developers 04/2020 qua kết quả tìm kiếm; trang chính sách hiện hành không liệt kê chi tiết, [Cần kiểm]] |
| Giá trong app phải khớp giá Play Billing | Giá lấy từ cửa hàng (`paywallPriceYear {price}`) | Đạt. `paywallTerms` ghi "khoảng 20 USD": giữ, nhưng nút bấm phải dùng giá thật |
| Apple 5.1.1(i), 3.1.2: liên kết Chính sách và Điều khoản trong app và metadata | `paywall_screen.dart:95` chỉ có Chính sách; `termsTitle` chỉ dùng ở `terms_screen.dart` | Thiếu liên kết Điều khoản ở màn thuê bao |
| Tên sản phẩm không gọi "Free Trial" cho gói tự gia hạn (Google) | Chưa thấy | [Cần kiểm] khi khai sản phẩm |

Luật Việt Nam [Cần kiểm, chưa có văn bản trong kho]:

- Luật Bảo vệ quyền lợi người tiêu dùng 19/2023/QH15 (hiệu lực 01/07/2024) Điều 23: hợp đồng với người tiêu dùng, hợp đồng theo mẫu, điều kiện giao dịch chung; hướng dẫn tại Chương IV NĐ 55/2024/NĐ-CP. Nguồn thứ cấp: [Bộ Công Thương](https://moit.gov.vn/tin-tuc/bao-chi-voi-nguoi-dan/nhung-diem-moi-cua-luat-bao-ve-quyen-loi-nguoi-tieu-dung-2023-trong-kiem-soat-hop-dong-theo-mau-dieu-kien-giao-dich-chun.html), truy cập 12/12/2026. thuvienphapluat.vn trả 403, chưa đọc nguyên văn.
- Tôi không tìm thấy điều khoản riêng về "tự động gia hạn" trong nguồn đã đọc. Không khẳng định có hay không. Cách an toàn: coi Điều khoản và màn thuê bao là hợp đồng theo mẫu, nêu giá, kỳ, gia hạn, cách hủy, hoàn tiền rõ ràng, không điều khoản bất lợi ẩn, giải thích theo hướng có lợi cho người tiêu dùng khi mơ hồ. Cần luật sư xác nhận có phải đăng ký hợp đồng theo mẫu với cơ quan quản lý hay không (NĐ 55/2024).
- Người dùng chủ yếu ở nước ngoài thì pháp luật nơi cư trú của họ cũng có thể áp dụng (EU, Mỹ có quy định riêng về tự gia hạn). Ngoài phạm vi, cần luật sư [Cần kiểm].

## 3. Nhãn App Privacy và Data Safety: khai thêm RevenueCat từ giai đoạn 1, in_app_review không thêm dữ liệu

Phát hiện kỹ thuật ảnh hưởng nhãn: `app_startup.dart:58` chỉ khởi tạo RevenueCat khi `paywallEnabled` bật, còn `donate_service.dart:19-22` gọi `Purchases` không kiểm cờ. Khi cờ tắt, `Purchases` chưa được cấu hình nên tip không mua được [suy luận từ mã, [đã kiểm: dòng nêu trên]; Dev xác nhận bằng chạy thử]. Sửa thì RevenueCat chạy từ giai đoạn 1: nhãn và Chính sách phải khai ngay ở bản nộp có tip, không đợi bật thuê bao. Trái với ghi chú cũ ở `PHAP_LY_20261212.md` mục 4 (RevenueCat "chưa cần ở giai đoạn 1"): ý đó hết đúng.

| Mục | App Privacy (Apple) | Data Safety (Google Play) | Nhãn |
|---|---|---|---|
| RevenueCat (tip + thuê bao) | Purchases (Purchase History); Identifiers (User ID/Device ID do RevenueCat sinh ẩn danh); mục đích App Functionality, Analytics; không liên kết danh tính nếu không gọi `logIn`; không theo dõi | Purchase history (Financial info); Device or other IDs; mục đích App functionality, Analytics; mã hóa khi truyền | [Suy luận], khớp tài liệu RevenueCat đã dẫn ở `PHAP_LY_20261212.md` mục 4; [Cần kiểm] lại theo bản SDK `purchases_flutter ^8.0.0` |
| in_app_review | Không khai thêm: gọi StoreKit `requestReview` và Play In-App Review API; trang pub.dev không nêu thu thập dữ liệu | Không khai thêm | [Kiểm chứng] về API, pub.dev/packages/in_app_review, 12/12/2026; việc "không thu dữ liệu" là [Suy luận], đọc `PrivacyInfo` của plugin khi build iOS để chắc |
| Crashlytics, Remote Config, thẻ tài trợ | Như `PHAP_LY_20261212.md`; thẻ tài trợ đã bỏ ngày 12/12/2026 nên bỏ khai "Contains ads" nếu không còn quảng cáo | | [Cần kiểm] sau khi Dev xác nhận gỡ hết `SponsorCard` |

Việc nhãn: danh sách SDK trong Data Safety phải khớp `pubspec.yaml` (nguyên tắc ở CLAUDE.md project). Thêm `PrivacyInfo.xcprivacy` (việc còn mở từ báo cáo trước).

## 4. Chính sách bảo mật và Điều khoản: những chỗ cần bổ sung

Chính sách (`app_vi.arb:165-184`) đã sửa 2 lỗi lớn của báo cáo trước (bỏ câu "không có ID người dùng", có Remote Config, quyền chủ thể, thời hạn lưu, trẻ em). Còn thiếu:

1. Bên xử lý: `privacySec5Body` chỉ nêu Google. Thêm RevenueCat (nhận giao dịch mua và mã ẩn danh, máy chủ có thể ngoài Việt Nam) và Apple/Google (thanh toán).
2. `privacySec6Body`: nói "chúng tôi không nhận thông tin thanh toán" là đúng, nhưng nên nói thêm RevenueCat nhận lịch sử mua và mã ẩn danh. Câu "sau này có thể có gói nâng cao... sẽ được cập nhật" phải sửa khi bật cờ.
3. Bên kiểm soát: tên pháp nhân, địa chỉ chưa có (Luật 91 Điều 9 khoản 2, theo báo cáo trước) [Cần kiểm: `{email}` do VHS kiểm soát chưa?].
4. Căn cứ đồng ý với Crashlytics (phương án A của báo cáo trước): chưa thấy ARB cho hộp đồng ý, [Cần kiểm] xem Dev đã làm chưa.
5. Chuyển xuyên biên giới (Luật 91 Điều 20): thêm RevenueCat vào hồ sơ đánh giá nếu luật sư xác định có dữ liệu cá nhân.
6. Bản en của Chính sách và URL công khai cho cả hai cửa hàng: [Cần kiểm] hiện trạng.

Điều khoản (`app_vi.arb:204-217` và `docs/legal/Dieu_khoan_su_dung_DU_THAO_20261212.md`):

1. Bản ARB đã có mục "ủng hộ" nhưng bản dự thảo `docs/legal/` còn nói "thẻ nhà tài trợ" (dòng 6, 16): lệch nhau, cập nhật theo nguyên tắc 12/12/2026.
2. Thêm mục tip: tự nguyện, không mở khóa gì, không phải quyên góp từ thiện, hoàn tiền theo cửa hàng, không bắt buộc.
3. Mục thuê bao ở ARB chưa có điều khoản gia hạn và hủy (chỉ ở bản dự thảo `docs/legal/`, dòng 9, 19, còn gắn nhãn [thuê bao]). Đưa vào bản ARB khi bật cờ; gồm giá do cửa hàng hiển thị, dùng thử 7 ngày, gia hạn hằng năm, hủy trước 24 giờ, thay đổi giá có thông báo.
4. Tên pháp nhân và email liên hệ còn trống; cần luật sư xem trước khi công bố.
5. Điều khoản thay đổi (`termsSec6Body`): nêu cụ thể báo trước tối thiểu bao nhiêu ngày trước khi áp dụng thay đổi quan trọng; ghi cụ thể giúp tránh bị coi là điều khoản bất lợi [suy luận].

## Việc cần làm theo ưu tiên

| # | Mức | Việc | Ai | Hạn |
|---|---|---|---|---|
| 1 | Chặn | Sửa khởi tạo RevenueCat cho tip (cấu hình khi bật tip, không chỉ khi bật thuê bao); chạy thử mua tip trên sandbox | Dev | Trước khi nộp bản |
| 2 | Chặn | Đổi chữ "Ủng hộ" thành "Tặng tác giả/Tip the developer" kèm câu "không phải quyên góp từ thiện"; sửa `donateTitle`, `donateBody`, `donateCardText`, `donateCardButton` vi và en | PO duyệt, Dev | Trước khi nộp bản |
| 3 | Chặn | Chính sách: thêm RevenueCat, Apple/Google, tên pháp nhân; cập nhật nhãn App Privacy và Data Safety khớp SDK | Pháp chế soạn, Giám đốc duyệt | Trước khi nộp bản |
| 4 | Cao | Điều khoản: thêm mục tip, hoàn tiền; điền pháp nhân, email; đăng URL vi/en; đồng bộ `docs/legal/` với ARB | Pháp chế, Dev | Trước khi nộp bản |
| 5 | Cao | Thêm liên kết Điều khoản ở `paywall_screen.dart` cạnh liên kết Chính sách | Dev | Trước khi bật `paywallEnabled` |
| 6 | Cao | Luật sư xác nhận: hợp đồng theo mẫu (Luật 19/2023 Điều 23, NĐ 55/2024), dữ liệu cá nhân và chuyển xuyên biên giới với RevenueCat, thuế doanh thu tip | Giám đốc liên hệ luật sư | Trước khi nộp bản |
| 7 | Trung bình | Tải nguyên văn Luật 19/2023, NĐ 55/2024 vào kho `Phap_luat/`; đối chiếu lại mục 2 | Pháp chế | Trước khi gửi ý kiến ra ngoài |
| 8 | Trung bình | Chốt tên sản phẩm cửa hàng (không dùng "Free Trial", "donation"), mô tả cửa hàng, giá USD theo từng nước | PO | Khi khai sản phẩm |
| 9 | Thấp | Liệt kê tên công cụ AI thật ở `paywallFeatureUnlimited` | PO | Trước khi bật cờ |

## Nguồn và trạng thái

- Kho: `Luat_91_2025`, `ND_356_2025` dùng qua `PHAP_LY_20261212.md`; chưa tra lại nguyên văn trong phiên này.
- Nguồn ngoài, truy cập 12/12/2026: [Apple App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/) (đọc 100.000 ký tự đầu; 14.387 ký tự cuối chưa đọc), [Google Play Payments policy](https://support.google.com/googleplay/android-developer/answer/9858738), [Android Developers Blog 04/2020](https://android-developers.googleblog.com/2020/04/building-user-trust-through-more.html) (qua kết quả tìm kiếm), [pub.dev in_app_review](https://pub.dev/packages/in_app_review), [Bộ Công Thương về Luật 19/2023](https://moit.gov.vn/tin-tuc/bao-chi-voi-nguoi-dan/nhung-diem-moi-cua-luat-bao-ve-quyen-loi-nguoi-tieu-dung-2023-trong-kiem-soat-hop-dong-theo-mau-dieu-kien-giao-dich-chun.html).
- Giới hạn: chưa đọc nguyên văn Luật 19/2023, NĐ 55/2024; chưa kiểm cấu hình thật trong App Store Connect, Play Console, RevenueCat; chưa có luật sư xem. Không sửa mã.
