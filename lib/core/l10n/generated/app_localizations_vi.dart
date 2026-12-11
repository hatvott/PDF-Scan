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
  String get earnPoints => 'Nạp điểm';

  @override
  String get earnFree => 'Kiếm điểm miễn phí';

  @override
  String get watchAd => 'Xem quảng cáo';

  @override
  String watchAdPoints(int points) {
    return 'Xem quảng cáo · Nhận +$pointsđ';
  }

  @override
  String get watchClip => 'Xem video clip';

  @override
  String watchClipPoints(int points) {
    return 'Xem clip · Nhận +$pointsđ';
  }

  @override
  String yourPoints(int points) {
    return '$points điểm';
  }

  @override
  String get pointsLow => 'Điểm thấp — hãy nạp thêm';

  @override
  String get insufficientPoints => 'Không đủ điểm';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: '$pages trang',
    );
    return '$_temp0 · −$costđ · Còn $remainingđ';
  }

  @override
  String get exportSuccess => 'PDF xuất thành công!';

  @override
  String get noWatermark => 'Không có watermark';

  @override
  String pointsSpent(int cost) {
    return 'Đã dùng: −$costđ';
  }

  @override
  String pointsRemaining(int points) {
    return 'Còn lại: $pointsđ';
  }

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
  String get settingsAutoApprove => 'Tự động duyệt ảnh';

  @override
  String get settingsAutoApproveDesc => 'Thời gian chờ trước khi tự duyệt';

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
  String get pageCaptured => 'Trang đã chụp';

  @override
  String get proTitle => 'Nâng cấp Pro';

  @override
  String get proSubtitle => 'Mua một lần, dùng mãi mãi.';

  @override
  String get proFeatureAds => 'Xóa toàn bộ quảng cáo';

  @override
  String get proFeatureCoins => 'Điểm vô hạn — scan không giới hạn';

  @override
  String get proFeatureAll => 'Tất cả tính năng hiện tại và tương lai';

  @override
  String get proUpgradeButton => 'Nâng cấp Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Khôi phục giao dịch';

  @override
  String get proAlreadyPro => 'Bạn đang dùng Pro!';

  @override
  String get proNoHiddenTrial => 'Không có trial ẩn. Không tự động gia hạn.';

  @override
  String get batchScanTitle => 'Scan lô';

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
  String get batchAutoApprove => 'Tự động duyệt sau vài giây...';

  @override
  String get batchApprove => 'Duyệt';

  @override
  String get batchFinish => 'Kết thúc';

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
  String get earnBalance => 'Số điểm hiện tại';

  @override
  String get earnShortAdTitle => 'Xem quảng cáo ngắn (~30 giây)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+$pointsđ mỗi lần';
  }

  @override
  String get earnClipTitle => 'Xem video clip (~60 giây)';

  @override
  String earnClipSubtitle(int points) {
    return '+$pointsđ mỗi lần';
  }

  @override
  String get earnWatchNow => 'Xem ngay';

  @override
  String get earnWatchClip => 'Xem clip';

  @override
  String get earnProUpsellTitle => 'Nâng cấp Pro';

  @override
  String get earnProUpsellSubtitle => 'Điểm vô hạn + bỏ quảng cáo';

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
}
