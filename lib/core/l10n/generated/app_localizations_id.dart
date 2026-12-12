// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Pemindai PDF';

  @override
  String get scan => 'Pindai';

  @override
  String get scanSingle => 'Pindai tunggal';

  @override
  String get scanBatch => 'Pindai massal';

  @override
  String get recentDocs => 'Dokumen terbaru';

  @override
  String get noDocuments => 'Pindai dokumen pertama Anda';

  @override
  String get exportSuccess => 'PDF berhasil diekspor!';

  @override
  String get noWatermark => 'Tanpa tanda air';

  @override
  String get cropImage => 'Sesuaikan gambar';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Selesai';

  @override
  String get next => 'Next';

  @override
  String get addPage => 'Add Page';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get cropRotateLeft => 'Putar ke kiri';

  @override
  String get cropRotateRight => 'Putar ke kanan';

  @override
  String get onboardingSlide1Title => 'Pemindaian ultra cepat';

  @override
  String get onboardingSlide1Body =>
      'Kamera mendeteksi dokumen secara otomatis, satu ketukan dan selesai.';

  @override
  String get onboardingSlide2Title => 'Peningkatan instan';

  @override
  String get onboardingSlide2Body =>
      'AI mempertajam secara otomatis, menyaring warna, menghasilkan PDF sempurna.';

  @override
  String get onboardingSlide3Title => 'No watermark, ever';

  @override
  String get onboardingSlide3Body =>
      'Free to use, supported by sponsors. No watermark on any file. Documents always stay on your device.';

  @override
  String get getStarted => 'Mulai';

  @override
  String get skip => 'Lewati';

  @override
  String get selectLanguage => 'Pilih bahasa';

  @override
  String get searchLanguage => 'Cari bahasa...';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsQuality => 'Kualitas PDF';

  @override
  String get settingsQualityCompact => 'Kompak';

  @override
  String get settingsQualityBalanced => 'Seimbang';

  @override
  String get settingsQualityBest => 'Terbaik';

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
    return '$count halaman';
  }

  @override
  String get batchReviewTitle => 'Tinjau halaman';

  @override
  String batchExportButton(int count) {
    return 'Ekspor PDF ($count halaman)';
  }

  @override
  String get aiCleanTitle => 'Pembersihan AI';

  @override
  String get aiCleanProcessing => 'Memproses...';

  @override
  String get aiCleanUseButton => 'Gunakan';

  @override
  String get aiCleanHint =>
      'Tahan untuk melihat asli · Lepas untuk melihat hasil';

  @override
  String get exportPdf => 'Ekspor PDF';

  @override
  String get exportShare => 'Bagikan';

  @override
  String get exportSave => 'Simpan ke perangkat';

  @override
  String get minOnePage => 'Harus memiliki setidaknya 1 halaman';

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
