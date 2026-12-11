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
  String get sponsored => 'Được tài trợ';

  @override
  String get adLoading => 'Quảng cáo đang tải...';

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
  String get onboardingSlide3Title => 'Miễn phí vĩnh viễn';

  @override
  String get onboardingSlide3Body =>
      'Không subscription. Không watermark. Tài liệu luôn trên máy bạn.';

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
  String get settingsRemoveAds => 'Xóa quảng cáo';

  @override
  String get settingsRemoveAdsDesc => 'Mua một lần · Không thuê bao';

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
}
