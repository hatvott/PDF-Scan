// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'PDF Scanner';

  @override
  String get scan => 'Scan';

  @override
  String get scanSingle => 'Scan đơn';

  @override
  String get scanBatch => 'Scan lô';

  @override
  String get importGallery => 'Nhập từ thư viện';

  @override
  String get aiClean => 'AI làm sạch';

  @override
  String get recentDocs => 'Tài liệu gần đây';

  @override
  String get noDocuments => 'Scan tài liệu đầu tiên của bạn';

  @override
  String get exportSuccess => 'PDF xuất thành công!';

  @override
  String get noWatermark => 'Không có watermark';

  @override
  String get cropImage => 'Chỉnh ảnh';

  @override
  String cropImagePage(int current, int total) {
    return 'Chỉnh ảnh ($current/$total)';
  }

  @override
  String get done => 'Xong';

  @override
  String get next => 'Tiếp';

  @override
  String get addPage => 'Thêm trang';

  @override
  String pageN(int n) {
    return 'Trang $n';
  }

  @override
  String get cropRotateLeft => 'Xoay trái';

  @override
  String get cropRotateRight => 'Xoay phải';

  @override
  String get onboardingSlide1Title => 'Scan siêu nhanh';

  @override
  String get onboardingSlide1Body =>
      'Camera tự nhận dạng tài liệu, chụp 1 chạm là xong.';

  @override
  String get onboardingSlide2Title => 'Làm đẹp ngay lập tức';

  @override
  String get onboardingSlide2Body =>
      'AI tự động làm sắc nét, lọc màu, cho ra PDF hoàn hảo.';

  @override
  String get onboardingSlide3Title => 'Không watermark';

  @override
  String get onboardingSlide3Body =>
      'Miễn phí. Không watermark trên mọi file. Tài liệu luôn nằm trên máy bạn.';

  @override
  String get getStarted => 'Bắt đầu';

  @override
  String get skip => 'Bỏ qua';

  @override
  String get selectLanguage => 'Chọn ngôn ngữ';

  @override
  String get searchLanguage => 'Tìm ngôn ngữ...';

  @override
  String get continueButton => 'Tiếp tục';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsQuality => 'Chất lượng PDF';

  @override
  String get settingsQualityCompact => 'Nhỏ gọn';

  @override
  String get settingsQualityBalanced => 'Cân bằng';

  @override
  String get settingsQualityBest => 'Cao nhất';

  @override
  String get settingsPreferences => 'Tùy chọn';

  @override
  String get settingsPremiumSection => 'Premium';

  @override
  String get settingsLegal => 'Pháp lý';

  @override
  String get settingsSupport => 'Hỗ trợ';

  @override
  String get settingsSubscription => 'Gói thuê bao';

  @override
  String get settingsSubscriptionDesc => 'Gói năm · quét không giới hạn';

  @override
  String get paywallTitle => 'Gói nâng cao';

  @override
  String paywallTrialStatus(int used, int total) {
    return 'Đã dùng $used/$total trang miễn phí';
  }

  @override
  String paywallTrialExhausted(int total) {
    return 'Bạn đã dùng hết $total trang miễn phí. Tài liệu đã lưu vẫn xem và chia sẻ được.';
  }

  @override
  String get paywallFeatureUnlimited => 'Công cụ AI nâng cao ngay trên máy';

  @override
  String get paywallFeatureNoWatermark => 'Không watermark';

  @override
  String get paywallFeatureOnDevice => 'Tài liệu luôn nằm trên máy bạn';

  @override
  String paywallPriceYear(String price) {
    return '$price mỗi năm';
  }

  @override
  String paywallSubscribe(String price) {
    return 'Dùng thử 7 ngày miễn phí, sau đó $price / năm';
  }

  @override
  String get paywallTerms =>
      'Dùng thử miễn phí 7 ngày, sau đó là gói thuê bao năm (khoảng 20 USD mỗi năm; giá chính xác do cửa hàng hiển thị) tính vào tài khoản App Store hoặc Google Play của bạn. Gói tự động gia hạn mỗi năm với cùng mức giá, trừ khi bạn hủy ít nhất 24 giờ trước khi hết dùng thử hoặc kỳ hiện tại. Bạn có thể quản lý hoặc hủy bất cứ lúc nào trong cài đặt tài khoản của cửa hàng.';

  @override
  String get paywallRestore => 'Khôi phục giao dịch';

  @override
  String get paywallRestored => 'Đã khôi phục gói thuê bao.';

  @override
  String get paywallRestoreNone =>
      'Không tìm thấy gói thuê bao đang hiệu lực cho tài khoản này.';

  @override
  String get paywallPriceUnavailable =>
      'Chưa lấy được giá. Kiểm tra kết nối rồi thử lại.';

  @override
  String get paywallRetry => 'Thử lại';

  @override
  String get paywallPurchaseFailed =>
      'Giao dịch chưa hoàn tất. Vui lòng thử lại.';

  @override
  String get paywallActive => 'Gói thuê bao năm của bạn đang hiệu lực.';

  @override
  String get paywallPrivacy => 'Chính sách bảo mật';

  @override
  String get paywallTermsLink => 'Điều khoản sử dụng';

  @override
  String get settingsPrivacyPolicy => 'Chính sách bảo mật';

  @override
  String get settingsContactSupport => 'Liên hệ hỗ trợ';

  @override
  String get settingsEmailCopied => 'Đã sao chép email';

  @override
  String settingsVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get document => 'Tài liệu';

  @override
  String get documentNotFound => 'Không tìm thấy tài liệu';

  @override
  String get deleteDocTitle => 'Xóa tài liệu?';

  @override
  String deleteDocBody(String name) {
    return 'Xóa \"$name\" vĩnh viễn.';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get delete => 'Xóa';

  @override
  String batchScanPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return '$_temp0';
  }

  @override
  String get batchReviewTitle => 'Xem lại trang';

  @override
  String get exportOptions => 'Tùy chọn xuất';

  @override
  String batchExportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
    );
    return 'Xuất PDF ($_temp0)';
  }

  @override
  String get aiCleanTitle => 'AI Làm sạch';

  @override
  String get aiCleanProcessing => 'Đang xử lý...';

  @override
  String get aiCleanUseButton => 'Dùng';

  @override
  String get aiCleanHint => 'Giữ để xem ảnh gốc · Thả để xem kết quả';

  @override
  String get exportPdf => 'Xuất PDF';

  @override
  String get exportShare => 'Chia sẻ';

  @override
  String get exportSave => 'Lưu vào thiết bị';

  @override
  String get minOnePage => 'Phải có ít nhất 1 trang';

  @override
  String get scanFailed => 'Quét không thành công. Vui lòng thử lại.';

  @override
  String discardBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bỏ $count trang đã quét?',
    );
    return '$_temp0';
  }

  @override
  String get discard => 'Bỏ';

  @override
  String get exportQualitySection => 'Chất lượng';

  @override
  String get exportSummarySection => 'Tóm tắt';

  @override
  String get exportPagesLabel => 'Số trang';

  @override
  String get exportEstimatedSize => 'Dung lượng ước tính';

  @override
  String get exportSaveAndShare => 'Lưu & Chia sẻ';

  @override
  String get exportBuilding => 'Đang tạo PDF…';

  @override
  String get exportFailed => 'Xuất thất bại. Vui lòng thử lại.';

  @override
  String get presetBest => 'Chất lượng cao nhất';

  @override
  String get presetBalanced => 'Cân bằng';

  @override
  String get presetSmall => 'File nhỏ';

  @override
  String get presetEmail => 'Cỡ gửi email';

  @override
  String presetTotalCaption(String size) {
    return '~$size tổng';
  }

  @override
  String get splitHere => 'Tách tại đây';

  @override
  String get splitNewFile => 'File mới bắt đầu từ đây';

  @override
  String exportFiles(int count) {
    return 'Xuất $count file PDF';
  }

  @override
  String pdfFileCount(int count) {
    return '$count file PDF';
  }

  @override
  String get presetUnder2mb => 'Dưới 2 MB';

  @override
  String get presetUnder5mb => 'Dưới 5 MB';

  @override
  String get presetCapCaption => 'Giới hạn cho mỗi file';

  @override
  String get sizeLimitMissed =>
      'Quá nhiều trang để đạt giới hạn dung lượng. Hãy tách thành nhiều file.';

  @override
  String get settingsAbout => 'Giới thiệu';

  @override
  String get settingsAboutText =>
      'Scanee miễn phí các tính năng cơ bản: mọi PDF xuất ra không có watermark, tài liệu ở lại trên máy bạn. Nếu app hữu ích, bạn có thể ủng hộ tác giả, không bắt buộc. Sau này có thể có gói nâng cao với công cụ AI chạy trên máy; chúng tôi sẽ báo trong app trước. Nhà phát triển: VHS.';

  @override
  String get privacyTitle => 'Chính sách bảo mật';

  @override
  String get privacyCard1Title => 'Tài liệu nằm trên máy bạn';

  @override
  String get privacyCard1Body =>
      'Ảnh quét và PDF được lưu trên thiết bị của bạn. Chúng tôi không tải tài liệu lên máy chủ và không phân tích nội dung. Tài liệu chỉ rời khỏi máy khi bạn bấm Chia sẻ.';

  @override
  String get privacyCard2Title => 'Không theo dõi cá nhân';

  @override
  String get privacyCard2Body =>
      'Chúng tôi không thu thập tên, email, vị trí hay nội dung tài liệu. Ứng dụng chỉ gửi dữ liệu kỹ thuật nêu bên dưới, gắn với một mã cài đặt ngẫu nhiên không liên kết với tên, email hay tài khoản của bạn.';

  @override
  String get privacyCard3Title => 'Không bán dữ liệu';

  @override
  String get privacyCard3Body =>
      'Chúng tôi không bán hay trao đổi dữ liệu. Chúng tôi chỉ dùng các bên xử lý kỹ thuật nêu bên dưới.';

  @override
  String get privacyFullPolicy => 'Chính sách đầy đủ';

  @override
  String get privacySec1Title => 'Báo cáo lỗi (Firebase Crashlytics)';

  @override
  String get privacySec1Body =>
      'Khi ứng dụng gặp lỗi, Firebase Crashlytics (Google) nhận báo cáo lỗi gồm dấu vết lỗi, kiểu máy, phiên bản hệ điều hành, phiên bản ứng dụng và mã cài đặt ngẫu nhiên (Installation UUID và Firebase installation ID). Mã này không liên kết với tên, email hay tài khoản của bạn. Dữ liệu lỗi được giữ tối đa 90 ngày.';

  @override
  String get privacySec2Title => 'Cấu hình từ xa (Firebase Remote Config)';

  @override
  String get privacySec2Body =>
      'Mỗi lần mở, ứng dụng tải cấu hình từ Firebase Remote Config (Google). Để làm việc này Google nhận Firebase installation ID, mã quốc gia, ngôn ngữ, múi giờ, phiên bản hệ điều hành và mã ứng dụng.';

  @override
  String get privacySec3Title => 'Tài liệu của bạn';

  @override
  String get privacySec3Body =>
      'Mọi ảnh quét và PDF được lưu trong vùng lưu trữ riêng của ứng dụng trên thiết bị. Chúng không được đồng bộ lên đám mây. Tài liệu chỉ rời máy khi bạn chọn Chia sẻ, và khi đó đi tới ứng dụng bạn chọn. Xóa tài liệu hoặc gỡ ứng dụng sẽ xóa tài liệu khỏi máy.';

  @override
  String get privacySec4Title => 'Camera';

  @override
  String get privacySec4Body =>
      'Ứng dụng chỉ xin quyền camera để quét tài liệu.';

  @override
  String get privacySec5Title => 'Bên xử lý dữ liệu cho chúng tôi';

  @override
  String get privacySec5Body =>
      'Google (Firebase Crashlytics và Remote Config) và RevenueCat (quản lý ủng hộ và thuê bao, nhận mã người dùng ẩn danh và trạng thái mua, không nhận tên hay thông tin thanh toán của bạn) xử lý dữ liệu thay mặt chúng tôi; Apple và Google xử lý thanh toán với tư cách bên độc lập. Máy chủ của Google có thể ở ngoài Việt Nam. Chúng tôi không dùng mạng quảng cáo và không chia sẻ dữ liệu cho bên thứ ba để quảng cáo.';

  @override
  String get privacySec6Title => 'Miễn phí, ủng hộ và gói nâng cao';

  @override
  String get privacySec6Body =>
      'Tính năng cơ bản miễn phí. Bạn có thể ủng hộ tự nguyện (2, 5, 10 hoặc 20 USD) và không nhận thêm quyền lợi nào; thanh toán do App Store hoặc Google Play xử lý, chúng tôi không nhận thông tin thanh toán của bạn. Sau này có thể có gói nâng cao dạng thuê bao năm, dùng thử 7 ngày, cũng do cửa hàng xử lý; khi đó ứng dụng và chính sách này sẽ được cập nhật và bạn được báo trước. Ứng dụng không dùng mạng quảng cáo.';

  @override
  String get privacySec7Title => 'Thời hạn lưu dữ liệu';

  @override
  String get privacySec7Body =>
      'Tài liệu: đến khi bạn xóa hoặc gỡ ứng dụng. Dữ liệu lỗi: tối đa 90 ngày.';

  @override
  String get privacySec8Title => 'Quyền của bạn';

  @override
  String get privacySec8Body =>
      'Bạn có quyền yêu cầu truy cập, chỉnh sửa, xóa dữ liệu về mình, rút lại sự đồng ý, phản đối việc xử lý và khiếu nại về cách xử lý. Gửi yêu cầu tới địa chỉ liên hệ bên dưới; chúng tôi phản hồi trong 02 ngày làm việc. Vì dữ liệu chỉ gắn với mã cài đặt ngẫu nhiên, chúng tôi có thể đề nghị bạn cung cấp mã này để tìm dữ liệu.';

  @override
  String get privacySec9Title => 'Trẻ em';

  @override
  String get privacySec9Body => 'Ứng dụng không hướng tới trẻ em dưới 16 tuổi.';

  @override
  String get privacySec10Title => 'Liên hệ';

  @override
  String privacySec10Body(String email) {
    return 'Câu hỏi về chính sách này hoặc yêu cầu thực hiện quyền của bạn, xin liên hệ: $email';
  }

  @override
  String privacyController(String name) {
    return 'Đơn vị vận hành: $name';
  }

  @override
  String get privacyLastUpdated => 'Cập nhật lần cuối: 12/12/2026';

  @override
  String get termsTitle => 'Điều khoản sử dụng';

  @override
  String get termsLastUpdated => 'Bản nháp - cập nhật: 12/12/2026';

  @override
  String get settingsTerms => 'Điều khoản sử dụng';

  @override
  String get termsSec1Title => 'Dịch vụ';

  @override
  String get termsSec1Body =>
      'Scanee quét tài liệu bằng camera, tạo PDF và lưu trên thiết bị của bạn. Tính năng cơ bản miễn phí. Bạn có thể ủng hộ tự nguyện (2, 5, 10 hoặc 20 USD); đây là khoản tặng tác giả, không phải quyên góp từ thiện, không mở khóa gì thêm và không hoàn lại trừ khi quy định của App Store hoặc Google Play cho phép. Sau này có thể thêm gói nâng cao (20 USD/năm, dùng thử 7 ngày). Nếu có, gói tự động gia hạn mỗi năm trừ khi bạn hủy ít nhất 24 giờ trước khi kỳ kết thúc, trong phần quản lý thuê bao của App Store hoặc Google Play; hoàn tiền theo chính sách của cửa hàng. Chúng tôi sẽ báo trước trong ứng dụng khi bắt đầu.';

  @override
  String get termsSec2Title => 'Tài liệu của bạn';

  @override
  String get termsSec2Body =>
      'Bạn giữ toàn bộ quyền với tài liệu. Tài liệu lưu trên thiết bị và chỉ rời máy khi bạn chọn Chia sẻ. Bạn tự chịu trách nhiệm về nội dung mình quét, chia sẻ và việc có quyền quét tài liệu đó.';

  @override
  String get termsSec3Title => 'Sử dụng được phép';

  @override
  String get termsSec3Body =>
      'Không dùng ứng dụng để vi phạm pháp luật hoặc quyền của người khác.';

  @override
  String get termsSec4Title => 'Không bảo đảm';

  @override
  String get termsSec4Body =>
      'Ứng dụng cung cấp \"như hiện có\". Bạn nên sao lưu tài liệu quan trọng.';

  @override
  String get termsSec5Title => 'Giới hạn trách nhiệm';

  @override
  String get termsSec5Body =>
      'Trong phạm vi pháp luật cho phép, chúng tôi không chịu trách nhiệm cho thiệt hại gián tiếp hoặc mất dữ liệu do thiết bị.';

  @override
  String get termsSec6Title => 'Thay đổi';

  @override
  String get termsSec6Body =>
      'Chúng tôi có thể cập nhật điều khoản; thay đổi quan trọng được thông báo trong ứng dụng.';

  @override
  String get termsSec7Title => 'Luật áp dụng';

  @override
  String get termsSec7Body => 'Pháp luật Việt Nam.';

  @override
  String get donateTitle => 'Tặng tác giả';

  @override
  String get donateBody =>
      'Scanee do một người làm. Nếu app hữu ích, bạn có thể tặng tác giả một khoản. Đây là tiền tặng cho nhà phát triển, không phải quyên góp từ thiện, và không mở khóa gì.';

  @override
  String get donateCardText =>
      'Scanee do một người làm. Nếu app hữu ích, bạn có thể tặng tác giả 2, 5, 10 hoặc 20 USD. Không bắt buộc, không phải quyên góp từ thiện, không mở khóa gì.';

  @override
  String get donateCardButton => 'Tặng tác giả';

  @override
  String get donateNotNow => 'Để sau';

  @override
  String get donateThanks => 'Cảm ơn bạn đã ủng hộ!';

  @override
  String get donateUnavailable =>
      'Hiện chưa ủng hộ được. Vui lòng thử lại sau.';

  @override
  String get settingsDonate => 'Tặng tác giả';

  @override
  String get paywallIntro =>
      'Tính năng cơ bản vẫn miễn phí: quét lô, tách file, nén, không watermark. Gói nâng cao thêm công cụ AI chạy trên máy bạn.';

  @override
  String get launchPrefsTitle => 'Mở app là quét ngay?';

  @override
  String get launchPrefsCameraTitle => 'Tự mở camera khi mở app';

  @override
  String get launchPrefsCameraDesc => 'Vào thẳng camera, bỏ qua màn chính.';

  @override
  String get launchPrefsBatchTitle => 'Tự mở quét lô khi mở app';

  @override
  String get launchPrefsBatchDesc =>
      'Quét nhiều trang liên tiếp. Ưu tiên hơn camera nếu bật cả hai.';

  @override
  String get crashReportsTitle => 'Gửi báo cáo lỗi';

  @override
  String get crashReportsDesc =>
      'Mặc định tắt. Khi bật, dữ liệu lỗi gửi về Firebase Crashlytics để sửa lỗi. Không gửi nội dung tài liệu.';

  @override
  String get launchPrefsHint => 'Bạn có thể đổi sau trong Cài đặt.';

  @override
  String get launchPrefsDone => 'Xong';

  @override
  String get settingsLaunchSection => 'Khi mở app';

  @override
  String get moreAppsTitle => 'Ứng dụng khác từ VHS';

  @override
  String get moreAppsIntro =>
      'Scanee do VHS phát triển. Đây là các ứng dụng khác của VHS.';

  @override
  String get moreAppsEmpty => 'Sắp có thêm ứng dụng.';

  @override
  String get moreAppsOpen => 'Mở';

  @override
  String get settingsMoreApps => 'Ứng dụng khác từ VHS';

  @override
  String get communityTitle => 'Cùng lan tỏa';

  @override
  String get communityBody =>
      'Chia sẻ Scanee cho bạn bè hoặc đánh giá để nhiều người biết đến.';

  @override
  String get communityShare => 'Chia sẻ Scanee';

  @override
  String get communityRate => 'Đánh giá ứng dụng';

  @override
  String get communityJoin => 'Tham gia cộng đồng VHS';

  @override
  String get communityShareText =>
      'Scanee: quét PDF miễn phí của VHS, không watermark.';

  @override
  String get exportAdvancedSection => 'Nâng cao (chạy ngay trên máy)';

  @override
  String get optSearchable => 'PDF tìm kiếm được';

  @override
  String get optSearchableDesc => 'Đọc chữ trên từng trang để tìm và sao chép.';

  @override
  String get optAutoName => 'Đặt tên file theo nội dung';

  @override
  String get optAutoNameDesc => 'Lấy dòng chữ đọc được đầu tiên làm tên file.';

  @override
  String get optAiClean => 'AI Làm sạch';

  @override
  String get optAiCleanDesc =>
      'Làm trắng nền và tăng tương phản cho mọi trang.';

  @override
  String get premiumLockedBadge => 'Nâng cao';

  @override
  String get paywallFeatureSearchable =>
      'PDF tìm kiếm được (nhận dạng chữ trên máy)';

  @override
  String get paywallFeatureAutoName => 'Tự đặt tên file theo nội dung';

  @override
  String get paywallFeatureAiClean => 'AI Làm sạch mọi trang';

  @override
  String get paywallManage => 'Quản lý hoặc hủy thuê bao';

  @override
  String get paywallTrialNote =>
      'Dùng thử miễn phí 7 ngày, sau đó tính theo năm. Hủy bất kỳ lúc nào trong tài khoản cửa hàng.';

  @override
  String get settingsSupportTitle => 'Ủng hộ tác giả';

  @override
  String get filterOriginal => 'Gốc';

  @override
  String get filterAuto => 'Tự động';

  @override
  String get filterMagic => 'Màu rực';

  @override
  String get filterBw => 'Đen trắng';

  @override
  String get filterGray => 'Xám';

  @override
  String get filterSharp => 'Sắc nét';

  @override
  String get filterBright => 'Sáng';

  @override
  String get applyAllPages => 'Áp dụng cho mọi trang';

  @override
  String get editPage => 'Chỉnh trang';

  @override
  String get rotateRight => 'Xoay';

  @override
  String get applyFilterToAll => 'Áp cho tất cả';

  @override
  String get processingPages => 'Đang chuẩn bị các trang…';

  @override
  String get tipGotIt => 'Đã hiểu';

  @override
  String get tipReplay => 'Xem lại hướng dẫn';

  @override
  String get tipReplayDone =>
      'Hướng dẫn sẽ hiện lại khi bạn dùng từng tính năng';

  @override
  String get tipBatchTitle => 'Quét nhiều trang một lượt';

  @override
  String get tipBatchBody =>
      'Cứ chụp hết trang này đến trang khác. Bộ quét tự tìm mép giấy và làm thẳng từng trang cho bạn.';

  @override
  String get tipBatchStep1 => 'Đưa camera vào trang giấy, app tự bắt mép';

  @override
  String get tipBatchStep2 => 'Thêm bao nhiêu trang tùy ý';

  @override
  String get tipBatchStep3 => 'Bấm Xong để xem lại, chọn bộ lọc và xuất file';

  @override
  String get tipGalleryTitle => 'Dùng ảnh có sẵn';

  @override
  String get tipGalleryBody =>
      'Chọn nhiều ảnh một lúc. Các ảnh thành các trang của một file PDF, dùng chung bộ lọc và cách xuất.';

  @override
  String get tipAiCleanTitle => 'AI Clean: làm sạch một chạm';

  @override
  String get tipAiCleanBody =>
      'Chọn ảnh, Scanee xóa bóng và làm trắng nền. Con dấu và chữ ký màu vẫn được giữ.';

  @override
  String get tipReviewTitle => 'Lô trang của bạn, chỉnh theo ý';

  @override
  String get tipReviewBody => 'Mọi thao tác ở đây chạy ngay trên máy bạn.';

  @override
  String get tipReviewStep1 => 'Chọn bộ lọc ở trên cùng cho tất cả trang';

  @override
  String get tipReviewStep2 =>
      'Chạm vào một trang để cắt, xoay hoặc đổi bộ lọc riêng';

  @override
  String get tipReviewStep3 =>
      'Kéo biểu tượng ba gạch để đổi thứ tự. Chạm đường cái kéo để tách sang file mới';

  @override
  String get tipReviewStep4 => 'Xuất PDF: không watermark, một chạm';

  @override
  String get tipEditorTitle => 'Chỉnh riêng từng trang';

  @override
  String get tipEditorBody =>
      'Xoay trang hoặc thử bộ lọc. Chọn \"Áp dụng cho tất cả\" để mọi trang có cùng kiểu.';

  @override
  String get onboardingWowTag => 'Miễn phí · Không watermark · Ngay trên máy';

  @override
  String get onboardingScanning => 'Đang quét';

  @override
  String get onboardingPdfReady => 'PDF đã sẵn sàng';

  @override
  String get tipSingleTitle => 'Quét một tài liệu';

  @override
  String get tipSingle1 => 'Đặt giấy phẳng, đủ sáng';

  @override
  String get tipSingle2 => 'Bấm chụp; kéo các góc nếu viền chưa khớp';

  @override
  String get tipSingle3 => 'Chọn filter rồi xuất PDF không watermark';

  @override
  String get tipBatch1 => 'Quét liên tiếp nhiều trang, không phải thoát camera';

  @override
  String get tipBatch2 => 'Ở màn kế tiếp, kéo các trang để đổi thứ tự';

  @override
  String get tipBatch3 => 'Một chạm là xuất PDF không watermark';

  @override
  String get tipGallery1 => 'Chọn một hoặc nhiều ảnh tài liệu';

  @override
  String get tipGallery2 => 'Chọn filter và chỉnh từng trang';

  @override
  String get tipGallery3 => 'Xuất thành PDF';

  @override
  String get tipAiClean1 => 'Chọn ảnh tài liệu';

  @override
  String get tipAiClean2 => 'Xóa bóng đổ, nền chuyển sang trắng';

  @override
  String get tipAiClean3 =>
      'Xử lý ngay trên điện thoại, không tải ảnh lên đâu cả';

  @override
  String get tipReview1 => 'Giữ biểu tượng kéo rồi kéo để đổi thứ tự trang';

  @override
  String get tipReview2 =>
      'Bấm vào trang hoặc biểu tượng chỉnh để sửa riêng trang đó';

  @override
  String get tipReview3 =>
      'Bấm đường cắt giữa 2 trang để tách thành các file riêng';

  @override
  String get tipEditor1 => 'Chọn filter ở phía dưới';

  @override
  String get tipEditor2 => 'Xoay nếu trang bị nghiêng';

  @override
  String get tipEditor3 => 'Lưu để quay lại danh sách';

  @override
  String get tipCropTitle => 'Cắt viền trang';

  @override
  String get tipCrop1 => 'Kéo 4 góc về đúng mép giấy';

  @override
  String get tipCrop2 => 'Kính lúp hiện ra để đặt góc chính xác';

  @override
  String get tipCrop3 => 'Bấm xong khi khung vừa khít trang';

  @override
  String get tipEnhanceTitle => 'Chọn filter';

  @override
  String get tipEnhance1 => 'Vuốt hàng filter để xem từng kiểu';

  @override
  String get tipEnhance2 => 'Clean phù hợp nhất với chữ in';

  @override
  String get tipEnhance3 => 'Giữ Gốc nếu trang có con dấu hoặc chữ ký';

  @override
  String get tipExportTitle => 'Xuất PDF';

  @override
  String get tipExport1 =>
      'Chọn chất lượng, hoặc giới hạn dung lượng để gửi email';

  @override
  String get tipExport2 => 'Dung lượng ước tính hiện ở bên dưới';

  @override
  String get tipExport3 => 'Bấm Lưu và chia sẻ để hoàn tất';

  @override
  String get rateAsk => 'Scanee dùng ổn không? Chạm sao để đánh giá';

  @override
  String get rateThanks => 'Cảm ơn góp ý của bạn!';

  @override
  String get noRecentDocs => 'Chưa có tài liệu';
}
