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
  String get earnPoints => 'अंक अर्जित करें';

  @override
  String get earnFree => 'मुफ्त में अंक अर्जित करें';

  @override
  String get watchAd => 'विज्ञापन देखें';

  @override
  String watchAdPoints(int points) {
    return 'विज्ञापन देखें · +$pointsअंक पाएं';
  }

  @override
  String get watchClip => 'वीडियो देखें';

  @override
  String watchClipPoints(int points) {
    return 'क्लिप देखें · +$pointsअंक पाएं';
  }

  @override
  String yourPoints(int points) {
    return '$points अंक';
  }

  @override
  String get pointsLow => 'कम अंक — और अर्जित करें';

  @override
  String get insufficientPoints => 'अपर्याप्त अंक';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages पृष्ठ · −$costअंक · शेष $remainingअंक';
  }

  @override
  String get exportSuccess => 'PDF सफलतापूर्वक निर्यात हुई!';

  @override
  String get noWatermark => 'कोई वॉटरमार्क नहीं';

  @override
  String pointsSpent(int cost) {
    return 'खर्च: −$costअंक';
  }

  @override
  String pointsRemaining(int points) {
    return 'शेष: $pointsअंक';
  }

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
  String get sponsored => 'Sponsored';

  @override
  String get adLoading => 'Ad loading...';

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
  String get onboardingSlide3Title => 'हमेशा के लिए मुफ्त';

  @override
  String get onboardingSlide3Body =>
      'कोई सदस्यता नहीं। कोई वॉटरमार्क नहीं। दस्तावेज़ हमेशा आपके डिवाइस पर।';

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
  String get settingsAutoApprove => 'छवियों को स्वचालित रूप से अनुमोदित करें';

  @override
  String get settingsAutoApproveDesc =>
      'स्वचालित अनुमोदन से पहले प्रतीक्षा समय';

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
  String get settingsRemoveAds => 'Remove Ads';

  @override
  String get settingsRemoveAdsDesc => 'One-time purchase · No subscription';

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
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'Pro में अपग्रेड करें';

  @override
  String get proSubtitle => 'एक बार खरीदें, हमेशा के लिए उपयोग करें।';

  @override
  String get proFeatureAds => 'सभी विज्ञापन हटाएं';

  @override
  String get proFeatureCoins => 'असीमित अंक — असीमित स्कैन';

  @override
  String get proFeatureAll => 'सभी वर्तमान और भविष्य की सुविधाएं';

  @override
  String get proUpgradeButton => 'Pro में अपग्रेड करें — \$2.99';

  @override
  String get proRestorePurchases => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get proAlreadyPro => 'आप पहले से Pro उपयोगकर्ता हैं!';

  @override
  String get proNoHiddenTrial =>
      'कोई छुपा ट्रायल नहीं। कोई स्वचालित नवीनीकरण नहीं।';

  @override
  String get batchScanTitle => 'बैच स्कैन';

  @override
  String batchScanPages(int count) {
    return '$count पृष्ठ';
  }

  @override
  String get batchAutoApprove => 'कुछ ही देर में स्वचालित अनुमोदन...';

  @override
  String get batchApprove => 'अनुमोदित करें';

  @override
  String get batchFinish => 'समाप्त करें';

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
  String get earnBalance => 'वर्तमान बैलेंस';

  @override
  String get earnShortAdTitle => 'छोटा विज्ञापन देखें (~30 सेकंड)';

  @override
  String earnShortAdSubtitle(int points) {
    return 'प्रति व्यू +$pointsअंक';
  }

  @override
  String get earnClipTitle => 'वीडियो क्लिप देखें (~60 सेकंड)';

  @override
  String earnClipSubtitle(int points) {
    return 'प्रति व्यू +$pointsअंक';
  }

  @override
  String get earnWatchNow => 'अभी देखें';

  @override
  String get earnWatchClip => 'क्लिप देखें';

  @override
  String get earnProUpsellTitle => 'Pro में अपग्रेड करें';

  @override
  String get earnProUpsellSubtitle => 'असीमित अंक + कोई विज्ञापन नहीं';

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
}
