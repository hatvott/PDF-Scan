// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Free PDF Scanner';

  @override
  String get scanFirst => 'Scan your first document';

  @override
  String get noSignIn => 'No sign-in. No watermark.';

  @override
  String get scanAction => 'Scan';

  @override
  String get importPhotos => 'Import Photos';

  @override
  String get settings => 'Settings';

  @override
  String get pdfSaved => 'PDF saved';

  @override
  String get noWatermarkAdded => 'No watermark added';

  @override
  String get shareNow => 'Share now';

  @override
  String get cameraPermissionRationale =>
      'Camera access is needed to scan documents.';

  @override
  String get permissionDeniedTitle => 'Camera permission required';

  @override
  String get permissionDeniedMessage =>
      'Please enable camera access in Settings to scan documents.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get documents => 'Documents';

  @override
  String get removeAds => 'Remove Ads';

  @override
  String get restorePurchase => 'Restore Purchase';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get sortByDate => 'Sort by date';

  @override
  String get sortByName => 'Sort by name';

  @override
  String get deleteDocument => 'Delete document';

  @override
  String get renameDocument => 'Rename';

  @override
  String pages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get bestQuality => 'Best Quality';

  @override
  String get balanced => 'Balanced';

  @override
  String get smallFile => 'Small File';

  @override
  String get emailSize => 'Email Size';

  @override
  String estimatedSize(String size) {
    return '~$size';
  }

  @override
  String get filterOriginal => 'Original';

  @override
  String get filterClean => 'Clean';

  @override
  String get filterBW => 'B&W';

  @override
  String get filterGrayscale => 'Grayscale';

  @override
  String get retake => 'Retake';

  @override
  String get done => 'Done';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get share => 'Share';

  @override
  String get save => 'Save';
}
