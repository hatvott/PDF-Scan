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
  String get earnPoints => 'كسب النقاط';

  @override
  String get earnFree => 'اكسب نقاطاً مجاناً';

  @override
  String get watchAd => 'مشاهدة إعلان';

  @override
  String watchAdPoints(int points) {
    return 'مشاهدة إعلان · احصل على +$pointsنقطة';
  }

  @override
  String get watchClip => 'مشاهدة مقطع';

  @override
  String watchClipPoints(int points) {
    return 'مشاهدة مقطع · احصل على +$pointsنقطة';
  }

  @override
  String yourPoints(int points) {
    return '$points نقطة';
  }

  @override
  String get pointsLow => 'النقاط منخفضة — اكسب المزيد';

  @override
  String get insufficientPoints => 'نقاط غير كافية';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages صفحات · −$costنقطة · متبقٍّ $remainingنقطة';
  }

  @override
  String get exportSuccess => 'تم تصدير PDF بنجاح!';

  @override
  String get noWatermark => 'بدون علامة مائية';

  @override
  String pointsSpent(int cost) {
    return 'المُنفق: −$costنقطة';
  }

  @override
  String pointsRemaining(int points) {
    return 'المتبقي: $pointsنقطة';
  }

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
  String get settingsAutoApprove => 'الموافقة التلقائية على الصور';

  @override
  String get settingsAutoApproveDesc => 'وقت الانتظار قبل الموافقة التلقائية';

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
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'الترقية إلى Pro';

  @override
  String get proSubtitle => 'شراء لمرة واحدة، استخدام إلى الأبد.';

  @override
  String get proFeatureAds => 'إزالة جميع الإعلانات';

  @override
  String get proFeatureCoins => 'نقاط غير محدودة — مسح غير محدود';

  @override
  String get proFeatureAll => 'جميع الميزات الحالية والمستقبلية';

  @override
  String get proUpgradeButton => 'الترقية إلى Pro — \$2.99';

  @override
  String get proRestorePurchases => 'استعادة المشتريات';

  @override
  String get proAlreadyPro => 'أنت بالفعل مستخدم Pro!';

  @override
  String get proNoHiddenTrial => 'لا تجربة مخفية. لا تجديد تلقائي.';

  @override
  String get batchScanTitle => 'المسح الدفعي';

  @override
  String batchScanPages(int count) {
    return '$count صفحات';
  }

  @override
  String get batchAutoApprove => 'موافقة تلقائية قريباً...';

  @override
  String get batchApprove => 'موافقة';

  @override
  String get batchFinish => 'إنهاء';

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
  String get earnBalance => 'الرصيد الحالي';

  @override
  String get earnShortAdTitle => 'مشاهدة إعلان قصير (~30 ثانية)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+$pointsنقطة لكل مشاهدة';
  }

  @override
  String get earnClipTitle => 'مشاهدة مقطع فيديو (~60 ثانية)';

  @override
  String earnClipSubtitle(int points) {
    return '+$pointsنقطة لكل مشاهدة';
  }

  @override
  String get earnWatchNow => 'شاهد الآن';

  @override
  String get earnWatchClip => 'شاهد المقطع';

  @override
  String get earnProUpsellTitle => 'الترقية إلى Pro';

  @override
  String get earnProUpsellSubtitle => 'نقاط غير محدودة + بدون إعلانات';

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
}
