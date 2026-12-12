// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appName => 'สแกนเนอร์ PDF';

  @override
  String get scan => 'สแกน';

  @override
  String get scanSingle => 'สแกนเดี่ยว';

  @override
  String get scanBatch => 'สแกนชุด';

  @override
  String get recentDocs => 'เอกสารล่าสุด';

  @override
  String get noDocuments => 'สแกนเอกสารแรกของคุณ';

  @override
  String get exportSuccess => 'ส่งออก PDF สำเร็จ!';

  @override
  String get noWatermark => 'ไม่มีลายน้ำ';

  @override
  String get cropImage => 'ปรับภาพ';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'เสร็จ';

  @override
  String get next => 'Next';

  @override
  String get addPage => 'Add Page';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get cropRotateLeft => 'หมุนซ้าย';

  @override
  String get cropRotateRight => 'หมุนขวา';

  @override
  String get onboardingSlide1Title => 'สแกนเร็วสุดๆ';

  @override
  String get onboardingSlide1Body =>
      'กล้องตรวจจับเอกสารอัตโนมัติ แตะครั้งเดียวก็เสร็จ';

  @override
  String get onboardingSlide2Title => 'ปรับปรุงทันที';

  @override
  String get onboardingSlide2Body =>
      'AI ปรับความคมชัดอัตโนมัติ กรองสี สร้าง PDF ที่สมบูรณ์แบบ';

  @override
  String get onboardingSlide3Title => 'No watermark, ever';

  @override
  String get onboardingSlide3Body =>
      'Free to use, supported by sponsors. No watermark on any file. Documents always stay on your device.';

  @override
  String get getStarted => 'เริ่มต้น';

  @override
  String get skip => 'ข้าม';

  @override
  String get selectLanguage => 'เลือกภาษา';

  @override
  String get searchLanguage => 'ค้นหาภาษา...';

  @override
  String get continueButton => 'ต่อไป';

  @override
  String get settingsTitle => 'การตั้งค่า';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get settingsQuality => 'คุณภาพ PDF';

  @override
  String get settingsQualityCompact => 'กะทัดรัด';

  @override
  String get settingsQualityBalanced => 'สมดุล';

  @override
  String get settingsQualityBest => 'ดีที่สุด';

  @override
  String get settingsPreferences => 'Preferences';

  @override
  String get settingsPremiumSection => 'Premium';

  @override
  String get settingsLegal => 'Legal';

  @override
  String get settingsSupport => 'Support';

  @override
  String get settingsSubscription => 'Subscription';

  @override
  String get settingsSubscriptionDesc => 'Yearly plan · unlimited scans';

  @override
  String get paywallTitle => 'Scan without limits';

  @override
  String paywallTrialStatus(int used, int total) {
    return '$used of $total free pages used';
  }

  @override
  String paywallTrialExhausted(int total) {
    return 'Your $total free pages are used up. Your saved documents stay available to view and share.';
  }

  @override
  String get paywallFeatureUnlimited => 'Unlimited batch scans';

  @override
  String get paywallFeatureNoWatermark => 'No watermark, ever';

  @override
  String get paywallFeatureOnDevice => 'Documents stay on your device';

  @override
  String paywallPriceYear(String price) {
    return '$price per year';
  }

  @override
  String paywallSubscribe(String price) {
    return 'Subscribe for $price / year';
  }

  @override
  String get paywallTerms =>
      'Yearly subscription, billed once a year to your App Store or Google Play account when you confirm. It renews automatically every year at the same price unless you cancel at least 24 hours before the current period ends. Manage or cancel any time in your store account settings.';

  @override
  String get paywallRestore => 'Restore purchases';

  @override
  String get paywallRestored => 'Subscription restored.';

  @override
  String get paywallRestoreNone =>
      'No active subscription found for this account.';

  @override
  String get paywallPriceUnavailable =>
      'Price unavailable. Check your connection and try again.';

  @override
  String get paywallRetry => 'Try again';

  @override
  String get paywallPurchaseFailed =>
      'The purchase did not complete. Please try again.';

  @override
  String get paywallActive => 'Your yearly subscription is active.';

  @override
  String get paywallPrivacy => 'Privacy policy';

  @override
  String get settingsPrivacyPolicy => 'Privacy Policy';

  @override
  String get settingsContactSupport => 'Contact Support';

  @override
  String get settingsEmailCopied => 'Email copied to clipboard';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get document => 'Document';

  @override
  String get documentNotFound => 'Document not found';

  @override
  String get deleteDocTitle => 'Delete document?';

  @override
  String deleteDocBody(String name) {
    return 'Delete \"$name\" permanently.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String batchScanPages(int count) {
    return '$count หน้า';
  }

  @override
  String get batchReviewTitle => 'ตรวจสอบหน้า';

  @override
  String batchExportButton(int count) {
    return 'ส่งออก PDF ($count หน้า)';
  }

  @override
  String get aiCleanTitle => 'AI ทำความสะอาด';

  @override
  String get aiCleanProcessing => 'กำลังประมวลผล...';

  @override
  String get aiCleanUseButton => 'ใช้';

  @override
  String get aiCleanHint => 'กดค้างเพื่อดูต้นฉบับ · ปล่อยเพื่อดูผลลัพธ์';

  @override
  String get exportPdf => 'ส่งออก PDF';

  @override
  String get exportShare => 'แชร์';

  @override
  String get exportSave => 'บันทึกลงอุปกรณ์';

  @override
  String get minOnePage => 'ต้องมีอย่างน้อย 1 หน้า';

  @override
  String get scanFailed => 'Scan failed. Please try again.';

  @override
  String discardBatchTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Discard $count scanned pages?',
      one: 'Discard 1 scanned page?',
    );
    return '$_temp0';
  }

  @override
  String get discard => 'Discard';

  @override
  String get exportQualitySection => 'Quality';

  @override
  String get exportSummarySection => 'Summary';

  @override
  String get exportPagesLabel => 'Pages';

  @override
  String get exportEstimatedSize => 'Estimated size';

  @override
  String get exportSaveAndShare => 'Save & Share';

  @override
  String get exportBuilding => 'Creating PDF…';

  @override
  String get exportFailed => 'Export failed. Please try again.';

  @override
  String get presetBest => 'Best Quality';

  @override
  String get presetBalanced => 'Balanced';

  @override
  String get presetSmall => 'Small File';

  @override
  String get presetEmail => 'Email Size';

  @override
  String presetTotalCaption(String size) {
    return '~$size total';
  }

  @override
  String get splitHere => 'Split here';

  @override
  String get splitNewFile => 'New file starts here';

  @override
  String exportFiles(int count) {
    return 'Export $count PDF files';
  }

  @override
  String pdfFileCount(int count) {
    return '$count PDF files';
  }

  @override
  String get presetUnder2mb => 'Under 2 MB';

  @override
  String get presetUnder5mb => 'Under 5 MB';

  @override
  String get presetCapCaption => 'Limit per file';

  @override
  String get sizeLimitMissed =>
      'Too many pages to fit the size limit. Split into more files.';

  @override
  String get sponsorLabel => 'Ad · Sponsored';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsAboutText =>
      'Free PDF Scanner is free to use and supported by sponsors. Every PDF is exported without a watermark, and your documents stay on your device. We may add paid features in the future; we will tell you in the app first.';
}
