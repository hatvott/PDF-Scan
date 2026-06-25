// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appName => 'Free PDF Scanner';

  @override
  String get scanFirst => 'Quét tài liệu đầu tiên của bạn';

  @override
  String get noSignIn => 'Không đăng nhập. Không watermark.';

  @override
  String get scanAction => 'Quét';

  @override
  String get importPhotos => 'Nhập ảnh';

  @override
  String get settings => 'Cài đặt';

  @override
  String get pdfSaved => 'Đã lưu PDF';

  @override
  String get noWatermarkAdded => 'Không thêm watermark';

  @override
  String get shareNow => 'Chia sẻ ngay';

  @override
  String get cameraPermissionRationale =>
      'Cần quyền truy cập camera để quét tài liệu.';

  @override
  String get permissionDeniedTitle => 'Cần quyền camera';

  @override
  String get permissionDeniedMessage =>
      'Vui lòng bật quyền truy cập camera trong Cài đặt để quét tài liệu.';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get documents => 'Tài liệu';

  @override
  String get removeAds => 'Xóa quảng cáo';

  @override
  String get restorePurchase => 'Khôi phục mua hàng';

  @override
  String get privacyPolicy => 'Chính sách bảo mật';

  @override
  String get sortByDate => 'Sắp xếp theo ngày';

  @override
  String get sortByName => 'Sắp xếp theo tên';

  @override
  String get deleteDocument => 'Xóa tài liệu';

  @override
  String get renameDocument => 'Đổi tên';

  @override
  String pages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trang',
      one: '1 trang',
    );
    return '$_temp0';
  }

  @override
  String get exportPdf => 'Xuất PDF';

  @override
  String get bestQuality => 'Chất lượng tốt nhất';

  @override
  String get balanced => 'Cân bằng';

  @override
  String get smallFile => 'File nhỏ';

  @override
  String get emailSize => 'Kích thước email';

  @override
  String estimatedSize(String size) {
    return '~$size';
  }

  @override
  String get filterOriginal => 'Gốc';

  @override
  String get filterClean => 'Sạch';

  @override
  String get filterBW => 'Đen trắng';

  @override
  String get filterGrayscale => 'Xám';

  @override
  String get retake => 'Chụp lại';

  @override
  String get done => 'Xong';

  @override
  String get cancel => 'Hủy';

  @override
  String get delete => 'Xóa';

  @override
  String get share => 'Chia sẻ';

  @override
  String get save => 'Lưu';
}
