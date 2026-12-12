// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'PDF Tarayıcı';

  @override
  String get scan => 'Tara';

  @override
  String get scanSingle => 'Tekli Tarama';

  @override
  String get scanBatch => 'Toplu Tarama';

  @override
  String get recentDocs => 'Son Belgeler';

  @override
  String get noDocuments => 'İlk belgenizi tarayın';

  @override
  String get exportSuccess => 'PDF başarıyla dışa aktarıldı!';

  @override
  String get noWatermark => 'Filigran yok';

  @override
  String get cropImage => 'Görüntüyü ayarla';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Bitti';

  @override
  String get next => 'Next';

  @override
  String get addPage => 'Add Page';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get cropRotateLeft => 'Sola döndür';

  @override
  String get cropRotateRight => 'Sağa döndür';

  @override
  String get onboardingSlide1Title => 'Ultra hızlı tarama';

  @override
  String get onboardingSlide1Body =>
      'Kamera belgeleri otomatik algılar, tek dokunuş ve bitti.';

  @override
  String get onboardingSlide2Title => 'Anında iyileştirme';

  @override
  String get onboardingSlide2Body =>
      'AI otomatik olarak netleştirir, renkleri filtreler, mükemmel PDF üretir.';

  @override
  String get onboardingSlide3Title => 'No watermark, ever';

  @override
  String get onboardingSlide3Body =>
      'Free to use, supported by sponsors. No watermark on any file. Documents always stay on your device.';

  @override
  String get getStarted => 'Başla';

  @override
  String get skip => 'Atla';

  @override
  String get selectLanguage => 'Dil seçin';

  @override
  String get searchLanguage => 'Dil ara...';

  @override
  String get continueButton => 'Devam';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsQuality => 'PDF Kalitesi';

  @override
  String get settingsQualityCompact => 'Kompakt';

  @override
  String get settingsQualityBalanced => 'Dengeli';

  @override
  String get settingsQualityBest => 'En iyi';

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
    return '$count sayfa';
  }

  @override
  String get batchReviewTitle => 'Sayfaları gözden geçir';

  @override
  String batchExportButton(int count) {
    return 'PDF\'yi dışa aktar ($count sayfa)';
  }

  @override
  String get aiCleanTitle => 'AI Temizleme';

  @override
  String get aiCleanProcessing => 'İşleniyor...';

  @override
  String get aiCleanUseButton => 'Kullan';

  @override
  String get aiCleanHint =>
      'Orijinali görmek için basılı tut · Sonucu görmek için bırak';

  @override
  String get exportPdf => 'PDF\'yi dışa aktar';

  @override
  String get exportShare => 'Paylaş';

  @override
  String get exportSave => 'Cihaza kaydet';

  @override
  String get minOnePage => 'En az 1 sayfa olmalı';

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
