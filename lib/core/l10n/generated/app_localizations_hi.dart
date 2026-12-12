// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'PDF स्कैनर';

  @override
  String get scan => 'स्कैन';

  @override
  String get scanSingle => 'एकल स्कैन';

  @override
  String get scanBatch => 'बैच स्कैन';

  @override
  String get recentDocs => 'हाल के दस्तावेज़';

  @override
  String get noDocuments => 'अपना पहला दस्तावेज़ स्कैन करें';

  @override
  String get exportSuccess => 'PDF सफलतापूर्वक निर्यात हुई!';

  @override
  String get noWatermark => 'कोई वॉटरमार्क नहीं';

  @override
  String get cropImage => 'छवि समायोजित करें';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'हो गया';

  @override
  String get next => 'Next';

  @override
  String get addPage => 'Add Page';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get cropRotateLeft => 'बाईं ओर घुमाएं';

  @override
  String get cropRotateRight => 'दाईं ओर घुमाएं';

  @override
  String get onboardingSlide1Title => 'अति तेज़ स्कैनिंग';

  @override
  String get onboardingSlide1Body =>
      'कैमरा दस्तावेज़ों को स्वचालित रूप से पहचानता है, एक टैप और हो गया।';

  @override
  String get onboardingSlide2Title => 'तत्काल सुधार';

  @override
  String get onboardingSlide2Body =>
      'AI स्वचालित रूप से तेज़ करती है, रंग फ़िल्टर करती है, सही PDF बनाती है।';

  @override
  String get onboardingSlide3Title => 'No watermark, ever';

  @override
  String get onboardingSlide3Body =>
      'Free to use, supported by sponsors. No watermark on any file. Documents always stay on your device.';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get searchLanguage => 'भाषा खोजें...';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsQuality => 'PDF गुणवत्ता';

  @override
  String get settingsQualityCompact => 'कॉम्पैक्ट';

  @override
  String get settingsQualityBalanced => 'संतुलित';

  @override
  String get settingsQualityBest => 'सर्वश्रेष्ठ';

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
    return '$count पृष्ठ';
  }

  @override
  String get batchReviewTitle => 'पृष्ठों की समीक्षा करें';

  @override
  String batchExportButton(int count) {
    return 'PDF निर्यात करें ($count पृष्ठ)';
  }

  @override
  String get aiCleanTitle => 'AI सफाई';

  @override
  String get aiCleanProcessing => 'प्रोसेसिंग...';

  @override
  String get aiCleanUseButton => 'उपयोग करें';

  @override
  String get aiCleanHint =>
      'मूल देखने के लिए दबाए रखें · परिणाम देखने के लिए छोड़ें';

  @override
  String get exportPdf => 'PDF निर्यात करें';

  @override
  String get exportShare => 'साझा करें';

  @override
  String get exportSave => 'डिवाइस पर सहेजें';

  @override
  String get minOnePage => 'कम से कम 1 पृष्ठ होना चाहिए';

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
