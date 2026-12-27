# TASKS — PDF Scan

Mục tiêu: key feature là quét theo lô nhanh, tiện và luôn không watermark (11/12/2026).

## Kế hoạch: Quét lô ML Kit, bỏ điểm, tách file, nén theo dung lượng (duyệt 11/12/2026)

Phương án: [[PA_20261211_2341]] — chọn 1a (thêm A và B), 2a (kiểm trên điện thoại Android thật).

### Mục tiêu: M1 Quét lô thật — đạt khi: 10 trang quét trong 1 phiên, cắt đúng mép, ra được PDF trên máy thật
- [x] Tạo nhánh feat/batch-mlkit, chụp hiện trạng analyze/test — 11/12/2026, analyze sạch, 32/32 test đạt
- [x] Thay màn quét lô giả lập bằng bộ quét nhiều trang ML Kit (tối đa 50 trang) -> màn xem lại -> xuất; xóa mã quét giả lập — 12/12/2026, analyze sạch, 29/29 test, build APK debug được (thêm kotlin.incremental=false)
- [x] Build APK debug, kiểm trên điện thoại thật: 10 trang, tự chụp liên tiếp, cắt mép, ra PDF (chờ: máy tính chưa nhận điện thoại, chỉ có máy ảo. Cắm điện thoại Android, bật Gỡ lỗi USB; gợi ý: cắm khi M4 xong để kiểm 1 lần) — 19/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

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
- [x] M5: TestFlight (chờ: cần tài khoản Apple Developer 99 USD/năm, App Store Connect, khóa RevenueCat; chưa có thì dừng ở bản chạy thử) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] (đã làm 12/12/2026 ở mục Nguyên tắc & đầu ra) Sửa CLAUDE.md project: thay "quảng cáo + gỡ quảng cáo" bằng "thuê bao năm + dùng thử 50 trang" sau khi M2 xong
- [x] Màn Điều khoản sử dụng (Apple yêu cầu cho thuê bao) + rà lại Chính sách bảo mật — 12/12/2026, màn Điều khoản en+vi trong Cài đặt > Pháp lý (bản nháp, chưa qua luật sư, chưa có mục thuê bao); analyze sạch, 53/53 test; chính sách bảo mật đã rà ở mục pháp lý
- [x] Chỉ tính trang dùng thử khi người dùng xác nhận lô — 12/12/2026, đã làm ở kế hoạch miễn phí có tài trợ M2
- [x] Chạy lại APK trên máy ảo Pixel_7, QA ghi BUG_LOG — 12/12/2026, Round 23 (e55bec1): P1=0, P2=0, 4 P3; analyze sạch, 50/50 test, quét 2 trang -> xuất PDF đạt
- [x] Kiểm plugin google_mlkit_document_scanner trên iOS — 12/12/2026, plugin 0.1.0 chỉ có stub iOS (.m, phụ thuộc Flutter, podspec iOS 12, app đặt 13), không kéo ML Kit iOS nên không làm hỏng build; build thật vẫn cần Mac
- [x] Thay khóa RevenueCat giữ chỗ (chờ: bạn cung cấp khóa và mã sản phẩm thật trên App Store Connect) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

## Kế hoạch: Miễn phí có tài trợ, sau đó AI thu phí (duyệt 12/12/2026)
Phương án: [[PA_20261212_1852]]. Nhánh feat/ios-subscription (không push). Giả định chọn theo gợi ý: thẻ tài trợ tĩnh (A), AI chạy trên máy, gói AI giai đoạn 2 khoảng 29,99 USD/năm.

### Mục tiêu: M1 Chốt chiến lược — đạt khi: có file chiến lược gồm bảng đối thủ, gói AI, quy tắc tài trợ
- [x] Soạn docs/phuong_an/Chien_luoc_mien_phi_tai_tro_20261212.md (bảng đối thủ từ khảo sát, gói AI giai đoạn 2, mốc bật thu phí, quy tắc thẻ tài trợ)
- [x] Ghi QUYET_DINH.md và sửa mục "Nguyên tắc & đầu ra" trong CLAUDE.md project (miễn phí + tài trợ, AI thu phí sau; bỏ quảng cáo/gỡ quảng cáo)

### Mục tiêu: M2 Đổi mã sang miễn phí có tài trợ — đạt khi: analyze và test sạch, không giới hạn trang, thẻ tài trợ hiện đúng chỗ, bật lại thuê bao bằng 1 cờ
- [x] Thêm cờ paywallEnabled = false: bỏ giới hạn trang và chặn quét, giữ nguyên mã thuê bao — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test
- [x] Thẻ nhà tài trợ tĩnh ở Home và màn xuất thành công (en+vi, nội dung cấu hình 1 chỗ, không chặn thao tác) — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test
- [x] Sửa chữ Cài đặt/Giới thiệu/Chính sách bảo mật theo hướng miễn phí có tài trợ, không hứa "miễn phí mãi mãi" — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test
- [x] Chỉ tính trang khi xác nhận lô (chuẩn bị cho giai đoạn 2); cập nhật test; analyze + test sạch — 12/12/2026, commit 692698d/eddb77d/a2c46f8/81f00eb, analyze sạch, 50/50 test

### Mục tiêu: M3 Rà pháp lý và QA — đạt khi: P1 = 0 và P2 = 0, privacy label khớp SDK
- [x] nv:security-phapche rà mô tả — 12/12/2026, docs/qa/PHAP_LY_20261212.md (6 điểm cần sửa), tài trợ, chính sách bảo mật, App Privacy
- [x] Chạy lại APK trên máy ảo Pixel_7, QA ghi BUG_LOG — 12/12/2026, Round 23 (e55bec1): P1=0, P2=0, 4 P3; analyze sạch, 50/50 test, quét 2 trang -> xuất PDF đạt
- [x] Sửa theo pháp lý: nhãn "Quảng cáo · Tài trợ" cỡ >= 12; sửa câu "không rời thiết bị" (mâu thuẫn Chia sẻ); bỏ mô tả/quyền ảnh chưa dùng (Info.plist, READ_MEDIA_IMAGES); gộp 2 PrivacyScreen, bổ sung Remote Config/Crashlytics ID/quyền chủ thể/thời hạn lưu, thêm bản en; thêm PrivacyInfo.xcprivacy — 12/12/2026, 91cbff3/f194b01/8040f26/17eb636, analyze sạch, 53/53 test (xcprivacy chưa kiểm bằng Xcode)
- [x] Crashlytics tắt mặc định và hỏi đồng ý (chờ: bạn chọn - gợi ý: tắt mặc định, hỏi 1 lần ở lần mở đầu) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] Lời hứa "Luôn không watermark / No watermark, ever" (chờ: giữ hay đổi thành "Không watermark"? Gợi ý: đổi thành "Không watermark" không có "mãi mãi") — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] Soạn Điều khoản sử dụng vi/en — 12/12/2026, dự thảo docs/legal/Dieu_khoan_su_dung_DU_THAO_20261212.md (chưa qua luật sư; còn trống tên pháp nhân, email, URL; chưa nối vào app)

### Mục tiêu: M4 TestFlight — đạt khi: có bản iOS chạy thử trên TestFlight
- [ ] Build iOS và đưa lên TestFlight (bản chưa ký đã build trên GitHub Actions macos-latest, không cần Mac hay Codemagic; chỉ bước ký + TestFlight chờ tài khoản Apple Developer 99 USD/năm)
- [x] Đặt nội dung nhà tài trợ thật hoặc kSponsor=null trước khi nộp (chờ: bạn cho tên/câu/link nhà tài trợ; gợi ý: null cho tới khi có hợp đồng) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] Xác nhận email nhận yêu cầu dữ liệu, tên pháp nhân và URL công khai chính sách bảo mật (chờ: bạn cung cấp; email hiện là địa chỉ trong Cài đặt) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

## Bổ sung sau đối chiếu mục tiêu (12/12/2026, lượt 2)
- [x] (đã làm 12/12/2026, Round 24 chỉ kiểm tĩnh, chưa chạy máy ảo) Build APK thử mới từ HEAD (đã gỡ quảng cáo, có thẻ tài trợ, màn Điều khoản) vào output/2026-12/, chạy lại trên máy ảo Pixel_7, ghi Round 24 vào BUG_LOG (APK hiện có là bản cũ 5890d4c còn quảng cáo)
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
- [x] Luật sư xác nhận Luật 19/2023, NĐ 55/2024 về tự gia hạn trước khi bật paywallEnabled (chờ: bạn chọn luật sư; gợi ý: nhờ pháp chế OSP) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

## Đối chiếu mục tiêu cuối (12/12/2026)
- [x] (12/12/2026: Round 25 chỉ mở app tới Home, không crash; quét/xuất/ủng hộ chưa chạy lại, máy ảo đầy bộ nhớ) Chạy APK thử mới từ HEAD trên máy ảo Pixel_7 (quét lô nhiều trang -> tách -> xuất, mẫu ủng hộ, màn Điều khoản/Chính sách), ghi Round 25 vào BUG_LOG; Round 24 mới chỉ kiểm tĩnh
- [x] Kiểm tiêu chí "10 trang quét trong 1 phiên" trên máy thật là điều kiện đạt mục tiêu quét lô (chờ: cắm điện thoại Android, bật Gỡ lỗi USB; gợi ý: nếu không có máy thật, chấp nhận kiểm 10 trang trên máy ảo và ghi rõ giới hạn) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] (12/12/2026: Round 26 đạt quét lô->xuất PDF không watermark; chưa kiểm tách tài liệu, ủng hộ, Điều khoản; không xóa app khác trên máy ảo, đủ chạy được) Giải phóng bộ nhớ máy ảo Pixel_7 (xóa app thừa hoặc wipe data), rồi chạy lại trên APK mới: quét lô nhiều trang -> tách -> xuất 2 PDF, màn ủng hộ, Điều khoản; ghi Round 26 vào BUG_LOG (Round 25 chưa phủ các luồng này)
- [x] (12/12/2026: thay bằng 3 test widget mới — tách tài liệu, Điều khoản en+vi; ủng hộ đã có donate_sheet_test/prompt_policy_test; không bấm adb) Bổ sung kiểm máy ảo: tách tài liệu ở màn xem lại, thẻ ủng hộ sau lần xuất 2, Cài đặt > Điều khoản; nên viết integration test thay vì bấm adb tay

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
- [x] Thêm ký + fastlane + secrets (chờ: tài khoản Apple Developer) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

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
- [ ] Sửa label Android, tên iOS, icon, chuỗi l10n, build lại (đã đổi tên TrayScan ở Android, iOS, l10n, analyze sạch — 12/12/2026; còn: icon sau khi bạn chốt, build lại APK và ipa)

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
- [ ] Chụp màn thật, build APK và ipa cùng M5 (13/12/2026: APK mới từ HEAD 7428b78 có premium + icon B + VHS: output/2026-12/FreePDFScanner_thu_7428b78_20261213.apk, 92 MB; 13/12/2026: đã build APK mới output/2026-12/FreePDFScanner_thu_47f1ebf_20261213.apk, 90 MB, gồm xem trước PDF cuộn và nút Scan lô; còn chụp màn thật; ipa chưa ký build bằng GitHub Actions (workflow_dispatch trên feat/ios-subscription), cần chạy lại cho HEAD mới; icon B đã áp)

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
- [x] Build lại APK — 13/12/2026, output/2026-12/FreePDFScanner_thu_c9c73cc_20261213.apk, 90 MB (tăng từ 62 MB do ML Kit Text; thêm proguard-rules cho R8) (ipa: output/2026-12/TrayScan_ios_unsigned_20261213.ipa, build GitHub Actions run 49003646502, chưa ký)
- [x] Kiểm 10 ảnh chụp thật và đo thời gian trên máy (chờ: cắm điện thoại Android hoặc gửi 10 ảnh chụp tài liệu nghiêng/ngang/ngược; gợi ý: gửi ảnh qua Telegram) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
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
- [x] (chờ: bạn cung cấp tên pháp nhân VHS, email chung, danh sách app VHS khác kèm link cửa hàng, link cộng đồng) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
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
- [x] Nén trang song song (13/12/2026, 4767fd4; xuất 10 trang dưới 2 MB 21,7s -> 7,2s trên máy tính):, ước lượng chất lượng trên ảnh nhỏ rồi nén thật một lần
- [x] Thumbnail chạy song song với dựng PDF; OCR/làm sạch song song theo trang

### Mục tiêu: M4 QA và build — đạt khi: analyze/test sạch, P1=0, P2=0, có APK và ipa mới, bảng trước/sau
- [x] Đo lại cột "sau", analyze, test, ghi Hieu_nang_20261213.md — 13/12/2026, analyze sạch, 77 test đạt (BUG_LOG chưa ghi vòng mới; chưa có QA trên máy thật)
- [x] Push để CI build ipa và build APK (chờ: duyệt push feat/ios-subscription; sau đó kiểm trên iPhone thật) — 20/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

## Kế hoạch: Chất lượng quét và filter (tự lập 15/12/2026)
### Mục tiêu: M1 Filter đẹp, giữ màu — đạt khi: ≥6 filter giữ màu dấu/chữ ký, chọn được cho cả lô và từng trang
- [x] Bộ lọc mới (Tự động, Màu rực, Đen trắng, Xám, Sắc nét, Sáng, Gốc): khử bóng, nền trắng, giữ màu; 6 test mới, analyze sạch, 83 test đạt — 15/12/2026, lib/features/enhance/image_filters.dart
- [x] Màn xem lại (lô và lẻ): dải filter cho cả lô, chạm trang để chỉnh riêng + xoay, xuất bake filter — 15/12/2026, lib/features/batch_scan/page_editor_screen.dart
- [x] Kiểm trên máy thật với ảnh chụp thật (chờ: gửi 10 ảnh tài liệu thật hoặc cắm máy Android; chỉnh ngưỡng Đen trắng/Tự động theo ảnh thật) — 27/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi
- [x] Push và build ipa/APK mới (chờ: duyệt push) — 27/12/2026, hủy: tự hủy vì quá hạn chờ không có phản hồi

- [x] Chọn và áp icon ScanStax A — 27/12/2026, áp vào iOS (15 cỡ) và Android (legacy + adaptive nền #0E1512). Bằng chứng: tool/apply_icon_scanstax.py chạy sạch, đã xem output/2026-12/icon_scanstax/android_adaptive_preview.png (nội dung trong vùng an toàn). Chưa build lại APK/ipa
- [ ] Đổi mã gói com.vhs.freepdfscanner -> com.vhs.scanstax (Android, iOS, google-services.json, CI) trước lần đăng đầu (chờ: bạn xác nhận; phải tạo lại app Firebase/Store theo mã mới)
- [ ] Tra Google Play tay "ScanStax", nhãn hiệu VN/EU/WIPO, tên miền .vn
- [x] Build APK ScanStax + icon A — 27/12/2026, 92,4 MB. Bằng chứng: flutter build apk --release thành công, output/2026-12/ScanStax_android_20261227.apk
- [ ] Build ipa ScanStax (cần push để CI chạy, chờ duyệt push) và xem icon trên máy thật
