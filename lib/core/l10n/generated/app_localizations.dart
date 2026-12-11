import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('nl'),
    Locale('pt'),
    Locale('ru'),
    Locale('th'),
    Locale('tr'),
    Locale('vi'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'PDF Scanner'**
  String get appName;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @scanSingle.
  ///
  /// In en, this message translates to:
  /// **'Single Scan'**
  String get scanSingle;

  /// No description provided for @scanBatch.
  ///
  /// In en, this message translates to:
  /// **'Batch Scan'**
  String get scanBatch;

  /// No description provided for @recentDocs.
  ///
  /// In en, this message translates to:
  /// **'Recent Documents'**
  String get recentDocs;

  /// No description provided for @noDocuments.
  ///
  /// In en, this message translates to:
  /// **'Scan your first document'**
  String get noDocuments;

  /// No description provided for @earnPoints.
  ///
  /// In en, this message translates to:
  /// **'Earn Points'**
  String get earnPoints;

  /// No description provided for @earnFree.
  ///
  /// In en, this message translates to:
  /// **'Earn free points'**
  String get earnFree;

  /// No description provided for @watchAd.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get watchAd;

  /// No description provided for @watchAdPoints.
  ///
  /// In en, this message translates to:
  /// **'Watch ad · Get +{points}pts'**
  String watchAdPoints(int points);

  /// No description provided for @watchClip.
  ///
  /// In en, this message translates to:
  /// **'Watch video clip'**
  String get watchClip;

  /// No description provided for @watchClipPoints.
  ///
  /// In en, this message translates to:
  /// **'Watch clip · Get +{points}pts'**
  String watchClipPoints(int points);

  /// No description provided for @yourPoints.
  ///
  /// In en, this message translates to:
  /// **'{points} pts'**
  String yourPoints(int points);

  /// No description provided for @pointsLow.
  ///
  /// In en, this message translates to:
  /// **'Points low — earn more'**
  String get pointsLow;

  /// No description provided for @insufficientPoints.
  ///
  /// In en, this message translates to:
  /// **'Insufficient points'**
  String get insufficientPoints;

  /// No description provided for @deductPreview.
  ///
  /// In en, this message translates to:
  /// **'{pages, plural, =1{1 page} other{{pages} pages}} · −{cost}pts · {remaining}pts left'**
  String deductPreview(int pages, int cost, int remaining);

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'PDF exported successfully!'**
  String get exportSuccess;

  /// No description provided for @noWatermark.
  ///
  /// In en, this message translates to:
  /// **'No watermark added'**
  String get noWatermark;

  /// No description provided for @pointsSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent: −{cost}pts'**
  String pointsSpent(int cost);

  /// No description provided for @pointsRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {points}pts'**
  String pointsRemaining(int points);

  /// No description provided for @cropImage.
  ///
  /// In en, this message translates to:
  /// **'Adjust image'**
  String get cropImage;

  /// No description provided for @cropImagePage.
  ///
  /// In en, this message translates to:
  /// **'Adjust image ({current}/{total})'**
  String cropImagePage(int current, int total);

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @addPage.
  ///
  /// In en, this message translates to:
  /// **'Add Page'**
  String get addPage;

  /// No description provided for @pageN.
  ///
  /// In en, this message translates to:
  /// **'Page {n}'**
  String pageN(int n);

  /// No description provided for @sponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get sponsored;

  /// No description provided for @adLoading.
  ///
  /// In en, this message translates to:
  /// **'Ad loading...'**
  String get adLoading;

  /// No description provided for @cropRotateLeft.
  ///
  /// In en, this message translates to:
  /// **'Rotate left'**
  String get cropRotateLeft;

  /// No description provided for @cropRotateRight.
  ///
  /// In en, this message translates to:
  /// **'Rotate right'**
  String get cropRotateRight;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Super fast scanning'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Body.
  ///
  /// In en, this message translates to:
  /// **'Camera auto-detects documents, one tap and done.'**
  String get onboardingSlide1Body;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Instant enhancement'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Body.
  ///
  /// In en, this message translates to:
  /// **'AI auto-sharpens, filters colors, produces the perfect PDF.'**
  String get onboardingSlide2Body;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Free forever'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'No subscription. No watermark. Documents always stay on your device.'**
  String get onboardingSlide3Body;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @searchLanguage.
  ///
  /// In en, this message translates to:
  /// **'Search language...'**
  String get searchLanguage;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsAutoApprove.
  ///
  /// In en, this message translates to:
  /// **'Auto-approve images'**
  String get settingsAutoApprove;

  /// No description provided for @settingsAutoApproveDesc.
  ///
  /// In en, this message translates to:
  /// **'Wait time before auto-approving'**
  String get settingsAutoApproveDesc;

  /// No description provided for @settingsQuality.
  ///
  /// In en, this message translates to:
  /// **'PDF Quality'**
  String get settingsQuality;

  /// No description provided for @settingsQualityCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get settingsQualityCompact;

  /// No description provided for @settingsQualityBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get settingsQualityBalanced;

  /// No description provided for @settingsQualityBest.
  ///
  /// In en, this message translates to:
  /// **'Best'**
  String get settingsQualityBest;

  /// No description provided for @settingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferences;

  /// No description provided for @settingsPremiumSection.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get settingsPremiumSection;

  /// No description provided for @settingsLegal.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get settingsLegal;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsRemoveAds.
  ///
  /// In en, this message translates to:
  /// **'Remove Ads'**
  String get settingsRemoveAds;

  /// No description provided for @settingsRemoveAdsDesc.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase · No subscription'**
  String get settingsRemoveAdsDesc;

  /// No description provided for @settingsPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicy;

  /// No description provided for @settingsContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get settingsContactSupport;

  /// No description provided for @settingsEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'Email copied to clipboard'**
  String get settingsEmailCopied;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @document.
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get document;

  /// No description provided for @documentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Document not found'**
  String get documentNotFound;

  /// No description provided for @deleteDocTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete document?'**
  String get deleteDocTitle;

  /// No description provided for @deleteDocBody.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" permanently.'**
  String deleteDocBody(String name);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @pageCaptured.
  ///
  /// In en, this message translates to:
  /// **'Page captured'**
  String get pageCaptured;

  /// No description provided for @proTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get proTitle;

  /// No description provided for @proSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One-time purchase, use forever.'**
  String get proSubtitle;

  /// No description provided for @proFeatureAds.
  ///
  /// In en, this message translates to:
  /// **'Remove all ads'**
  String get proFeatureAds;

  /// No description provided for @proFeatureCoins.
  ///
  /// In en, this message translates to:
  /// **'Unlimited points — scan without limits'**
  String get proFeatureCoins;

  /// No description provided for @proFeatureAll.
  ///
  /// In en, this message translates to:
  /// **'All current and future features'**
  String get proFeatureAll;

  /// No description provided for @proUpgradeButton.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro — \$2.99'**
  String get proUpgradeButton;

  /// No description provided for @proRestorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get proRestorePurchases;

  /// No description provided for @proAlreadyPro.
  ///
  /// In en, this message translates to:
  /// **'You are already Pro!'**
  String get proAlreadyPro;

  /// No description provided for @proNoHiddenTrial.
  ///
  /// In en, this message translates to:
  /// **'No hidden trial. No auto-renewal.'**
  String get proNoHiddenTrial;

  /// No description provided for @batchScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Batch Scan'**
  String get batchScanTitle;

  /// No description provided for @batchScanPages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String batchScanPages(int count);

  /// No description provided for @batchAutoApprove.
  ///
  /// In en, this message translates to:
  /// **'Auto-approving in a moment...'**
  String get batchAutoApprove;

  /// No description provided for @batchApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get batchApprove;

  /// No description provided for @batchFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get batchFinish;

  /// No description provided for @batchReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review pages'**
  String get batchReviewTitle;

  /// No description provided for @batchExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export PDF ({count, plural, =1{1 page} other{{count} pages}})'**
  String batchExportButton(int count);

  /// No description provided for @aiCleanTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Clean'**
  String get aiCleanTitle;

  /// No description provided for @aiCleanProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get aiCleanProcessing;

  /// No description provided for @aiCleanUseButton.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get aiCleanUseButton;

  /// No description provided for @aiCleanHint.
  ///
  /// In en, this message translates to:
  /// **'Hold to see original · Release to see result'**
  String get aiCleanHint;

  /// No description provided for @earnBalance.
  ///
  /// In en, this message translates to:
  /// **'Current balance'**
  String get earnBalance;

  /// No description provided for @earnShortAdTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch short ad (~30 sec)'**
  String get earnShortAdTitle;

  /// No description provided for @earnShortAdSubtitle.
  ///
  /// In en, this message translates to:
  /// **'+{points}pts per view'**
  String earnShortAdSubtitle(int points);

  /// No description provided for @earnClipTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch video clip (~60 sec)'**
  String get earnClipTitle;

  /// No description provided for @earnClipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'+{points}pts per view'**
  String earnClipSubtitle(int points);

  /// No description provided for @earnWatchNow.
  ///
  /// In en, this message translates to:
  /// **'Watch now'**
  String get earnWatchNow;

  /// No description provided for @earnWatchClip.
  ///
  /// In en, this message translates to:
  /// **'Watch clip'**
  String get earnWatchClip;

  /// No description provided for @earnProUpsellTitle.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get earnProUpsellTitle;

  /// No description provided for @earnProUpsellSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited points + remove ads'**
  String get earnProUpsellSubtitle;

  /// No description provided for @exportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get exportPdf;

  /// No description provided for @exportShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get exportShare;

  /// No description provided for @exportSave.
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get exportSave;

  /// No description provided for @minOnePage.
  ///
  /// In en, this message translates to:
  /// **'Must have at least 1 page'**
  String get minOnePage;

  /// No description provided for @scanFailed.
  ///
  /// In en, this message translates to:
  /// **'Scan failed. Please try again.'**
  String get scanFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'id',
        'it',
        'ja',
        'ko',
        'nl',
        'pt',
        'ru',
        'th',
        'tr',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
