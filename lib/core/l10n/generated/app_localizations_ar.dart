// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ماسح PDF';

  @override
  String get scan => 'مسح';

  @override
  String get scanSingle => 'مسح منفرد';

  @override
  String get scanBatch => 'مسح دفعي';

  @override
  String get recentDocs => 'المستندات الأخيرة';

  @override
  String get noDocuments => 'امسح مستندك الأول';

  @override
  String get exportSuccess => 'تم تصدير PDF بنجاح!';

  @override
  String get noWatermark => 'بدون علامة مائية';

  @override
  String get cropImage => 'ضبط الصورة';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'تم';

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
  String get cropRotateLeft => 'تدوير لليسار';

  @override
  String get cropRotateRight => 'تدوير لليمين';

  @override
  String get onboardingSlide1Title => 'مسح فائق السرعة';

  @override
  String get onboardingSlide1Body =>
      'تكتشف الكاميرا المستندات تلقائياً، لمسة واحدة وانتهى.';

  @override
  String get onboardingSlide2Title => 'تحسين فوري';

  @override
  String get onboardingSlide2Body =>
      'يُحسّن الذكاء الاصطناعي الصورة تلقائياً، يُصفّي الألوان، ينتج PDF مثالياً.';

  @override
  String get onboardingSlide3Title => 'مجاني للأبد';

  @override
  String get onboardingSlide3Body =>
      'بدون اشتراك. بدون علامة مائية. المستندات دائماً على جهازك.';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get skip => 'تخطي';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get searchLanguage => 'البحث عن لغة...';

  @override
  String get continueButton => 'متابعة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsQuality => 'جودة PDF';

  @override
  String get settingsQualityCompact => 'مضغوط';

  @override
  String get settingsQualityBalanced => 'متوازن';

  @override
  String get settingsQualityBest => 'الأفضل';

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
  String batchScanPages(int count) {
    return '$count صفحات';
  }

  @override
  String get batchReviewTitle => 'مراجعة الصفحات';

  @override
  String batchExportButton(int count) {
    return 'تصدير PDF ($count صفحات)';
  }

  @override
  String get aiCleanTitle => 'تنظيف AI';

  @override
  String get aiCleanProcessing => 'جارٍ المعالجة...';

  @override
  String get aiCleanUseButton => 'استخدام';

  @override
  String get aiCleanHint => 'اضغط مطولاً لرؤية الأصل · اترك لرؤية النتيجة';

  @override
  String get exportPdf => 'تصدير PDF';

  @override
  String get exportShare => 'مشاركة';

  @override
  String get exportSave => 'حفظ على الجهاز';

  @override
  String get minOnePage => 'يجب أن تكون هناك صفحة واحدة على الأقل';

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
}
