// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'PDF Scanner';

  @override
  String get scan => 'Scan';

  @override
  String get scanSingle => 'Single Scan';

  @override
  String get scanBatch => 'Batch Scan';

  @override
  String get recentDocs => 'Recent Documents';

  @override
  String get noDocuments => 'Scan your first document';

  @override
  String get earnPoints => 'Earn Points';

  @override
  String get earnFree => 'Earn free points';

  @override
  String get watchAd => 'Watch ad';

  @override
  String watchAdPoints(int points) {
    return 'Watch ad · Get +${points}pts';
  }

  @override
  String get watchClip => 'Watch video clip';

  @override
  String watchClipPoints(int points) {
    return 'Watch clip · Get +${points}pts';
  }

  @override
  String yourPoints(int points) {
    return '$points pts';
  }

  @override
  String get pointsLow => 'Points low — earn more';

  @override
  String get insufficientPoints => 'Insufficient points';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      pages,
      locale: localeName,
      other: '$pages pages',
      one: '1 page',
    );
    return '$_temp0 · −${cost}pts · ${remaining}pts left';
  }

  @override
  String get exportSuccess => 'PDF exported successfully!';

  @override
  String get noWatermark => 'No watermark added';

  @override
  String pointsSpent(int cost) {
    return 'Spent: −${cost}pts';
  }

  @override
  String pointsRemaining(int points) {
    return 'Remaining: ${points}pts';
  }

  @override
  String get cropImage => 'Adjust image';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Done';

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
  String get cropRotateLeft => 'Rotate left';

  @override
  String get cropRotateRight => 'Rotate right';

  @override
  String get onboardingSlide1Title => 'Super fast scanning';

  @override
  String get onboardingSlide1Body =>
      'Camera auto-detects documents, one tap and done.';

  @override
  String get onboardingSlide2Title => 'Instant enhancement';

  @override
  String get onboardingSlide2Body =>
      'AI auto-sharpens, filters colors, produces the perfect PDF.';

  @override
  String get onboardingSlide3Title => 'Free forever';

  @override
  String get onboardingSlide3Body =>
      'No subscription. No watermark. Documents always stay on your device.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get skip => 'Skip';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get searchLanguage => 'Search language...';

  @override
  String get continueButton => 'Continue';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsAutoApprove => 'Auto-approve images';

  @override
  String get settingsAutoApproveDesc => 'Wait time before auto-approving';

  @override
  String get settingsQuality => 'PDF Quality';

  @override
  String get settingsQualityCompact => 'Compact';

  @override
  String get settingsQualityBalanced => 'Balanced';

  @override
  String get settingsQualityBest => 'Best';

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
  String get proTitle => 'Upgrade to Pro';

  @override
  String get proSubtitle => 'One-time purchase, use forever.';

  @override
  String get proFeatureAds => 'Remove all ads';

  @override
  String get proFeatureCoins => 'Unlimited points — scan without limits';

  @override
  String get proFeatureAll => 'All current and future features';

  @override
  String get proUpgradeButton => 'Upgrade to Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Restore purchases';

  @override
  String get proAlreadyPro => 'You are already Pro!';

  @override
  String get proNoHiddenTrial => 'No hidden trial. No auto-renewal.';

  @override
  String get batchScanTitle => 'Batch Scan';

  @override
  String batchScanPages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get batchAutoApprove => 'Auto-approving in a moment...';

  @override
  String get batchApprove => 'Approve';

  @override
  String get batchFinish => 'Finish';

  @override
  String get batchReviewTitle => 'Review pages';

  @override
  String batchExportButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return 'Export PDF ($_temp0)';
  }

  @override
  String get aiCleanTitle => 'AI Clean';

  @override
  String get aiCleanProcessing => 'Processing...';

  @override
  String get aiCleanUseButton => 'Use';

  @override
  String get aiCleanHint => 'Hold to see original · Release to see result';

  @override
  String get earnBalance => 'Current balance';

  @override
  String get earnShortAdTitle => 'Watch short ad (~30 sec)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pts per view';
  }

  @override
  String get earnClipTitle => 'Watch video clip (~60 sec)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pts per view';
  }

  @override
  String get earnWatchNow => 'Watch now';

  @override
  String get earnWatchClip => 'Watch clip';

  @override
  String get earnProUpsellTitle => 'Upgrade to Pro';

  @override
  String get earnProUpsellSubtitle => 'Unlimited points + remove ads';

  @override
  String get exportPdf => 'Export PDF';

  @override
  String get exportShare => 'Share';

  @override
  String get exportSave => 'Save to device';

  @override
  String get minOnePage => 'Must have at least 1 page';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
