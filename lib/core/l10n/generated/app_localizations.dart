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
  /// **'No watermark, ever'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'Free to use, supported by sponsors. No watermark on any file. Documents always stay on your device.'**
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

  /// No description provided for @settingsSubscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settingsSubscription;

  /// No description provided for @settingsSubscriptionDesc.
  ///
  /// In en, this message translates to:
  /// **'Yearly plan · unlimited scans'**
  String get settingsSubscriptionDesc;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan without limits'**
  String get paywallTitle;

  /// No description provided for @paywallTrialStatus.
  ///
  /// In en, this message translates to:
  /// **'{used} of {total} free pages used'**
  String paywallTrialStatus(int used, int total);

  /// No description provided for @paywallTrialExhausted.
  ///
  /// In en, this message translates to:
  /// **'Your {total} free pages are used up. Your saved documents stay available to view and share.'**
  String paywallTrialExhausted(int total);

  /// No description provided for @paywallFeatureUnlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited batch scans'**
  String get paywallFeatureUnlimited;

  /// No description provided for @paywallFeatureNoWatermark.
  ///
  /// In en, this message translates to:
  /// **'No watermark, ever'**
  String get paywallFeatureNoWatermark;

  /// No description provided for @paywallFeatureOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Documents stay on your device'**
  String get paywallFeatureOnDevice;

  /// No description provided for @paywallPriceYear.
  ///
  /// In en, this message translates to:
  /// **'{price} per year'**
  String paywallPriceYear(String price);

  /// No description provided for @paywallSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for {price} / year'**
  String paywallSubscribe(String price);

  /// No description provided for @paywallTerms.
  ///
  /// In en, this message translates to:
  /// **'Yearly subscription, billed once a year to your App Store or Google Play account when you confirm. It renews automatically every year at the same price unless you cancel at least 24 hours before the current period ends. Manage or cancel any time in your store account settings.'**
  String get paywallTerms;

  /// No description provided for @paywallRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get paywallRestore;

  /// No description provided for @paywallRestored.
  ///
  /// In en, this message translates to:
  /// **'Subscription restored.'**
  String get paywallRestored;

  /// No description provided for @paywallRestoreNone.
  ///
  /// In en, this message translates to:
  /// **'No active subscription found for this account.'**
  String get paywallRestoreNone;

  /// No description provided for @paywallPriceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Price unavailable. Check your connection and try again.'**
  String get paywallPriceUnavailable;

  /// No description provided for @paywallRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paywallRetry;

  /// No description provided for @paywallPurchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not complete. Please try again.'**
  String get paywallPurchaseFailed;

  /// No description provided for @paywallActive.
  ///
  /// In en, this message translates to:
  /// **'Your yearly subscription is active.'**
  String get paywallActive;

  /// No description provided for @paywallPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get paywallPrivacy;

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

  /// No description provided for @batchScanPages.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 page} other{{count} pages}}'**
  String batchScanPages(int count);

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

  /// No description provided for @discardBatchTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Discard 1 scanned page?} other{Discard {count} scanned pages?}}'**
  String discardBatchTitle(int count);

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @exportQualitySection.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get exportQualitySection;

  /// No description provided for @exportSummarySection.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get exportSummarySection;

  /// No description provided for @exportPagesLabel.
  ///
  /// In en, this message translates to:
  /// **'Pages'**
  String get exportPagesLabel;

  /// No description provided for @exportEstimatedSize.
  ///
  /// In en, this message translates to:
  /// **'Estimated size'**
  String get exportEstimatedSize;

  /// No description provided for @exportSaveAndShare.
  ///
  /// In en, this message translates to:
  /// **'Save & Share'**
  String get exportSaveAndShare;

  /// No description provided for @exportBuilding.
  ///
  /// In en, this message translates to:
  /// **'Creating PDF…'**
  String get exportBuilding;

  /// No description provided for @exportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed. Please try again.'**
  String get exportFailed;

  /// No description provided for @presetBest.
  ///
  /// In en, this message translates to:
  /// **'Best Quality'**
  String get presetBest;

  /// No description provided for @presetBalanced.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get presetBalanced;

  /// No description provided for @presetSmall.
  ///
  /// In en, this message translates to:
  /// **'Small File'**
  String get presetSmall;

  /// No description provided for @presetEmail.
  ///
  /// In en, this message translates to:
  /// **'Email Size'**
  String get presetEmail;

  /// No description provided for @presetTotalCaption.
  ///
  /// In en, this message translates to:
  /// **'~{size} total'**
  String presetTotalCaption(String size);

  /// No description provided for @splitHere.
  ///
  /// In en, this message translates to:
  /// **'Split here'**
  String get splitHere;

  /// No description provided for @splitNewFile.
  ///
  /// In en, this message translates to:
  /// **'New file starts here'**
  String get splitNewFile;

  /// No description provided for @exportFiles.
  ///
  /// In en, this message translates to:
  /// **'Export {count} PDF files'**
  String exportFiles(int count);

  /// No description provided for @pdfFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count} PDF files'**
  String pdfFileCount(int count);

  /// No description provided for @presetUnder2mb.
  ///
  /// In en, this message translates to:
  /// **'Under 2 MB'**
  String get presetUnder2mb;

  /// No description provided for @presetUnder5mb.
  ///
  /// In en, this message translates to:
  /// **'Under 5 MB'**
  String get presetUnder5mb;

  /// No description provided for @presetCapCaption.
  ///
  /// In en, this message translates to:
  /// **'Limit per file'**
  String get presetCapCaption;

  /// No description provided for @sizeLimitMissed.
  ///
  /// In en, this message translates to:
  /// **'Too many pages to fit the size limit. Split into more files.'**
  String get sizeLimitMissed;

  /// No description provided for @sponsorLabel.
  ///
  /// In en, this message translates to:
  /// **'Ad · Sponsored'**
  String get sponsorLabel;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsAboutText.
  ///
  /// In en, this message translates to:
  /// **'Free PDF Scanner is free to use and supported by sponsors. Every PDF is exported without a watermark, and your documents stay on your device. We may add paid features in the future; we will tell you in the app first.'**
  String get settingsAboutText;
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
