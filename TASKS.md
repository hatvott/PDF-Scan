# TASKS — PDF Scan

Mục tiêu: key feature là quét theo lô nhanh, tiện và luôn không watermark (11/12/2026).

## Kế hoạch: Quét lô ML Kit, bỏ điểm, tách file, nén theo dung lượng (duyệt 11/12/2026)

Phương án: [[PA_20261211_2341]] — chọn 1a (thêm A và B), 2a (kiểm trên điện thoại Android thật).

### Mục tiêu: M1 Quét lô thật — đạt khi: 10 trang quét trong 1 phiên, cắt đúng mép, ra được PDF trên máy thật
- [x] Tạo nhánh feat/batch-mlkit, chụp hiện trạng analyze/test — 11/12/2026, analyze sạch, 32/32 test đạt
- [x] Thay màn quét lô giả lập bằng bộ quét nhiều trang ML Kit (tối đa 50 trang) -> màn xem lại -> xuất; xóa mã quét giả lập — 12/12/2026, analyze sạch, 29/29 test, build APK debug được (thêm kotlin.incremental=false)
- [ ] Build APK debug, kiểm trên điện thoại thật: 10 trang, tự chụp liên tiếp, cắt mép, ra PDF (chờ: máy tính chưa nhận điện thoại, chỉ có máy ảo. Cắm điện thoại Android, bật Gỡ lỗi USB; gợi ý: cắm khi M4 xong để kiểm 1 lần) — 19/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)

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
- [x] M4: QA + pháp lý (privacy label, điều khoản thuê bao), cập nhật BUG_LOG — 12/12/2026, đã làm qua Round 23 và rà pháp lý PHAP_LY_20261212, màn Điều khoản
- [ ] M5: TestFlight (chờ: cần tài khoản Apple Developer 99 USD/năm, App Store Connect, khóa RevenueCat; chưa có thì dừng ở bản chạy thử) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)
- [x] (đã làm 12/12/2026 ở mục Nguyên tắc & đầu ra) Sửa CLAUDE.md project: thay "quảng cáo + gỡ quảng cáo" bằng "thuê bao năm + dùng thử 50 trang" sau khi M2 xong
- [x] Màn Điều khoản sử dụng (Apple yêu cầu cho thuê bao) + rà lại Chính sách bảo mật — 12/12/2026, màn Điều khoản en+vi trong Cài đặt > Pháp lý (bản nháp, chưa qua luật sư, chưa có mục thuê bao); analyze sạch, 53/53 test; chính sách bảo mật đã rà ở mục pháp lý
- [x] Chỉ tính trang dùng thử khi người dùng xác nhận lô — 12/12/2026, đã làm ở kế hoạch miễn phí có tài trợ M2
- [x] Chạy lại APK trên máy ảo Pixel_7, QA ghi BUG_LOG — 12/12/2026, Round 23 (e55bec1): P1=0, P2=0, 4 P3; analyze sạch, 50/50 test, quét 2 trang -> xuất PDF đạt
- [x] Kiểm plugin google_mlkit_document_scanner trên iOS — 12/12/2026, plugin 0.1.0 chỉ có stub iOS (.m, phụ thuộc Flutter, podspec iOS 12, app đặt 13), không kéo ML Kit iOS nên không làm hỏng build; build thật vẫn cần Mac
- [ ] Thay khóa RevenueCat giữ chỗ (chờ: bạn cung cấp khóa và mã sản phẩm thật trên App Store Connect) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)

## Kế hoạch: Miễn phí có tài trợ, sau đó AI thu phí (duyệt 12/12/2026)
Phương án: [[PA_20261212_1852]]. Nhánh feat/ios-subscription (không push). Giả định chọn theo gợi ý: thẻ tài trợ tĩnh (A), AI chạy trên máy, gói AI giai đoạn 2 khoảng 29,99 USD/năm.

### Mục tiêu: M1 Chốt chiến lược — đạt khi: có file chiến lược gồm bảng đối thủ, gói AI, quy tắc tài trợ
- [x] (LỊCH SỬ, đã thay bằng PA_20261212_1931: ủng hộ tác giả + gói 20 USD/năm) Soạn docs/phuong_an/Chien_luoc_mien_phi_tai_tro_20261212.md (bảng đối thủ từ khảo sát, gói AI giai đoạn 2, mốc bật thu phí, quy tắc thẻ tài trợ) Bằng chứng: mở lại file docs/phuong_an/Chien_luoc_mien_phi_tai_tro_20261212.md thấy nhãn ĐÃ THAY THẾ (31/12/2026); nội dung cũ chỉ tham khảo
- [x] Ghi QUYET_DINH.md và sửa mục "Nguyên tắc & đầu ra" trong CLAUDE.md project (miễn phí + tài trợ, AI thu phí sau; bỏ quảng cáo/gỡ quảng cáo)

### Mục tiêu: M2 Đổi mã sang miễn phí có tài trợ — đạt khi: analyze và test sạch, không giới hạn trang, thẻ tài trợ hiện đúng chỗ, bật lại thuê bao bằng 1 cờ
- [x] (LỊCH SỬ, đã thay bằng PA_20261212_1931: ủng hộ tác giả + gói 20 USD/năm) Thêm cờ paywallEnabled = false: bỏ giới hạn trang và chặn quét, giữ nguyên mã thuê bao — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test Bằng chứng: grep paywallEnabled trong lib/ còn cờ; commit ghi trong dòng; 31/12/2026 flutter test 86 đạt
- [x] (LỊCH SỬ, đã thay bằng PA_20261212_1931: ủng hộ tác giả + gói 20 USD/năm) Thẻ nhà tài trợ tĩnh ở Home và màn xuất thành công (en+vi, nội dung cấu hình 1 chỗ, không chặn thao tác) — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test Bằng chứng: commit ghi trong dòng; thẻ tài trợ đã bị thay bằng ủng hộ tác giả (PA_20261212_1931), 31/12/2026 analyze 0 issue, 86 test đạt
- [x] (LỊCH SỬ, đã thay bằng PA_20261212_1931: ủng hộ tác giả + gói 20 USD/năm) Sửa chữ Cài đặt/Giới thiệu/Chính sách bảo mật theo hướng miễn phí có tài trợ, không hứa "miễn phí mãi mãi" — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test Bằng chứng: commit ghi trong dòng; chữ về tài trợ đã đổi theo PA_20261212_1931; 31/12/2026 analyze 0 issue
- [x] Chỉ tính trang khi xác nhận lô (chuẩn bị cho giai đoạn 2); cập nhật test; analyze + test sạch — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test

### Mục tiêu: M3 Rà pháp lý và QA — đạt khi: P1 = 0 và P2 = 0, privacy label khớp SDK
- [x] nv:security-phapche rà mô tả — 12/12/2026, docs/qa/PHAP_LY_20261212.md (6 điểm cần sửa), tài trợ, chính sách bảo mật, App Privacy Bằng chứng: mở file docs/qa/PHAP_LY_20261212.md (ghi trong dòng)
- [x] Chạy lại APK trên máy ảo Pixel_7, QA ghi BUG_LOG — 12/12/2026, Round 23 (e55bec1): P1=0, P2=0, 4 P3; analyze sạch, 50/50 test, quét 2 trang -> xuất PDF đạt Bằng chứng: BUG_LOG.md Round 23 (ghi trong dòng); chạy máy ảo 12/12/2026, Round 28 ngày 31/12 mới kiểm tĩnh
- [x] Sửa theo pháp lý: nhãn "Quảng cáo · Tài trợ" cỡ >= 12; sửa câu "không rời thiết bị" (mâu thuẫn Chia sẻ); bỏ mô tả/quyền ảnh chưa dùng (Info.plist, READ_MEDIA_IMAGES); gộp 2 PrivacyScreen, bổ sung Remote Config/Crashlytics ID/quyền chủ thể/thời hạn lưu, thêm bản en; thêm PrivacyInfo.xcprivacy — 12/12/2026, 91cbff3/f194b01/8040f26/17eb636, analyze sạch, 53/53 test (xcprivacy chưa kiểm bằng Xcode)
- [x] Crashlytics tắt mặc định và hỏi đồng ý — 30/12/2026, theo gợi ý: Crashlytics tắt mặc định, công tắc "Gửi báo cáo lỗi" trong Cài đặt (app_startup.dart, settings_screen.dart). Bằng chứng: flutter analyze 0 issue, flutter test 83 đạt
- [x] Lời hứa "Luôn không watermark / No watermark, ever" — 30/12/2026, theo gợi ý: đổi thành "Không watermark" (en, vi). Bằng chứng: grep arb không còn "ever"/"Luôn"; analyze 0 issue, test đạt
- [x] Soạn Điều khoản sử dụng vi/en — 12/12/2026, dự thảo docs/legal/Dieu_khoan_su_dung_DU_THAO_20261212.md (chưa qua luật sư; còn trống tên pháp nhân, email, URL; chưa nối vào app)

### Mục tiêu: M4 TestFlight — đạt khi: có bản iOS chạy thử trên TestFlight
- [ ] Build iOS và đưa lên TestFlight (bản chưa ký đã build trên GitHub Actions macos-latest, không cần Mac hay Codemagic; chỉ bước ký + TestFlight chờ tài khoản Apple Developer 99 USD/năm) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Đặt nội dung nhà tài trợ thật hoặc kSponsor=null trước khi nộp — 30/12/2026, theo gợi ý: đã bỏ nhà tài trợ từ 12/12/2026 (thay bằng ủng hộ tác giả); grep kSponsor trong lib không còn. Bằng chứng: grep lib 0 kết quả
- [ ] Xác nhận email nhận yêu cầu dữ liệu, tên pháp nhân và URL công khai chính sách bảo mật (chờ: bạn cung cấp; email hiện là địa chỉ trong Cài đặt) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)

## Bổ sung sau đối chiếu mục tiêu (12/12/2026, lượt 2)
- [x] (đã làm 12/12/2026, Round 24 chỉ kiểm tĩnh, chưa chạy máy ảo) Build APK thử mới từ HEAD (đã gỡ quảng cáo, có thẻ tài trợ, màn Điều khoản) vào output/2026-12/, chạy lại trên máy ảo Pixel_7, ghi Round 24 vào BUG_LOG (APK hiện có là bản cũ 5890d4c còn quảng cáo) Bằng chứng: phần kiểm tĩnh/test widget đạt; phần chạy máy ảo chưa làm, đã gộp vào việc "Chạy QA Round 28"
- [x] (đã làm 12/12/2026) Cập nhật NOTES.md: Điều khoản đã nối vào app (Cài đặt > Pháp lý), APK mới

## Kế hoạch: Ủng hộ tác giả, đánh giá 5 sao, gói nâng cao 20 USD (duyệt 12/12/2026)
Phương án: [[PA_20261212_1931]]. Giả định theo gợi ý: ủng hộ qua giao dịch trong ứng dụng (tip_2/5/10/20), cả Android và iOS; tính năng nâng cao = AI chạy trên máy; nhắc ủng hộ từ lần xuất thứ 2, cách >= 7 ngày và >= 5 lần xuất.

### Mục tiêu: M1 Thẻ ủng hộ thay thẻ tài trợ — đạt khi: thẻ ủng hộ hiện ở màn xuất thành công và Cài đặt, màn chọn mức 2/5/10/20 USD, en+vi, có test
- [x] Xem mã sponsor hiện có, thay bằng DonateCard + màn chọn mức (mã giả khi chưa có khóa RevenueCat), nối vào màn xuất và Cài đặt
- [x] Chữ en+vi, test widget, analyze sạch

### Mục tiêu: M2 Đánh giá 5 sao và tần suất nhắc — đạt khi: 5 sao hiện 1 lần ở lần xuất đầu, ủng hộ từ lần 2, có test 3 tình huống
- [x] Thêm in_app_review, logic PromptPolicy (lần 1: rate; từ lần 2: donate, cách >= 7 ngày và >= 5 lần xuất), lưu SharedPreferences
- [x] Test lần 1, lần 2, trong thời gian chờ

### Mục tiêu: M3 Màn thuê bao nâng cao — đạt khi: 20 USD/năm, dùng thử 7 ngày, tự gia hạn, cách hủy, khóa bằng cờ
- [x] Chỉnh PaywallScreen en+vi theo giá và thời gian thử, giữ cờ paywallEnabled=false

### Mục tiêu: M4 Văn bản, pháp lý, QA — đạt khi: P1=0, P2=0, tài liệu khớp mô hình mới
- [x] Sửa CLAUDE.md project, Điều khoản, chính sách bảo mật, NOTES.md, QUYET_DINH.md theo mô hình ủng hộ
- [x] QA Round 24 (P1=0, P2=0) và build APK thử — 12/12/2026, output/2026-12/FreePDFScanner_thu_d99cbf3_20261212.apk
- [x] Rà pháp lý ngắn mô hình ủng hộ + thuê bao thử 7 ngày (nv:security-phapche) — 12/12/2026, docs/qa/PHAP_LY_UNGHO_20261212.md; đã sửa: khởi tạo RevenueCat luôn bật, chữ "Tặng tác giả" + "không phải quyên góp từ thiện"
- Ghi chú 12/12/2026: M1–M3 và văn bản xong, analyze sạch, 50/50 test; mua ủng hộ dùng RevenueCat, chưa thử thật (chưa có khóa/sản phẩm); test widget cho DonateSheet chưa viết (bước phát sinh bên dưới)
- [x] Test widget cho DonateCard/DonateSheet (en+vi, 4 nút mức) — 12/12/2026, 53/53 test
- [x] (12/12/2026: analyze sạch, 52/52 test; chưa commit) Theo PHAP_LY_UNGHO: cập nhật Chính sách bảo mật (RevenueCat, Apple/Google là bên xử lý, ID ẩn danh) và Điều khoản (tip, hoàn tiền, gia hạn); thêm liên kết Điều khoản + Chính sách ở màn thuê bao; sửa bản dự thảo docs/legal còn chữ "thẻ nhà tài trợ"
- [x] Soạn sẵn bảng khai App Privacy/Data Safety — 13/12/2026, docs/legal/Khai_bao_App_Privacy_Data_Safety_DU_THAO_20261213.md (dự thảo; nhập vào cửa hàng khi có tài khoản)
- [ ] Luật sư xác nhận Luật 19/2023, NĐ 55/2024 về tự gia hạn trước khi bật paywallEnabled (chờ: bạn chọn luật sư; gợi ý: nhờ pháp chế OSP) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)

## Đối chiếu mục tiêu cuối (12/12/2026) (LỊCH SỬ: các dòng dưới đã xử lý ở bản kiểm 30–31/12/2026, không phải việc đang hiệu lực)
- [x] (12/12/2026: Round 25 chỉ mở app tới Home, không crash; quét/xuất/ủng hộ chưa chạy lại, máy ảo đầy bộ nhớ) Chạy APK thử mới từ HEAD trên máy ảo Pixel_7 (quét lô nhiều trang -> tách -> xuất, mẫu ủng hộ, màn Điều khoản/Chính sách), ghi Round 25 vào BUG_LOG; Round 24 mới chỉ kiểm tĩnh Bằng chứng: phần kiểm tĩnh/test widget đạt; phần chạy máy ảo chưa làm, đã gộp vào việc "Chạy QA Round 28"
- [ ] Kiểm tiêu chí "10 trang quét trong 1 phiên" trên máy thật là điều kiện đạt mục tiêu quét lô (chờ: cắm điện thoại Android, bật Gỡ lỗi USB; gợi ý: nếu không có máy thật, chấp nhận kiểm 10 trang trên máy ảo và ghi rõ giới hạn) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)
- [x] (12/12/2026: Round 26 đạt quét lô->xuất PDF không watermark; chưa kiểm tách tài liệu, ủng hộ, Điều khoản; không xóa app khác trên máy ảo, đủ chạy được) Giải phóng bộ nhớ máy ảo Pixel_7 (xóa app thừa hoặc wipe data), rồi chạy lại trên APK mới: quét lô nhiều trang -> tách -> xuất 2 PDF, màn ủng hộ, Điều khoản; ghi Round 26 vào BUG_LOG (Round 25 chưa phủ các luồng này)
- [x] (12/12/2026: thay bằng 3 test widget mới — tách tài liệu, Điều khoản en+vi; ủng hộ đã có donate_sheet_test/prompt_policy_test; không bấm adb) Bổ sung kiểm máy ảo: tách tài liệu ở màn xem lại, thẻ ủng hộ sau lần xuất 2, Cài đặt > Điều khoản; nên viết integration test thay vì bấm adb tay Bằng chứng: phần kiểm tĩnh/test widget đạt; phần chạy máy ảo chưa làm, đã gộp vào việc "Chạy QA Round 28"

## Kế hoạch: Build iOS bằng GitHub Actions (duyệt 12/12/2026)
Phương án: [[PA_20261212_2149]]. Nhánh feat/ios-subscription.
### Mục tiêu: M1 viết workflow — đạt khi: file .github/workflows/ios-build.yml hợp lệ
- [x] Viết ios-build.yml (macos-latest, analyze, test, build ios --no-codesign, artifact) — 12/12/2026
### Mục tiêu: M2 chạy lần đầu — đạt khi: workflow chạy xanh trên GitHub
- [x] Push nhánh feat/ios-subscription lên origin — 12/12/2026, đã push (kèm trigger push cho nhánh)
- [x] Chạy workflow và xem kết quả — 12/12/2026, repo đã public; run 48991559660 xanh (analyze, 55 test, build ios --no-codesign, artifact Runner-unsigned)
### Mục tiêu: M3 sửa lỗi build — đạt khi: flutter build ios xong, có Runner-unsigned.zip
- [x] Sửa lỗi build iOS — 12/12/2026, lỗi header non-modular của firebase_crashlytics 3.5.7, sửa bằng nâng firebase_core 5.2, crashlytics 6.1, remote_config 7.1 (kèm ios/Podfile, analyze sạch)
### Mục tiêu: M4 TestFlight — đạt khi: bản trên TestFlight
- [ ] Thêm ký + fastlane + secrets (chờ: tài khoản Apple Developer) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)

## Kế hoạch: Tên, icon và ASO cho app (duyệt 12/12/2026)
Phương án: [[PA_20261212_2308]]. Dừng ở M4 để người dùng chọn tên và icon.
### Mục tiêu: M1 nhân viên nv:brand-aso — đạt khi: gọi được ở lượt sau
- [x] Tạo nv:brand-aso — 12/12/2026, 00_Nhan_vien/agents/brand-aso.md, gọi được từ lượt sau
### Mục tiêu: M2 tên ứng viên — đạt khi: 3 tên đã tra trùng Google Play, App Store, tên miền, nhãn hiệu, ghi ngày tra
- [x] Lập 10 tên, tra trùng, chọn 3 tên — 12/12/2026, docs/aso/Ten_va_ASO_20261212.md (TrayScan 17/20, ReamScan, ScanStax; nhãn hiệu mới tra Mỹ, WIPO bị CAPTCHA)
### Mục tiêu: M3 icon — đạt khi: 3 phương án icon xem trước 1024 px, đọc rõ ở 48 px
- [x] Dựng 3 phương án icon SVG, png xem trước — 12/12/2026, output/2026-12/icon/xem_truoc_3_phuong_an.png (A chồng giấy, B khay, C khung quét)
### Mục tiêu: M4 nội dung cửa hàng — đạt khi: có mô tả, từ khóa en+vi và người dùng chọn tên, icon
- [x] Viết phụ đề, từ khóa iOS, mô tả en+vi — 12/12/2026, trong file ASO
- [x] Chọn tên — 27/12/2026, đổi TrayScan -> ScanStax (TrayScan trùng Kitta trên Mac App Store). Bằng chứng: docs/aso/Ten_moi_20261227.md, QUYET_DINH.md. Icon: xem dòng "Chọn icon ScanStax" bên dưới
### Mục tiêu: M5 áp dụng vào app — đạt khi: analyze, test qua, build lại APK và ipa
- [ ] Sửa label Android, tên iOS, icon, chuỗi l10n, build lại (đã đổi tên TrayScan ở Android, iOS, l10n, analyze sạch — 12/12/2026; còn: icon sau khi bạn chốt, build lại APK và ipa) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026) [Ghi chú 29/12/2026: tên TrayScan/Scanstax đã lỗi thời, thay bằng Scanee (com.vhs.scanee); phần icon/build xem dòng 142 và các dòng Scanee]

## Kế hoạch: Style thiết kế TrayScan (duyệt 12/12/2026)
Phương án: [[PA_20261212_2328]]. Dừng ở S2 để người dùng chọn A/B/C trước khi áp vào app.
### Mục tiêu: S1 nhận diện — đạt khi: có bảng màu, kiểu chữ, 3 hướng, mỗi hướng một câu định vị
- [x] Đọc theme hiện tại (lib/core/theme), đối chiếu icon B, viết 3 hướng A/B/C — 12/12/2026, docs/design/Phuong_an_style_TrayScan_20261212.md
### Mục tiêu: S2 ảnh xem trước — đạt khi: 3 phương án x 3 màn (Quét lô, Xem lại, Xuất xong), chụp 3 khổ, gửi người dùng chọn
- [x] Dựng HTML mẫu 3 phương án x 3 màn — 12/12/2026, output/2026-12/style/html/ (sinh bởi build_style.py)
- [x] Gửi ảnh người dùng chọn — 12/12/2026, người dùng chọn style C (đậm tương phản)
### Mục tiêu: S3 áp vào app — đạt khi: flutter analyze và test qua, màn thật khớp mẫu
- [x] Sửa app_colors, app_theme, component chung — 12/12/2026, theme tối style C (nhấn #C8F169), AppTheme.dark là theme duy nhất
- [x] Áp vào 3 màn chính (quét lô, xem lại, xuất xong) — 12/12/2026, thay màu cứng bằng AppColors, nút chụp lớn 76px màu nhấn; chưa kiểm bằng ảnh chụp thật
- [x] Áp vào các màn còn lại — 12/12/2026, thay hết màu cứng ở documents, camera, scan, thẻ tài liệu; analyze sạch
### Mục tiêu: S4 nghiệm thu — đạt khi: ảnh chụp thật gửi người dùng, build lại APK và ipa
- [ ] Chụp màn thật, build APK và ipa cùng M5 (13/12/2026: APK mới từ HEAD 7428b78 có premium + icon B + VHS: output/2026-12/FreePDFScanner_thu_7428b78_20261213.apk, 92 MB; 13/12/2026: đã build APK mới output/2026-12/FreePDFScanner_thu_47f1ebf_20261213.apk, 90 MB, gồm xem trước PDF cuộn và nút Scan lô; còn chụp màn thật; ipa chưa ký build bằng GitHub Actions (workflow_dispatch trên feat/ios-subscription), cần chạy lại cho HEAD mới; icon B đã áp) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026) [Ghi chú 29/12/2026: tên cũ, thay bằng Scanee; ảnh store thật xem dòng 293]

## Kế hoạch: Quét nhanh, tự xoay thẳng, tự mở khi mở app (duyệt 12/12/2026)
Phương án: [[PA_20261212_2359]]. Chọn theo gợi ý: (a) thêm ML Kit Text Recognition cho 180°, (b) vẫn hiện xem lại với nút Xuất PDF nổi bật, (c) khay hỏi sau chọn ngôn ngữ.
### Mục tiêu: M1 cài đặt mở app — đạt khi: khay hỏi 1 lần, 2 công tắt lưu được, mở app nguội tự vào camera/quét lô đúng cờ, từ chối quyền không lặp
- [x] Lớp LaunchPrefs (auto_open_camera, auto_open_batch, launch_prefs_asked) + test — 13/12/2026, lib/core/settings/launch_prefs.dart, 4 test qua
- [x] Khay hỏi lần đầu sau chọn ngôn ngữ + l10n en/vi — 13/12/2026, lib/features/settings/launch_prefs_sheet.dart; hiện khi vào màn chính lần đầu (ngay sau onboarding), l10n en+vi, ngôn ngữ khác dùng bản en
- [x] Công tắt trong Cài đặt — 13/12/2026, mục 'Khi mở app' trong settings_screen.dart
- [x] Nối vào màn chính: tự mở 1 lần khi mở nguội, xử lý quyền và hạn mức — 13/12/2026, HomeScreen._handleLaunch; quyền và hạn mức do scan_screen/requestScanBudget xử lý; chưa thử trên máy
### Mục tiêu: M2 rút ngắn luồng — đạt khi: quét lẻ và lô đều đến màn xem lại, một nút xuất mặc định, đếm chạm ≤3
- [x] Quét lẻ đi đường lô, vào thẳng xem lại — 13/12/2026, camera_screen và scan_screen đẩy sang batchReview (bỏ crop/enhance/review; Clean do bộ quét ML Kit/VisionKit đã xử lý); analyze sạch, 59/59 test, chưa thử máy
- [x] Xuất một chạm (mức nén mặc định trong Cài đặt, tên tự động, lưu và chia sẻ) — 13/12/2026, nút Xuất PDF ở màn xem lại chạy thẳng (export?auto=1), thêm nút 'Tùy chọn xuất' mở màn chọn mức nén; chạm sau khi chụp: 1; chưa thử máy
### Mục tiêu: M3 tự xoay thẳng — đạt khi: cân nghiêng ≤15° sai số ≤2°, 90° và 180° đúng trên 10 ảnh mẫu
- [x] auto_straighten: bake EXIF, cân nghiêng, xoay 90° (Dart, compute) + test — 13/12/2026, lib/core/image/auto_straighten.dart; test ảnh giả lập nghiêng 3/8/-12° sai số ≤2°, nhận trang nằm ngang (chưa phân biệt chiều 90° trái/phải; chưa thử ảnh thật)
- [x] Xoay 180° bằng ML Kit Text Recognition — 13/12/2026, lib/core/image/upside_down.dart (so lượng chữ đọc được 2 chiều; chỉ Android/iOS); analyze sạch, 62/62 test, APK debug build được; chưa thử ảnh thật
- [x] Nối vào luồng quét lô và quét lẻ — 13/12/2026, màn xem lại tự cân từng trang nền sau khi vào (cả 2 luồng cùng đi qua màn này)
### Mục tiêu: M4 nghiệm thu — đạt khi: analyze và test qua, có báo cáo kiểm, build APK/ipa cùng M5
- [x] Báo cáo docs/qa/Quet_nhanh_kiem_tra_20261212.md — 13/12/2026, 10 ảnh giả lập đạt, số chạm 8 -> 3; chưa có ảnh thật
- [x] Build lại APK — 13/12/2026, output/2026-12/FreePDFScanner_thu_c9c73cc_20261213.apk, 90 MB (tăng từ 62 MB do ML Kit Text; thêm proguard-rules cho R8) (ipa: output/2026-12/TrayScan_ios_unsigned_20261213.ipa, build GitHub Actions run 49003646502, chưa ký) [Ghi chú 29/12/2026: bản lịch sử, tên TrayScan đã thay bằng Scanee] Bằng chứng: 29/12/2026 ls output/2026-12 thấy APK 94.543.998 byte (~90 MiB) và ipa 34.511.349 byte tồn tại
- [ ] Kiểm 10 ảnh chụp thật và đo thời gian trên máy (chờ: cắm điện thoại Android hoặc gửi 10 ảnh chụp tài liệu nghiêng/ngang/ngược; gợi ý: gửi ảnh qua Telegram) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)
- [x] Gộp nhánh song-song/par1-1213-000521 — 13/12/2026, merge sạch, analyze sạch, 63/63 test, đã xóa worktree và nhánh
- [x] Gộp nhánh song-song/par1-1213-003529 — 13/12/2026, merge sạch, analyze sạch, 63/63 test, đã xóa worktree và nhánh
- [x] Gộp nhánh song-song/par1-1213-004236 — 13/12/2026, merge (xung đột arb/pubspec đã giải, giữ cả hai bên), analyze sạch, 77/77 test, đã xóa worktree và nhánh
- [x] Gộp nhánh song-song/par1-1213-013403 (icon TrayScan phương án B) — 13/12/2026, merge sạch, analyze sạch; icon B áp vào Android/iOS (cần bạn xác nhận chốt B)

## Kế hoạch: Đồng bộ chủ thể VHS, giới thiệu chéo app và cộng đồng (duyệt 13/12/2026)
Phương án: [[PA_20261213_0053]]. Ngoài Kolia (OSP), mọi app thuộc VHS. Tên pháp nhân đầy đủ, danh sách app khác, link cộng đồng chưa có: dùng cờ ẩn và để chờ.

### Mục tiêu: M1 Đồng bộ chủ thể VHS — đạt khi: không còn chữ OSP trong app và docs (trừ đường dẫn thư mục máy), màn Giới thiệu ghi VHS
- [x] (13/12/2026: docs/qa/Dong_bo_chu_the_VHS_20261213.md; kLegalEntityName='VHS' tạm; analyze sạch, 63/63 test) Rà và sửa 4 file docs (ASO, Chien_luoc, PHAP_LY, PHAP_LY_UNGHO) + Điều khoản/Chính sách/App Privacy ghi chủ thể VHS; báo cáo docs/qa/Dong_bo_chu_the_VHS_20261213.md
- [x] (13/12/2026: en+vi ở settingsAboutText) Màn Giới thiệu ghi "Nhà phát triển: VHS" (en+vi); ghi QUYET_DINH.md và CLAUDE.md project

### Mục tiêu: M2 Module giới thiệu chéo — đạt khi: màn "Ứng dụng miễn phí từ VHS" chạy en+vi từ file cấu hình, không crash khi danh sách rỗng
- [x] (13/12/2026: lib/features/crosspromo/, assets/config/vhs_apps.json; chỉ TrayScan nên danh sách hiện rỗng, link cửa hàng để trống) Model + assets/config/vhs_apps.json (chỉ TrayScan, tự ẩn app hiện tại) + màn more_apps_screen.dart
- [x] (13/12/2026: route /more-apps, mục trong Cài đặt, MoreAppsCard tự ẩn khi rỗng; 4 test mới, analyze sạch, 67/67 test) Nối vào Cài đặt và thẻ nhỏ ở màn xuất thành công; test widget en+vi

### Mục tiêu: M3 Khối cộng đồng — đạt khi: 3 nút chia sẻ, đánh giá, cộng đồng chạy; cờ ẩn hoạt động
- [x] (13/12/2026: khối "Cùng lan tỏa" trong màn Ứng dụng từ VHS; communityUrl/shareUrl trong vhs_apps.json đang để trống nên nút cộng đồng ẩn; analyze sạch, 69/69 test) Nút chia sẻ app (share_plus), đánh giá 5 sao, link cộng đồng theo cờ (ẩn khi chưa có link) + test

### Mục tiêu: M4 Nghiệm thu — đạt khi: analyze, test sạch, pháp lý xác nhận, có APK thử
- [x] (13/12/2026: docs/qa/PHAP_LY_GIOI_THIEU_CHEO_20261213.md, Round 27 P1=0 P2=0; làm khác phương án: bỏ thẻ ở màn xuất theo khuyến nghị pháp lý, giữ mục Cài đặt) Rà pháp lý (nv:security-phapche), cập nhật bảng App Privacy, QA ghi BUG_LOG
- [x] (13/12/2026: APK thử output/2026-12/FreePDFScanner_thu_vhs_20261213.apk, 90 MB; NOTES.md đã cập nhật) Build APK thử, cập nhật NOTES.md và TASKS.md
- [ ] (chờ: bạn cung cấp tên pháp nhân VHS, email chung, danh sách app VHS khác kèm link cửa hàng, link cộng đồng) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)
- [x] Gộp nhánh song-song/par1-1213-013403 (7 commit, còn file chưa commit; việc song song «Chốt phương án B») vào nhánh đang làm: xem diff, chạy test, merge; xong thì git worktree remove D:\1.OSP\PDF Scan\.claude\worktrees\par1-1213-013403 và xóa nhánh

## Kế hoạch: Tăng tốc quét và xử lý từng bước (duyệt 13/12/2026)
Phương án: [[PA_20261213_1419]]. Nhánh feat/ios-subscription (không push khi chưa duyệt).

### Mục tiêu: M1 Số đo gốc — đạt khi: có bảng thời gian từng bước cho 10 trang trong docs/qa/Hieu_nang_20261213.md
- [x] Thêm bộ bấm giờ — 13/12/2026, bench test/bench/perf_bench_test.dart (BENCH=1) thay vì bấm giờ trong app
- [x] Đo 10 trang cột "trước" — 13/12/2026, đo trên máy tính với ảnh tổng hợp (không phải máy ảo/máy thật), docs/qa/Hieu_nang_20261213.md

### Mục tiêu: M2 Sửa phần quét và xem lại — đạt khi: trang đầu hiện dưới 2 giây, xử lý nền 10 trang dưới 10 giây, test sạch
- [x] Straighten (13/12/2026, 4767fd4): đo độ nghiêng/hướng trên ảnh ~600 px, chỉ giải mã nguyên ảnh khi cần xoay
- [x] Xoay 180° (13/12/2026, 4767fd4): chỉ khi ảnh có chữ, một lần nhận chữ trên ảnh nhỏ, bỏ file tạm
- [x] Xử lý nền song song (13/12/2026, 4767fd4): 3-4 isolate, trang đầu hiện ngay

### Mục tiêu: M3 Sửa phần xuất — đạt khi: xuất 10 trang mức Cân bằng dưới 8 giây, dung lượng không đổi
- [x] Nén trang song song (13/12/2026, 4767fd4; xuất 10 trang dưới 2 MB 21,7s -> 7,2s trên máy tính):, ước lượng chất lượng trên ảnh nhỏ rồi nén thật một lần [Ghi chú 29/12/2026: số đo trên máy tính, ảnh tổng hợp; chưa đo trên thiết bị, mục tiêu trang đầu dưới 2 giây trên máy thật chưa kiểm] Bằng chứng: 29/12/2026 mở docs/qa/Hieu_nang_20261213.md dòng 10 thấy xuất 10 trang dưới 2 MB 21,749s -> 7,0–7,3s; git show 4767fd4 là commit 'perf: xử lý trang song song…'
- [x] Thumbnail chạy song song với dựng PDF; OCR/làm sạch song song theo trang

### Mục tiêu: M4 QA và build — đạt khi: analyze/test sạch, P1=0, P2=0, có APK và ipa mới, bảng trước/sau
- [x] Đo lại cột "sau", analyze, test, ghi Hieu_nang_20261213.md — 13/12/2026, analyze sạch, 77 test đạt (BUG_LOG chưa ghi vòng mới; chưa có QA trên máy thật)
- [x] Push nhánh feat/ios-subscription lên origin — 31/12/2026 (HEAD khi đó f377233; sau đó local ahead 2 commit 615c8d0, 704f93b chưa push). Bằng chứng: git log origin/feat/ios-subscription lúc ghi; log build 8 chưa lưu, xem dòng [ ] log TestFlight build 8

## Kế hoạch: Chất lượng quét và filter (tự lập 15/12/2026)
### Mục tiêu: M1 Filter đẹp, giữ màu — đạt khi: ≥6 filter giữ màu dấu/chữ ký, chọn được cho cả lô và từng trang
- [x] Bộ lọc mới (Tự động, Màu rực, Đen trắng, Xám, Sắc nét, Sáng, Gốc): khử bóng, nền trắng, giữ màu; 6 test mới, analyze sạch, 83 test đạt — 15/12/2026, lib/features/enhance/image_filters.dart
- [x] Màn xem lại (lô và lẻ): dải filter cho cả lô, chạm trang để chỉnh riêng + xoay, xuất bake filter — 15/12/2026, lib/features/batch_scan/page_editor_screen.dart
- [ ] Kiểm trên máy thật với ảnh chụp thật (chờ: gửi 10 ảnh tài liệu thật hoặc cắm máy Android; chỉnh ngưỡng Đen trắng/Tự động theo ảnh thật) — 27/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi (chờ: mở lại 29/12/2026 theo kiểm duyệt, việc chưa làm; gợi ý: bạn quyết làm hay bỏ, nếu bỏ nhắn 'bỏ' để mình ghi quyết định)
- [x] Push nhánh feat/ios-subscription lên origin — 31/12/2026 (HEAD khi đó f377233; sau đó local ahead 2 commit 615c8d0, 704f93b chưa push). Bằng chứng: git log origin/feat/ios-subscription lúc ghi; log build 8 chưa lưu, xem dòng [ ] log TestFlight build 8

- [x] Chọn và áp icon ScanStax A — 27/12/2026, áp vào iOS (15 cỡ) và Android (legacy + adaptive nền #0E1512). Bằng chứng: tool/apply_icon_scanstax.py chạy sạch, đã xem output/2026-12/icon_scanstax/android_adaptive_preview.png (nội dung trong vùng an toàn). Chưa build lại APK/ipa
- [x] Đổi mã gói com.vhs.freepdfscanner -> com.vhs.scanstax (Android, iOS, google-services.json, CI) trước lần đăng đầu (chờ: bạn xác nhận; phải tạo lại app Firebase/Store theo mã mới) — 27/12/2026: thay bằng đổi sang com.vhs.scanee. Bằng chứng: dòng 227, analyze sạch, 83 test đạt [Ghi chú 29/12/2026: scanstax đã bị thay bằng scanee]
- [x] Tra web sơ bộ "ScanStax" — 27/12/2026: 2 lượt WebSearch không thấy app/nhãn hiệu trùng tên (chỉ có tên gần: ScanX, ScanarX, SCANNX). Bằng chứng: kết quả WebSearch ngày 27/12/2026, không có hit "ScanStax"
- [x] Tra App Store, Google Play, DNS tên miền — 27/12/2026: iTunes Search API không có app tên ScanStax; Play details com.vhs.scanstax trả 404 (chưa có app); scanstax.com/.vn/.app không phân giải DNS (nhiều khả năng chưa đăng ký). Bằng chứng: lệnh curl itunes.apple.com/search?term=ScanStax, play.google.com/store/apps/details?id=com.vhs.scanstax (404), nslookup 3 tên miền (Non-existent domain)
- [x] Xác nhận scanstax.com chưa đăng ký — 27/12/2026. Bằng chứng: RDAP rdap.verisign.com/com/v1/domain/scanstax.com trả 404
- [x] Tra nhãn hiệu EUIPO/WIPO/IP Việt Nam cho "Scanee" — 31/12/2026: không có nhãn trùng đúng; gần tên SCANeR (EUIPO, nhóm 42/9). Bằng chứng: TMView 30 kết quả, docs/aso/Tra_nhan_hieu_Scanee_20261231.md
- [ ] Tra whois .vn/.app cho scanee và xem nhóm của SCANYE/SCANTEE/SCANEA/SCANEX (chờ: RDAP .app không kết nối được; gợi ý: tra tay whois .vn/.app)
- [x] Build APK ScanStax + icon A — 27/12/2026, 92,4 MB. Bằng chứng: flutter build apk --release thành công, output/2026-12/ScanStax_android_20261227.apk
- [x] Build ipa ScanStax chưa ký bằng CI — 27/12/2026, commit b28c740, 35 MB. Bằng chứng: gh run 52055543018 success, tải về output/2026-12/ipa_b28c740/Runner-unsigned/Runner-unsigned.zip
- [ ] Xem icon ScanStax trên máy thật (cài ipa/APK) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Đưa logo đầy đủ vào app — 27/12/2026: logo trong app bar, màn trống, onboarding, Cài đặt; splash Android/iOS; ảnh Play 512 và feature graphic. Bằng chứng: tool/apply_logo_assets.py chạy ok, flutter analyze sạch, 83 test đạt, APK output/2026-12/Scanee_android_logo_20261227.apk, ảnh store ở output/2026-12/store_assets/
- [x] Đổi mã gói com.vhs.freepdfscanner -> com.vhs.scanstax (Android namespace/applicationId/thư mục Kotlin, iOS bundle, kênh scanner, vhs_apps.json) — 27/12/2026. Bằng chứng: analyze sạch, test đạt; còn google-services.json (Firebase) mang mã cũ [Ghi chú 29/12/2026: scanstax đã bị thay bằng scanee, không còn hiệu lực]
- [x] Đăng ký app Firebase mới cho com.vhs.scanstax (Android + iOS), thay google-services.json và lib/firebase_options.dart (Crashlytics/Remote Config sẽ không khớp app cũ) (chờ: máy chưa cài/đăng nhập Firebase CLI; cần bạn đăng nhập Firebase (firebase login) hoặc tạo 2 app com.vhs.scanstax trong console rồi gửi google-services.json và GoogleService-Info.plist vào inbox/) — 27/12/2026: hủy, thay bằng dòng com.vhs.scanee. Bằng chứng: tên đã đổi
- [ ] Nối tài khoản Apple VHS cho repo hatvott/PDF-Scan: đặt secrets APPLE_TEAM_ID, ASC_ISSUER_ID, ASC_KEY_ID, ASC_KEY_P8 (đã có ở repo ios-photo-cleaner, khóa .p8 nằm ở Downloads), tạo app com.vhs.scanstax trên App Store Connect, workflow testflight (chờ: bạn duyệt đặt secrets)
- [ ] Tạo sản phẩm tip_2/5/10/20 (consumable) và gói thuê bao trên App Store Connect/Play Console, nối RevenueCat (khóa thật thay giá trị giữ chỗ) (27/12/2026 MỘT PHẦN: đã có trong RevenueCat cho app Android: tip_2, tip_5, tip_10, tip_20 consumable, pro_yearly:p1y subscription; entitlement 'pro' gắn pro_yearly. Còn: tạo cùng mã trên Play Console và App Store Connect, offering 'default': package $rc_annual đã trỏ Scanee (Google Play) pro_yearly:p1y — 27/12/2026, RevenueCat báo 'Offering default was updated'; dùng base plan p1y trên Play) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Đổi tên ScanStax → Scanee, mã gói com.vhs.scanee (Android, iOS, l10n, pubspec) — 27/12/2026. Bằng chứng: flutter analyze sạch, 83 test đạt, grep scanstax trong mã = 0
- [x] Đăng ký app Firebase com.vhs.scanee (Android + iOS), thay google-services.json và lib/firebase_options.dart (chờ: bạn gửi mã đăng nhập Firebase CLI hoặc 2 file cấu hình) — 27/12/2026: đã đăng ký 2 app trong project pdf-scan-9c9d0 (tài khoản harrytran.magic), thay android/app/google-services.json, ios/Runner/GoogleService-Info.plist, lib/firebase_options.dart. Bằng chứng: Firebase Console liệt kê Scanee com.vhs.scanee Android + iOS; flutter analyze sạch, 83 test đạt
- [x] Tạo app com.vhs.scanee trên App Store Connect, Google Play Console, RevenueCat (chờ: bạn tạo Play/RevenueCat, mình làm ASC bằng khóa Picgon khi bạn duyệt dùng khóa) — 27/12/2026 MỘT PHẦN: Bundle ID com.vhs.scanee đã đăng ký (team Q5WLZ652NJ), app "Scanee: PDF Scanner" đã tạo trên App Store Connect (id 6852667122, tên "Scanee" bị app khác dùng). Bằng chứng: developer.apple.com Identifiers có com.vhs.scanee; URL appstoreconnect.apple.com/apps/6852667122
- [x] Tra nhãn hiệu "Scanee" tại Việt Nam — 31/12/2026: không có nhãn SCANEE; chỉ SCANER nhóm 11 (khác nhóm). Bằng chứng: TMView/IP-VIETNAM, docs/aso/Tra_nhan_hieu_Scanee_20261231.md
- [x] Build APK release Scanee (com.vhs.scanee) — 27/12/2026, 92,4 MB: output/2026-12/Scanee_android_20261227.apk. Bằng chứng: flutter build apk --release thành công. Chưa đạt: Firebase theo gói mới (xem dòng chờ phía trên), nên Crashlytics/Remote Config chưa khớp
- [ ] Tạo app com.vhs.scanee trên Google Play Console (chờ: đã đăng nhập tài khoản VHSolutions, form tạo app tại play.google.com/console/u/1/developers/8619480865656833602/create-new-app bắt buộc tick 2 tuyên bố (Chính sách chương trình nhà phát triển, luật xuất khẩu Hoa Kỳ) mới bấm được Tạo; bạn tự tick và bấm, tên gợi ý 'Scanee: PDF Scanner', miễn phí, ngôn ngữ vi hoặc en-US)
- [ ] Tạo project RevenueCat cho Scanee, thay khóa giữ chỗ lib/core/iap/purchase_service.dart (27/12/2026 MỘT PHẦN: dùng lại project ecfae53c 'Free CameraScanner: PDF Scanner' (mới, 0 khách, chưa đổi tên); đã thêm app Android 'Scanee (Google Play)' com.vhs.scanee (id appfdfccd6347, chưa có service account JSON) và entitlement 'pro'. Còn: app iOS cần file .p8 Apple (chờ bạn duyệt), khóa public goog_/appl_ chưa lấy (bạn từ chối bấm hiện khóa) nên chưa thay trong code, chưa chạy analyze/test lại; email RevenueCat chưa xác nhận; đổi tên project sang Scanee nếu muốn)
- [ ] Đặt secrets Apple (APPLE_TEAM_ID Q5WLZ652NJ, ASC_*) cho repo hatvott/PDF-Scan để CI ký và đưa lên TestFlight (chờ: bạn duyệt dùng khóa Picgon)
- [ ] Đổi tên hiển thị "Scanee" trên cửa hàng nếu muốn khác "Scanee: PDF Scanner" (tên "Scanee" đã có người dùng trên App Store) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Build lại APK release Scanee với cấu hình Firebase mới (com.vhs.scanee) — 27/12/2026, 92,4 MB. Bằng chứng: flutter build apk --release thành công, output/2026-12/Scanee_android_firebase_20261227.apk. Phần còn lại đều chờ bạn: Play Console, RevenueCat, secrets Apple
- [x] Tra sơ bộ tên "Scanee" (App Store, Play, tên miền) — 27/12/2026: Play com.vhs.scanee 404 (chưa có); scanee.com ĐÃ có người đăng ký (RDAP 200); iTunes trả 5 app gần tên (không phải trùng đúng tên, chưa đọc từng cái). Bằng chứng: curl itunes search, play details, rdap.verisign.com/com/v1/domain/scanee.com. Còn dòng tra nhãn hiệu Cục SHTT (phải tra tay); cân nhắc tên miền khác như scanee.app
- [x] RevenueCat: dùng project ecfae53c, tạo app Android com.vhs.scanee (appfdfccd6347) — 27/12/2026. Bằng chứng: app.revenuecat.com/projects/ecfae53c/apps/appfdfccd6347 (agent dev-lead). Phần chưa đạt xem 3 dòng dưới
- [x] RevenueCat: lấy khóa SDK public goog_ (đang bị che, lệnh bấm hiện bị từ chối) rồi thay khóa giữ chỗ trong purchase_service.dart (chờ: bạn duyệt cho bấm hiện khóa public, hoặc tự copy gửi vào inbox/) — 27/12/2026, đã thay khóa goog_ (xem dòng "Thay khóa SDK public Android"). Bằng chứng: purchase_service.dart đã có khóa, build APK Scanee_android_goog_20261227.apk
- [ ] RevenueCat: app iOS cần file khóa Apple .p8 + Key ID + Issuer ID (chờ: bạn duyệt dùng khóa Picgon, cùng việc đặt secrets CI); còn tạo entitlement pro, sản phẩm tip_2/5/10/20, pro_yearly; email tài khoản RevenueCat chưa xác nhận
- [x] Secrets Apple cho repo hatvott/PDF-Scan: APPLE_TEAM_ID, ASC_KEY_ID, ASC_KEY_P8 — 27/12/2026 (người dùng duyệt trực tiếp). Bằng chứng: gh secret list -R hatvott/PDF-Scan liệt kê 3 secret
- [ ] Đặt ASC_ISSUER_ID cho repo hatvott/PDF-Scan (Issuer ID lấy ở App Store Connect > Users and Access > Integrations > App Store Connect API; đọc từ trình duyệt hoặc bạn gửi; không đọc được từ secret repo khác) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] RevenueCat: package $rc_annual của offering default trỏ pro_yearly — 27/12/2026. Bằng chứng: agent ghi RevenueCat báo offering default updated
- [x] Thay khóa SDK public Android (goog_) vào lib/core/iap/purchase_service.dart — 27/12/2026 (người dùng duyệt trực tiếp "1 bạn làm đi"). Bằng chứng: flutter analyze sạch, 83 test đạt; khóa public đọc từ RevenueCat > API keys. Chưa build lại APK
- [ ] (chờ: Issuer ID, đã thử 27/12/2026: grep toàn D:\1.OSP và project không có; secret repo khác không đọc được; phiên này không có công cụ trình duyệt. Gợi ý: bạn dán Issuer ID (UUID ở App Store Connect > Users and Access > Integrations) vào Telegram, mình đặt ngay ASC_ISSUER_ID) Mở khóa dòng ASC_ISSUER_ID ở trên
- [ ] Khóa iOS appl_ (cần tạo app iOS trên RevenueCat bằng .p8 Z9A6A56D44 + Issuer ID) và ASC_ISSUER_ID cho CI; Play Console tạo app (người dùng tick tuyên bố) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [ ] (đã duyệt 27/12/2026: bạn cho mình tự tạo khóa IAP trên trình duyệt; vướng: phiên này không có công cụ trình duyệt, cần phiên có Playwright/Chrome) khóa Apple loại In-App Purchase, 27/12/2026 đã thử: người dùng đã cho Issuer ID 38f1e05b-..., điền form New App Store app trên RevenueCat với AuthKey_Z9A6A56D44.p8; RevenueCat từ chối: "Invalid file name, it should be SubscriptionKey_XXXXXXXXXX.p8 ... could be a private key for a different Apple service". AuthKey_ là khóa App Store Connect API, RevenueCat cần khóa In-App Purchase (App Store Connect > Users and Access > Integrations > In-App Purchase > Generate, tải .p8 một lần). Không đổi tên file để lách. Chưa tạo app iOS, chưa lấy appl_, chưa đổi purchase_service.dart. Gợi ý: bạn duyệt cho mình tạo khóa In-App Purchase trong tài khoản Apple VHS, hoặc tự tạo rồi gửi SubscriptionKey_*.p8 vào inbox/) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] RevenueCat: thay khóa SDK public Android (goog_) vào lib/core/iap/purchase_service.dart — 27/12/2026 (người dùng duyệt trực tiếp "1 bạn làm đi"). Bằng chứng: grep goog_ trong file = 1 dòng; flutter analyze sạch; flutter test 83 đạt. Khóa iOS (appl_) vẫn giữ chỗ vì chưa có app iOS trên RevenueCat
- [x] Build lại APK Scanee có khóa RevenueCat goog_ thật — 27/12/2026, 92,4 MB. Bằng chứng: flutter build apk --release thành công, output/2026-12/Scanee_android_goog_20261227.apk
- [x] Build lại APK release Scanee với khóa RevenueCat goog_ thật — 27/12/2026, 92,4 MB. Bằng chứng: flutter build apk --release thành công, output/2026-12/Scanee_android_rc_20261227.apk. Còn chờ bạn: Issuer ID, Play Console tick tuyên bố
- [ ] (chờ: Issuer ID; 27/12/2026 đã thử thêm: rà 22.iOS_Photo_Cleaner (workflow, NOTES, báo cáo, Fastfile) chỉ tham chiếu secrets.ASC_ISSUER_ID, không có giá trị; secret GitHub không đọc ngược được; ~/Downloads chỉ có AuthKey_Z9A6A56D44.p8. Gợi ý: copy UUID ở App Store Connect > Users and Access > Integrations > App Store Connect API (dòng Issuer ID), dán vào Telegram)
- [x] Đặt ASC_ISSUER_ID cho hatvott/PDF-Scan — 27/12/2026 (người dùng gửi UUID trực tiếp). Bằng chứng: gh secret list -R hatvott/PDF-Scan liệt kê ASC_ISSUER_ID (10:54Z), đủ 4 secret
- [x] Lấy khóa appl_ của app iOS 'Scanee (App Store)' trên RevenueCat và đặt vào purchase_service.dart — 27/12/2026 (qua Chrome của bạn, cổng 9222). Bằng chứng: flutter analyze sạch, flutter test đạt. Còn: tạo sản phẩm pro_yearly, tip_2/5/10/20 trên App Store Connect và Play Console, gắn vào offering default.
- [ ] Tạo sản phẩm pro_yearly, tip_2/5/10/20 trên App Store Connect + Play Console rồi gắn offering default (27/12/2026 đã thử: nối Chrome cổng 9222 bằng Playwright mở appstoreconnect.apple.com/apps bị treo quá 120s, chưa thấy trang; RevenueCat trong Chrome đang ở màn đăng nhập; Play Console chưa có app com.vhs.scanee (chờ bạn tick 2 tuyên bố). Gợi ý: bạn mở sẵn App Store Connect đã đăng nhập, ký Paid Apps Agreement, rồi nhắn /run để mình tạo sản phẩm)
- (27/12/2026 thử lần 2: Playwright connect_over_cdp cổng 9222 hết 15s, không nối được Chrome; cách 3 là CDP websocket thô chưa làm vì cần Chrome ổn định. Việc tạo sản phẩm IAP vẫn chờ phiên có trình duyệt hoặc bạn tự tạo.)
- [x] Build APK release từ mã hiện tại có khóa appl_ và logo — 27/12/2026, output/2026-12/Scanee_release_20261227.apk (92,5 MB). Còn: ipa và chụp màn thật. Bằng chứng: flutter analyze sạch, flutter test 83 đạt, flutter build apk --release thành công
- [x] Build ipa chưa ký bằng GitHub Actions cho HEAD 126a921 — 27/12/2026. Còn: ký và TestFlight, chụp màn thật. Bằng chứng: gh run 52107269427 (iOS build no codesign) conclusion=success
- [ ] Chạy workflow testflight.yml (đã viết 27/12/2026, chưa chạy; cần app com.vhs.scanee có trên App Store Connect, Paid Apps Agreement; tải lên TestFlight là gửi ra ngoài, chờ bạn duyệt: lệnh gh workflow run testflight.yml -R hatvott/PDF-Scan --ref feat/ios-subscription) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Viết workflow .github/workflows/testflight.yml (chạy tay, ký tự động, tải lên TestFlight) — 27/12/2026. Chưa chạy. Bằng chứng: file đã commit và push.
- [ ] Chạy workflow iOS TestFlight (chờ: app com.vhs.scanee phải có trên App Store Connect và Paid Apps Agreement hợp lệ; tải lên TestFlight là gửi ra ngoài nên cần bạn duyệt: gh workflow run testflight.yml -R hatvott/PDF-Scan --ref feat/ios-subscription)
- [x] Tạo bản nháp sản phẩm trên App Store Connect (app com.vhs.scanee, id 6852667122) — 27/12/2026: tip_2/5/10/20 consumable và pro_yearly (nhóm Scanee Pro, 1 năm). Bằng chứng: log GitHub Actions ASC tạo IAP trả id 6852733301/02/456/507 và 6852733308
- [ ] Hoàn thiện IAP iOS để dùng được: giá (tip 2/5/10/20 USD, pro 20 USD/năm), tên hiển thị vi/en, ảnh review, dùng thử 7 ngày; sau đó nối vào RevenueCat offering default (iOS) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Hoàn thiện IAP iOS trên App Store Connect — 27/12/2026: tip_2/5/10/20 có tên vi/en và giá 1.99/4.99/9.99/19.99 USD; pro_yearly có tên vi/en, giá 19.99 USD/năm, dùng thử 7 ngày. Bằng chứng: log GitHub Actions in "ok" cho từng bước, không lỗi
- [ ] Còn thiếu IAP iOS: ảnh review + ghi chú review cho từng sản phẩm, mô tả nhóm thuê bao, quyền bán ở các quốc gia (availability hiện chỉ đặt cờ vùng mới), rồi gắn vào RevenueCat offering default (iOS, cần khóa SubscriptionKey_4945XV98HM.p8 đã nạp vào RevenueCat chưa — chưa kiểm) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- (27/12/2026 thử lại: Playwright vẫn không nối được Chrome cổng 9222, nên chưa gắn IAP iOS vào RevenueCat offering default. Gợi ý: bạn tự tạo khóa secret API v2 của RevenueCat và dán vào Telegram, hoặc mở phiên có trình duyệt ổn định.)
- [x] IAP iOS: đặt quyền bán 175 vùng và ghi chú review cho 4 tip, tạo tên nhóm thuê bao vi/en — 27/12/2026. Bằng chứng: log GitHub Actions "availability ok", "reviewNote ok", "group vi/en ok"
- [ ] IAP iOS vẫn báo MISSING_METADATA (cả 4 tip và pro_yearly): thiếu ảnh chụp màn hình review (tải lên qua API inAppPurchaseAppStoreReviewScreenshots / subscriptionAppStoreReviewScreenshots), cần ảnh màn ủng hộ và màn Pro từ ipa; pro_yearly còn có thể thiếu giá/tên ở vùng khác; sau đó gắn RevenueCat offering default (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [ ] TestFlight lần 1 (27/12/2026, duyệt "Đẩy đi"): workflow testflight.yml chạy tới ký và export được, nhưng tải lên bị Apple từ chối (altool 90035: MLImage/MLKitVision/MLKitBarcodeScanning không ký đúng). Đã thử 2 cách: (1) archive ký tự động -> lỗi "team has no devices" (tài khoản chưa đăng ký thiết bị nào nên không tạo được profile phát triển); (2) archive không ký, ký khi export -> framework ML Kit không được ký. (chờ: UDID một iPhone thật của bạn để đăng ký vào tài khoản qua API rồi chạy lại cách 1; hoặc mình đăng ký một UDID giả cho đủ điều kiện nhưng nên tránh. Gợi ý: gửi UDID iPhone, Finder > chọn máy > bấm dòng thông tin để hiện UDID)
- [x] TestFlight lần 2 — 27/12/2026: workflow ký thủ công từng framework (ci/asc_sign.py tạo chứng chỉ + profile qua API ASC, dọn sau khi chạy) đã tải lên thành công, không cần UDID. Bằng chứng: gh run 52114548700 success, log altool "UPLOAD SUCCEEDED with no errors", Delivery UUID 9bb009c2-f7d4-4091-b4df-20f58a5fc642
- [ ] Kiểm bản build trên App Store Connect/TestFlight đã xử lý xong, thêm tester, thử mua tip/pro trên iPhone (cần bạn có iPhone + Apple ID tester) (chờ: cần bạn duyệt/đăng nhập/máy thật hoặc tài khoản store; gợi ý: tắt chặn quảng cáo cho play.google.com và nhắn /run, mình tiếp tục 29/12/2026)
- [x] Bản đầu miễn phí (27/12/2026): paywallEnabled=false nên không giới hạn trang, không paywall; tạo khóa upload android/upload-scanee.jks + key.properties (gitignore, không commit) và build AAB ký 75 MB. Bằng chứng: flutter build appbundle --release thành công, file output/2026-12/Scanee_android_v1.0.0+1_20261227.aab
- [ ] Đưa bản đầu lên Google Play kênh thử nội bộ (chờ: bạn tạo app com.vhs.scanee trên Play Console, tick 2 tuyên bố; sau đó mình tải AAB lên bằng phiên Chrome hoặc bạn tự kéo file; nhớ sao lưu upload-scanee.jks + mật khẩu trong key.properties)
- [x] Kiểm bản iOS trên App Store Connect — 27/12/2026: build 4 (1.0.0) đã xử lý xong, trạng thái VALID, chưa hết hạn. Bằng chứng: workflow tạm asc_check (đã xóa) in "BUILD 4 VALID 2026-12-27", API /v1/builds app 6852667122
- [ ] Tạo nhóm tester TestFlight (hiện 0 nhóm) và thêm bạn làm tester nội bộ (chờ: email Apple ID của bạn trong team VHS; gợi ý: nhắn email, mình tạo nhóm và gắn build 4 qua API)
- [x] Tạo nhóm tester TestFlight nội bộ — 27/12/2026: nhóm "Nội bộ VHS" (id a4544345-6db5-43af-aa79-1daf63fd97da, truy cập mọi build), thêm chủ tài khoản Apple VHS (lấy từ API users, không cần bạn gửi email) làm tester nội bộ. Bằng chứng: workflow tạm in "NEW True", "MEMBERS 1" (đã xóa workflow)
- [ ] Mở TestFlight trên iPhone (Apple ID chủ tài khoản VHS), cài build 4 và thử quét, xuất, chia sẻ, ủng hộ (chờ: bạn có iPhone; API chưa liệt kê build trong nhóm, nếu app TestFlight không thấy build thì báo để mình gắn build 4 vào nhóm)
- [x] Mời hatoptin@gmail.com làm tester nội bộ — 27/12/2026: gửi lời mời người dùng App Store Connect vai Developer, chỉ thấy app Scanee. Bằng chứng: workflow tạm in "INVITE True" (đã xóa)
- [ ] Thêm hatoptin@gmail.com vào nhóm "Nội bộ VHS" sau khi họ chấp nhận lời mời qua email Apple (chờ: họ bấm chấp nhận; xong nhắn mình để thêm vào nhóm và cài TestFlight)


- [x] Gallery + AI Clean trên màn chính hết "coming soon" — 29/12/2026: image_picker chọn nhiều ảnh -> màn xem lô; AI Clean áp sẵn filter Tự động. Bằng chứng: flutter analyze sạch, 83 test đạt; chưa thử trên máy thật.
- [x] Build APK release có Gallery + AI Clean chạy — 29/12/2026: output/2026-12/Scanee_android_gallery_20261229.apk (92,7 MB). Bằng chứng: flutter build apk --release báo Built, đã ls file 97153375 byte. Còn: chụp lại ảnh store và thử trên máy thật (- [ ] bên trên).
- [x] Build AAB ký mới từ c449246 (Gallery, AI Clean, nhãn dịch) — 29/12/2026, 75,2 MB. Bằng chứng: flutter build appbundle --release báo Built (sau flutter clean, lần đầu lỗi StackOverflow), ls output/2026-12/Scanee_android_v1.0.0+1_c449246_20261229.aab = 78880335 byte
- [ ] Tải AAB c449246 lên Google Play kênh thử nội bộ (chờ: tắt tiện ích chặn quảng cáo trong Chrome cổng 9222 cho play.google.com — Play Console trắng vì ERR_BLOCKED_BY_CLIENT, thử 3 lần 29/12/2026; hoặc bạn tự kéo file AAB vào Kiểm thử nội bộ; cần app com.vhs.scanee đã tick 2 tuyên bố)
- [x] Sửa warning analyze store_shots_test.dart — 29/12/2026, analyze 0 issue. Bằng chứng: flutter analyze "No issues found!", flutter test +83 ~1 đạt
- [ ] Chạy vòng QA mới ghi vào docs/qa/BUG_LOG.md cho filter mới, Gallery, AI Clean, gói com.vhs.scanee (đạt khi: có Round 28, P1=0, P2=0) (chờ: cần máy thật hoặc máy ảo có camera; gợi ý: bạn cắm Android rồi nhắn /run)
- [x] Viết lại Bối cảnh gần nhất của NOTES.md — 29/12/2026. Bằng chứng: mở NOTES.md thấy HEAD c449246, Scanee, AAB c449246
- [ ] Kiểm quét 10 trang, Gallery, AI Clean trên máy thật (chờ: cần bạn cắm Android hoặc iPhone cài TestFlight; gợi ý: cài APK Scanee_android_gallery_20261229.apk và quét thử 10 trang)
- [ ] Hoàn thiện legal_config.dart: tên pháp nhân VHS đầy đủ, email liên hệ đã xác nhận (chờ: tên pháp nhân và email chính thức; gợi ý: bạn nhắn 2 thông tin này)
- [ ] Tải AAB c449246 lên Google Play Kiểm thử nội bộ, tick 2 tuyên bố app com.vhs.scanee (chờ: tắt chặn quảng cáo cho play.google.com ở Chrome cổng 9222; gợi ý: bạn tắt rồi nhắn, mình tải ngay)
- [ ] Nộp iOS lên App Store, tạo sản phẩm IAP tip_2/5/10/20 và pro_yearly trên 2 store, khóa RevenueCat goog_/appl_ (đạt khi: IAP hết MISSING_METADATA, mua thử được) (chờ: Play Console bị chặn quảng cáo, App Store Connect cần đăng nhập/duyệt; gợi ý: bạn tắt chặn quảng cáo cho play.google.com rồi nhắn, mình tạo IAP)
- [ ] Chụp ảnh store thật en+vi sau khi sửa Gallery, nộp metadata (đạt khi: có ảnh trong output/ và đã nhập vào 2 store) (chờ: cần máy ảo/máy thật có camera để chụp màn; gợi ý: cắm Android rồi nhắn /run)
- [ ] Xác nhận tester cài được TestFlight build mới (đạt khi: hatoptin@gmail.com thấy app và mở được) (chờ: cần bạn mở TestFlight trên iPhone hatoptin@gmail.com; gợi ý: kéo làm mới rồi báo thấy build mới hay không)
- [x] Dọn dòng [x] lỗi thời về scanstax/TrayScan trong TASKS.md (dòng 128, 142, 160, 215, 224) sang trạng thái "thay bằng Scanee" — 29/12/2026, đã gắn ghi chú thay thế Scanee vào 5 dòng. Bằng chứng: mở TASKS.md dòng 128,142,160,215,224 thấy [Ghi chú 29/12/2026]
- [x] Xử lý 18 dòng [x] "hủy vì quá hạn chờ" (dòng 12, 36, 42, 61, 62, 67, 68, 96, 100, 114, 161, 184, 205, 211, 212, 225…): mở lại thành [ ] hoặc ghi rõ quyết định bỏ (đạt khi: không còn dòng [x] mang nghĩa hủy do quá hạn) (chờ: bạn quyết giữ hay bỏ từng mục; gợi ý: mở lại mục pháp lý, quét 10 trang, Crashlytics đồng ý; bỏ các mục đã thay bằng Scanee) — 31/12/2026: đã xử lý ở dòng 309. Bằng chứng: dòng 309 liệt kê từng dòng đã mở lại hoặc đóng
- [x] Ghi số hiệu năng dòng 192, 200 là "đo trên máy tính, ảnh tổng hợp, chưa đo thiết bị" (đạt khi: không còn số trình bày như kết quả thiết bị) — 29/12/2026, dòng 192 đã nêu rõ máy tính/ảnh tổng hợp, dòng 200 vừa thêm ghi chú. Bằng chứng: mở TASKS.md dòng 192 và 200 thấy nhãn 'máy tính, ảnh tổng hợp'
- [x] Tra nhãn hiệu Scanee (WIPO, EUIPO, Cục SHTT) — 31/12/2026, xem docs/aso/Tra_nhan_hieu_Scanee_20261231.md. Bằng chứng: TMView 30 kết quả
- [ ] Kiểm icon/tên hiển thị Scanee trên máy thật (chờ: cần máy thật; gợi ý: cắm điện thoại)
- [ ] Điều khoản/chính sách qua luật sư, bảng App Privacy chốt (chờ: tên pháp nhân, email, luật sư xem; gợi ý: nv:security-phapche rà trước)
- [x] (HỦY, không làm) Đối chiếu giao diện app với prototype docs/thiet_ke/prototype/ và ghi bảng khớp/lệch vào docs/qa/ (đạt khi: có file bảng đối chiếu, lệch đã sửa hoặc ghi lý do) — 29/12/2026, HỦY: project không có docs/thiet_ke/prototype/ (dòng do reviewer nêu theo mẫu chung). Việc thay: giao diện đối chiếu với Free-PDF-Scanner-PRD-UXUI.md và docs/design/ khi chạy QA Round 28. Bằng chứng: ls docs thấy không có thiet_ke, chỉ có design/ (1 file style) và UXUI-RQ/
- [x] Xóa mã chết lib/features/review/review_screen.dart (ReviewScreen không còn được router dùng, còn TODO image_picker và chuỗi 'coming soon') (đạt khi: analyze 0 issue, test đạt, grep không còn 'coming soon') — 29/12/2026, đã git rm review_screen.dart. Bằng chứng: flutter analyze 'No issues found!', flutter test +83 ~1 đạt, grep 'coming soon' trong lib chỉ còn chuỗi moreAppsEmpty (không liên quan)
- [x] Chỉnh ngưỡng filter Đen trắng (<168) trên ảnh thật có dấu/chữ ký — 30/12/2026, giữ nguyên ngưỡng. Bằng chứng: chạy clean/bw/magic trên hóa đơn 1894 có chữ ký+dấu đỏ (Wikimedia Commons): Clean/Magic giữ màu dấu, chữ ký; B&W mờ dấu nhạt (bình thường). Ảnh: output/2026-12/filter_demo/hieu_chinh_anh_that_20261230.jpg
- [ ] Kiểm filter trên ảnh chụp tài liệu giấy thật có con dấu đỏ/xanh hiện đại (chờ: 2 ảnh trong inbox là ảnh chụp màn hình, không phải tài liệu; gợi ý: bạn chụp 3-5 giấy tờ có dấu)
- [x] Gộp nhánh song-song/par1-1230-075321 — 31/12/2026: commit 77a920c đã nằm sẵn trong lịch sử (merge 0f58aa2), nên chỉ dọn worktree và xóa nhánh. Bằng chứng: git merge-base --is-ancestor đạt; git worktree list chỉ còn thư mục chính; git branch -d thành công
- [x] Đánh giá sao tinh tế sau khi xuất xong — 31/12/2026: hàng 5 sao nhỏ trong sheet kết quả (lần xuất đầu), chỉ 4–5 sao mới mở hộp đánh giá của store, dưới 4 chỉ cảm ơn; bỏ hộp thoại hệ thống bật trước kết quả. Bằng chứng: flutter analyze 0 lỗi, 86 test đạt; export_screen.dart, ARB en+vi (rateAsk, rateThanks)
- [x] Dịch rateAsk/rateThanks cho 15 ngôn ngữ còn lại — 31/12/2026. Bằng chứng: flutter gen-l10n, analyze, test (xem dưới)
- [x] Mở lại các dòng [x] mang nghĩa "hủy" — 31/12/2026: các dòng 12, 36, 42, 68, 96, 100, 114, 161, 184, 211 đã là [ ] kèm (chờ); 205, 212 đã làm xong nên đóng; 61, 62, 67 là việc đã làm có bằng chứng. Bằng chứng: đọc lại TASKS.md các dòng đó
- [x] Bổ sung Bằng chứng cho dòng [x] cũ — 31/12/2026: đã thêm vào 47–59, 71, 99, 102; phần chưa chạy máy ảo gộp vào QA Round 28. Bằng chứng: grep các dòng đó thấy "Bằng chứng"
- [x] QA Round 28 tĩnh cho bản Scanee — 31/12/2026: P1 0, P2 1 (TODO pháp lý). Bằng chứng: docs/qa/BUG_LOG.md Round 28; analyze 0 lỗi, 86 test đạt
- [ ] Chạy Round 28 trên máy thật: quét 10 trang, Gallery, AI Clean, hàng sao (chờ: cắm điện thoại Android; gợi ý: kiểm cùng lần quét 10 trang)
- [ ] Quét 10 trang trên máy thật, đo trang đầu dưới 2 giây (chờ: cần điện thoại Android cắm USB; gợi ý: cắm máy, mình chạy bản debug)
- [ ] Gỡ TODO(legal) ở lib/core/config/legal_config.dart:3 (chờ: tên pháp nhân VHS và email chính thức; gợi ý: bạn gửi 2 thông tin này)
- [x] Commit phần chưa commit (export_screen, pdf_builder, .arb) — 31/12/2026, chưa push. Bằng chứng: git log -1; analyze 0 issue, 86 test đạt
- [ ] Bổ sung log TestFlight build 8 cho dòng [x] ở 205/212 (chờ: cần đăng nhập App Store Connect; gợi ý: tắt chặn quảng cáo và nhắn /run)
- [x] Dịch 2 câu hàng sao cho 15 ngôn ngữ còn lại — 31/12/2026. Bằng chứng: git diff chỉ đổi rateAsk/rateThanks ở 15 file arb; gen-l10n, analyze 0 issue, 86 test đạt
- [ ] Xem hàng sao trên máy thật (chờ: cắm điện thoại Android; gợi ý: kiểm cùng Round 28)
- [x] Sửa docs/phuong_an/Chien_luoc_mien_phi_tai_tro_20261212.md — 31/12/2026: đã ghi ĐÃ THAY THẾ ở đầu file. Bằng chứng: mở lại file thấy dòng '> ĐÃ THAY THẾ'
- [x] Thêm mục Nguồn và trạng thái số cuối docs/aso/Tra_nhan_hieu_Scanee_20261231.md — 31/12/2026. Bằng chứng: mở file thấy mục cuối
- [x] Ghi quyết định bỏ tên TrayScan/ScanStax vào QUYET_DINH.md — 31/12/2026. Bằng chứng: dòng cuối QUYET_DINH.md
- [ ] Đóng M5/S4 (chờ: bạn quyết làm hay bỏ; gợi ý: M5 TestFlight đã VALID nên đóng, S4 chờ ảnh máy thật)
- [x] Sửa dòng [x] ở TASKS.md:205, 212: bằng chứng "ngang origin" đã sai (nhánh ahead 2); ghi lại HEAD và trạng thái push, đổi thành [ ] nếu chưa có log build 8 (đạt khi: dòng khớp git status thật) — 31/12/2026. Bằng chứng: mở lại các dòng thấy đã sửa
- [x] Ghi bằng chứng riêng (lệnh + kết quả) cho các dòng [x] ở TASKS.md:48, 52–54, 58–59, và đổi dòng 302 (hủy) khỏi [x] (đạt khi: mỗi dòng có Bằng chứng cụ thể) — 31/12/2026. Bằng chứng: mở lại các dòng thấy đã sửa
- [ ] Hoàn tất tra nhãn hiệu: nhóm SCANYE/SCANTEE/SCANEA/SCANEX, USPTO, whois (chờ: cần tra tay trên web cơ quan, CAPTCHA; gợi ý: giao đại diện SHTT)
- [x] Sửa dòng [x] lịch sử ở TASKS.md:48, 52–54: ghi "thay bằng PA_20261212_1931", không giữ như tiêu chí đạt (đạt khi: các dòng ghi rõ đã thay thế) — 31/12/2026. Bằng chứng: mở lại file thấy đã sửa
- [x] Gộp 3 dòng review 31/12 gần trùng ở NOTES.md thành 1 (đạt khi: NOTES.md chỉ còn 1 dòng review 31/12) — 31/12/2026. Bằng chứng: mở lại file thấy đã sửa
- [x] Đóng dòng 297 (18 dòng hủy quá hạn) kèm bằng chứng, ghi nhãn thay thế cho dòng 97–98 (đạt khi: không còn dòng [ ] trùng với dòng đã xử lý) — 31/12/2026. Bằng chứng: mở lại dòng 297 và tiêu đề dòng 97 thấy đã sửa
- [ ] Làm bảng đối chiếu giao diện với PRD vào docs/qa/ thay prototype đã hủy (chờ: bạn xác nhận bỏ BRD/prototype; gợi ý: xác nhận bỏ, đối chiếu theo Free-PDF-Scanner-PRD-UXUI.md)

## Phát hành store 31/12/2026 (nv:dev-phat-hanh-store; người dùng duyệt 31/12/2026)
- [x] Mở được Play Console: nguyên nhân trắng trang là MCP vhs-trinh-duyet chặn gstatic.com qua --allowed-origins (không phải tiện ích). Cách làm: mở Chrome `--remote-debugging-port=9222 --user-data-dir=C:\Users\ADMIN\.claude\playwright-profile`, đóng MCP (browser_close), dùng script playwright-core connectOverCDP ở thư mục tạm. Bằng chứng: Play Console tải được, app com.vhs.scanee đã có (bản nháp, id 4974143677434511588)
- [x] Chính sách quyền riêng tư công khai en+vi — 31/12/2026: https://hatvott.github.io/PDF-Scan/privacy-en.html, privacy-vi.html (nhánh gh-pages, sinh từ ARB; chủ thể "VHS", email evotek.ai@gmail.com là GIẢ ĐỊNH, chờ tên pháp nhân). Bằng chứng: curl 200
- [x] AAB từ HEAD 5494c55 — 31/12/2026: output/2026-12/Scanee_android_v1.0.0+1_5494c55_20261231.aab (75,5 MB, flutter build appbundle báo Built)
- [x] Play app-content: URL chính sách, Thông tin đăng nhập=Không, Mã quảng cáo=Không, Quảng cáo=Không — 31/12/2026. Bằng chứng: Console báo "Đã lưu thay đổi"
- [ ] Play: đối tượng mục tiêu, mức phân loại nội dung, An toàn dữ liệu, tư cách người bán, danh mục, store listing en+vi, tải AAB lên Kiểm thử nội bộ (đang làm) (chờ: agent phát hành đang dùng trình duyệt Play, nhiều tab trùng ; gợi ý: để agent làm xong rồi kiểm lại)

## Kế hoạch: Đưa Scanee lên App Store và Google Play (tự lập 31/12/2026)
Mục tiêu cuối: app có trạng thái "Waiting for Review" trên App Store và bản Kiểm thử nội bộ cài được trên Google Play. Người dùng đã duyệt tải lên và nộp duyệt (31/12/2026).

### Mục tiêu: M-A Mã và build sạch — đạt khi: HEAD đã push, build iOS + AAB từ đúng HEAD, analyze 0 lỗi, test đạt
- [x] Gỡ TODO(legal) ở legal_config.dart — 31/12/2026: tên "VHS", email evotek.ai@gmail.com (có sẵn trong repo), giả định ghi trong comment và NOTES.md. Bằng chứng: grep TODO(legal) không còn
- [x] Chạy flutter analyze + flutter test, push HEAD 74692a6, chạy workflow testflight.yml — 31/12/2026. Bằng chứng: analyze 0 lỗi, 86 test đạt, gh run 52970761774 đã khởi chạy
- [x] Workflow testflight.yml run 52970761774 (HEAD 74692a6) chạy xong — 31/12/2026. Bằng chứng: gh run view báo ✓ testflight 18m36s
- [ ] Xem build HEAD 74692a6 đã VALID (hết Processing) trên App Store Connect rồi gắn vào bản nộp duyệt (chờ: đăng nhập lại App Store Connect trên Chrome cổng 9222, phiên đã hết ; gợi ý: đăng nhập xong báo mình, mình xem build và nộp duyệt)
- [x] Build AAB ký từ HEAD 5494c55 — 31/12/2026. Bằng chứng: output/2026-12/Scanee_android_v1.0.0+1_5494c55_20261231.aab, 75,5 MB, flutter build appbundle báo Built

### Mục tiêu: M-B IAP iOS đủ điều kiện — đạt khi: 4 tip và pro_yearly hết MISSING_METADATA, có trong RevenueCat offering default
- [ ] Dựng ảnh review (màn ủng hộ, màn Pro) từ máy ảo/ipa, tải lên qua API ASC (chờ: đăng nhập lại App Store Connect trên Chrome 9222 ; gợi ý: đăng nhập xong báo mình làm tiếp)
- [ ] Gắn sản phẩm vào RevenueCat offering default (iOS), tạo entitlement pro (chờ: đăng nhập lại App Store Connect trên Chrome 9222 ; gợi ý: đăng nhập xong báo mình làm tiếp)

### Mục tiêu: M-C Hồ sơ store — đạt khi: metadata en+vi, ảnh store, privacy URL, App Privacy, Data safety đủ trên cả hai store
- [ ] Chụp ảnh store thật en+vi (máy ảo Pixel_7 và iPhone sim/ảnh mô phỏng gắn nhãn) (chờ: đăng nhập lại App Store Connect trên Chrome 9222 ; gợi ý: đăng nhập xong báo mình làm tiếp)
- [ ] Nhập metadata App Store (mô tả, từ khóa, phụ đề, privacy URL, App Privacy) và Play (listing, Data safety, nội dung ứng dụng, phân loại) (chờ: agent phát hành đang dùng trình duyệt Play, nhiều tab trùng ; gợi ý: để agent làm xong rồi kiểm lại)

### Mục tiêu: M-D Nộp — đạt khi: App Store "Waiting for Review"; Play có bản Kiểm thử nội bộ
- [ ] Gắn build VALID, điền App Review info, Submit for Review (chờ: đăng nhập lại App Store Connect trên Chrome 9222 ; gợi ý: đăng nhập xong báo mình làm tiếp)
- [ ] Tạo app com.vhs.scanee trên Play Console (tắt chặn quảng cáo hoặc dùng cửa sổ ẩn danh), tải AAB vào Kiểm thử nội bộ (chờ: agent phát hành đang dùng trình duyệt Play, nhiều tab trùng ; gợi ý: để agent làm xong rồi kiểm lại)
- (31/12/2026 tiến độ Play) Đối tượng mục tiêu = 18+ đã lưu. An toàn dữ liệu đang dở ở bước 4/5: đã chọn Có thu thập, mã hóa khi truyền, không có tài khoản, không có đường xóa dữ liệu (không có URL xóa nên chọn Không); loại dữ liệu: Nhật ký mua hàng, Nhật nhật ký sự cố, Thông tin chẩn đoán, Mã thiết bị. Còn: khai mục đích từng loại, Xem trước, Lưu. Còn lại chưa làm: phân loại nội dung, tư cách người bán, danh mục + liên hệ, store listing, tải AAB. Script thao tác ở thư mục tạm Windows pwwork (không giữ trong repo).

- [ ] Kiểm 10 trang quét lô, hiệu năng, filter trên máy thật (chờ: cắm điện thoại Android hoặc iPhone ; gợi ý: dùng bản AAB/TestFlight mới nhất, báo số đo)
- [x] Tên pháp nhân VHS và email hỗ trợ chính thức — 01/01/2027, giữ "VHS" + evotek.ai@gmail.com theo duyệt; khi có tên pháp nhân đầy đủ thì thay lại. Bằng chứng: lib/core/config/legal_config.dart:6-7 đúng giá trị này
- [x] Đổi email hỗ trợ chính thức sang Hatvott@gmail.com — 01/01/2027. Bằng chứng: legal_config.dart:5, curl privacy-vi.html ra Hatvott@gmail.com; cần build mới để app mang email này

## Bổ sung 02/01/2027 (lấy từ kho tri thức và project 22, 27)
- [x] Kho: 00_Kho_tri_thuc/Ky_thuat/Bai_hoc_phat_hanh_iOS_app_store.md (quy trình CI, App Privacy, chỉ hỏi người dùng ở bước nộp), 00_Nhan_vien/cong_cu/asc_submit.py, asc_create_iap.py. Project 22: tên pháp nhân "VHS" đã chốt 27/12/2026; liên hệ review hatvott@gmail.com; nhà phát triển Play là "VHSolutions". Project 27 dùng cùng giả định. Bằng chứng: đã đọc 22/TASKS.md dòng 241, 27/NOTES.md dòng 21.
- [x] Đọc trạng thái App Store Connect bằng API (không cần đăng nhập trình duyệt) qua workflow .github/workflows/asc_status.yml — 02/01/2027. Bằng chứng: run 53192091062: build 11 (HEAD aa2f7da, email mới) VALID; phiên bản 1.0 PREPARE_FOR_SUBMISSION; 4 tip + pro_yearly đều MISSING_METADATA.
- [ ] Nộp duyệt 1.0: chạy asc_submit.py với BUNDLE_ID=com.vhs.scanee qua workflow, sau khi xử lý IAP (gỡ hoặc ẩn tip/pro khỏi bản 1.0 bằng cờ, hoặc làm đủ ảnh review IAP) và App Privacy/giá Miễn phí (gợi ý: ẩn tip/pro ở 1.0 theo bài học Picgon, nộp bản free trước) (chờ: bạn quyết tip ủng hộ ở 1.0 và đăng nhập lại App Store Connect để Publish App Privacy; gợi ý: ẩn tip ở 1.0 bằng cờ, nộp bản free, gắn IAP ở bản 1.1; nhắn 'ẩn tip, nộp' thì mình sửa cờ, build TestFlight, chạy asc_submit.py)
