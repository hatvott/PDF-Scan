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

  /// No description provided for @importGallery.
  ///
  /// In en, this message translates to:
  /// **'Import from gallery'**
  String get importGallery;

  /// No description provided for @aiClean.
  ///
  /// In en, this message translates to:
  /// **'AI Clean'**
  String get aiClean;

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
  /// **'No watermark'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'Free to use. No watermark on any file. Documents always stay on your device.'**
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
  /// **'Advanced plan'**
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
  /// **'Advanced AI tools on your device'**
  String get paywallFeatureUnlimited;

  /// No description provided for @paywallFeatureNoWatermark.
  ///
  /// In en, this message translates to:
  /// **'No watermark'**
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
  /// **'Try free for 7 days, then {price} / year'**
  String paywallSubscribe(String price);

  /// No description provided for @paywallTerms.
  ///
  /// In en, this message translates to:
  /// **'7-day free trial, then a yearly subscription (about \$20 per year; the exact price is shown by your store) billed to your App Store or Google Play account. It renews automatically every year at the same price unless you cancel at least 24 hours before the trial or the current period ends. Manage or cancel any time in your store account settings.'**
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

  /// No description provided for @paywallTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get paywallTermsLink;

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

  /// No description provided for @exportOptions.
  ///
  /// In en, this message translates to:
  /// **'Export options'**
  String get exportOptions;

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

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsAboutText.
  ///
  /// In en, this message translates to:
  /// **'Scanee is free for the basics: every PDF is exported without a watermark, and your documents stay on your device. If the app helps you, you can support the author with an optional tip. An advanced plan with on-device AI tools may be offered later; we will tell you in the app first. Developer: VHS.'**
  String get settingsAboutText;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyTitle;

  /// No description provided for @privacyCard1Title.
  ///
  /// In en, this message translates to:
  /// **'Your documents stay on your device'**
  String get privacyCard1Title;

  /// No description provided for @privacyCard1Body.
  ///
  /// In en, this message translates to:
  /// **'Scans and PDFs are stored on your device. We do not upload them to a server and we do not analyse their content. A document leaves your device only when you tap Share.'**
  String get privacyCard1Body;

  /// No description provided for @privacyCard2Title.
  ///
  /// In en, this message translates to:
  /// **'No personal tracking'**
  String get privacyCard2Title;

  /// No description provided for @privacyCard2Body.
  ///
  /// In en, this message translates to:
  /// **'We do not collect your name, email, location or document content. The app sends only the technical data described below, tied to a random installation ID that is not linked to your name, email or any account.'**
  String get privacyCard2Body;

  /// No description provided for @privacyCard3Title.
  ///
  /// In en, this message translates to:
  /// **'We do not sell data'**
  String get privacyCard3Title;

  /// No description provided for @privacyCard3Body.
  ///
  /// In en, this message translates to:
  /// **'We do not sell or trade data. We use only the technical processors listed below.'**
  String get privacyCard3Body;

  /// No description provided for @privacyFullPolicy.
  ///
  /// In en, this message translates to:
  /// **'Full policy'**
  String get privacyFullPolicy;

  /// No description provided for @privacySec1Title.
  ///
  /// In en, this message translates to:
  /// **'Crash reports (Firebase Crashlytics)'**
  String get privacySec1Title;

  /// No description provided for @privacySec1Body.
  ///
  /// In en, this message translates to:
  /// **'When the app fails, Firebase Crashlytics (Google) receives a crash report: the error trace, device model, operating system version, app version and a random installation ID (Installation UUID and Firebase installation ID). This ID is not linked to your name, email or account. Crash data is kept for up to 90 days.'**
  String get privacySec1Body;

  /// No description provided for @privacySec2Title.
  ///
  /// In en, this message translates to:
  /// **'Remote configuration (Firebase Remote Config)'**
  String get privacySec2Title;

  /// No description provided for @privacySec2Body.
  ///
  /// In en, this message translates to:
  /// **'Each time the app opens it fetches settings from Firebase Remote Config (Google). To do this Google receives the Firebase installation ID, country code, language, time zone, operating system version and app ID.'**
  String get privacySec2Body;

  /// No description provided for @privacySec3Title.
  ///
  /// In en, this message translates to:
  /// **'Your documents'**
  String get privacySec3Title;

  /// No description provided for @privacySec3Body.
  ///
  /// In en, this message translates to:
  /// **'All scans and PDFs are stored in the app\'s private storage on your device. They are not synced to any cloud. They leave your device only when you choose Share, and then they go to the app you pick. Deleting a document or uninstalling the app removes it from your device.'**
  String get privacySec3Body;

  /// No description provided for @privacySec4Title.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get privacySec4Title;

  /// No description provided for @privacySec4Body.
  ///
  /// In en, this message translates to:
  /// **'The app asks for camera access only to scan documents.'**
  String get privacySec4Body;

  /// No description provided for @privacySec5Title.
  ///
  /// In en, this message translates to:
  /// **'Who processes data for us'**
  String get privacySec5Title;

  /// No description provided for @privacySec5Body.
  ///
  /// In en, this message translates to:
  /// **'Google (Firebase Crashlytics and Remote Config) and RevenueCat (which manages tips and subscriptions and receives an anonymous user ID plus purchase status, not your name or payment details) process data on our behalf; Apple and Google process payments as independent parties. Its servers may be outside Vietnam. We do not use an advertising network and we do not share data with third parties for advertising.'**
  String get privacySec5Body;

  /// No description provided for @privacySec6Title.
  ///
  /// In en, this message translates to:
  /// **'Free to use, tips and the advanced plan'**
  String get privacySec6Title;

  /// No description provided for @privacySec6Body.
  ///
  /// In en, this message translates to:
  /// **'The basic features are free. You can leave an optional tip (2, 5, 10 or 20 USD) and unlock nothing in return; the payment is handled by the App Store or Google Play and we do not receive your payment details. An advanced plan may be offered later as a yearly subscription with a 7-day free trial, also handled by the store; if so, the app and this policy will be updated and you will be told beforehand. There is no advertising network in the app.'**
  String get privacySec6Body;

  /// No description provided for @privacySec7Title.
  ///
  /// In en, this message translates to:
  /// **'How long we keep data'**
  String get privacySec7Title;

  /// No description provided for @privacySec7Body.
  ///
  /// In en, this message translates to:
  /// **'Documents: until you delete them or uninstall the app. Crash data: up to 90 days.'**
  String get privacySec7Body;

  /// No description provided for @privacySec8Title.
  ///
  /// In en, this message translates to:
  /// **'Your rights'**
  String get privacySec8Title;

  /// No description provided for @privacySec8Body.
  ///
  /// In en, this message translates to:
  /// **'You may ask to access, correct or delete data about you, withdraw consent, object to processing, or complain about how it is handled. Send your request to the contact below; we reply within 2 working days. Because the data is tied only to a random installation ID, we may ask you for that ID to find it.'**
  String get privacySec8Body;

  /// No description provided for @privacySec9Title.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get privacySec9Title;

  /// No description provided for @privacySec9Body.
  ///
  /// In en, this message translates to:
  /// **'The app is not directed at children under 16.'**
  String get privacySec9Body;

  /// No description provided for @privacySec10Title.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacySec10Title;

  /// No description provided for @privacySec10Body.
  ///
  /// In en, this message translates to:
  /// **'For questions about this policy or to exercise your rights, contact: {email}'**
  String privacySec10Body(String email);

  /// No description provided for @privacyController.
  ///
  /// In en, this message translates to:
  /// **'Operated by: {name}'**
  String privacyController(String name);

  /// No description provided for @privacyLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: 12 Dec 2026'**
  String get privacyLastUpdated;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsTitle;

  /// No description provided for @termsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Draft - last updated: 12 Dec 2026'**
  String get termsLastUpdated;

  /// No description provided for @settingsTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settingsTerms;

  /// No description provided for @termsSec1Title.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get termsSec1Title;

  /// No description provided for @termsSec1Body.
  ///
  /// In en, this message translates to:
  /// **'Scanee scans documents with your camera and creates PDFs stored on your device. The basic features are free. You may leave an optional tip (2, 5, 10 or 20 USD); it is a voluntary gift to the author, not a charity donation, unlocks nothing, and is non-refundable except as the App Store or Google Play rules provide. An advanced plan (20 USD per year, 7-day free trial) may be added later. If offered, it renews automatically each year unless you cancel at least 24 hours before the period ends in your App Store or Google Play subscription settings; refunds follow the store\'s policy. We will notify you in the app before it starts.'**
  String get termsSec1Body;

  /// No description provided for @termsSec2Title.
  ///
  /// In en, this message translates to:
  /// **'Your documents'**
  String get termsSec2Title;

  /// No description provided for @termsSec2Body.
  ///
  /// In en, this message translates to:
  /// **'You keep all rights to your documents. They are stored on your device and leave it only when you choose Share. You are responsible for what you scan and share and for having the right to scan it.'**
  String get termsSec2Body;

  /// No description provided for @termsSec3Title.
  ///
  /// In en, this message translates to:
  /// **'Acceptable use'**
  String get termsSec3Title;

  /// No description provided for @termsSec3Body.
  ///
  /// In en, this message translates to:
  /// **'Do not use the app to break the law or others\' rights.'**
  String get termsSec3Body;

  /// No description provided for @termsSec4Title.
  ///
  /// In en, this message translates to:
  /// **'No warranty'**
  String get termsSec4Title;

  /// No description provided for @termsSec4Body.
  ///
  /// In en, this message translates to:
  /// **'The app is provided \"as is\". Back up important documents.'**
  String get termsSec4Body;

  /// No description provided for @termsSec5Title.
  ///
  /// In en, this message translates to:
  /// **'Liability'**
  String get termsSec5Title;

  /// No description provided for @termsSec5Body.
  ///
  /// In en, this message translates to:
  /// **'To the extent permitted by law, we are not liable for indirect damages or data loss caused by your device.'**
  String get termsSec5Body;

  /// No description provided for @termsSec6Title.
  ///
  /// In en, this message translates to:
  /// **'Changes'**
  String get termsSec6Title;

  /// No description provided for @termsSec6Body.
  ///
  /// In en, this message translates to:
  /// **'We may update these terms; material changes are announced in the app.'**
  String get termsSec6Body;

  /// No description provided for @termsSec7Title.
  ///
  /// In en, this message translates to:
  /// **'Governing law'**
  String get termsSec7Title;

  /// No description provided for @termsSec7Body.
  ///
  /// In en, this message translates to:
  /// **'Vietnam.'**
  String get termsSec7Body;

  /// No description provided for @donateTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip the author'**
  String get donateTitle;

  /// No description provided for @donateBody.
  ///
  /// In en, this message translates to:
  /// **'Scanee is made by one person. If it helps you, you can leave a tip. It is a tip to the developer, not a charitable donation, and it unlocks nothing.'**
  String get donateBody;

  /// No description provided for @donateCardText.
  ///
  /// In en, this message translates to:
  /// **'Scanee is made by one person. If the app helps you, you can tip the author \$2, \$5, \$10 or \$20. Optional, not a charitable donation, unlocks nothing.'**
  String get donateCardText;

  /// No description provided for @donateCardButton.
  ///
  /// In en, this message translates to:
  /// **'Tip the author'**
  String get donateCardButton;

  /// No description provided for @donateNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get donateNotNow;

  /// No description provided for @donateThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support!'**
  String get donateThanks;

  /// No description provided for @donateUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Support is not available right now. Please try again later.'**
  String get donateUnavailable;

  /// No description provided for @settingsDonate.
  ///
  /// In en, this message translates to:
  /// **'Tip the author'**
  String get settingsDonate;

  /// No description provided for @paywallIntro.
  ///
  /// In en, this message translates to:
  /// **'The basics stay free: batch scan, split files, compress, no watermark. The advanced plan adds AI tools that run on your device.'**
  String get paywallIntro;

  /// No description provided for @launchPrefsTitle.
  ///
  /// In en, this message translates to:
  /// **'Start scanning as soon as the app opens?'**
  String get launchPrefsTitle;

  /// No description provided for @launchPrefsCameraTitle.
  ///
  /// In en, this message translates to:
  /// **'Open the camera when the app starts'**
  String get launchPrefsCameraTitle;

  /// No description provided for @launchPrefsCameraDesc.
  ///
  /// In en, this message translates to:
  /// **'Go straight to the camera, skipping the home screen.'**
  String get launchPrefsCameraDesc;

  /// No description provided for @launchPrefsBatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Open batch scan when the app starts'**
  String get launchPrefsBatchTitle;

  /// No description provided for @launchPrefsBatchDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan many pages in a row. Takes priority over the camera if both are on.'**
  String get launchPrefsBatchDesc;

  /// No description provided for @crashReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Send crash reports'**
  String get crashReportsTitle;

  /// No description provided for @crashReportsDesc.
  ///
  /// In en, this message translates to:
  /// **'Off by default. When on, crash traces go to Firebase Crashlytics to help fix bugs. No document content is sent.'**
  String get crashReportsDesc;

  /// No description provided for @launchPrefsHint.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Settings.'**
  String get launchPrefsHint;

  /// No description provided for @launchPrefsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get launchPrefsDone;

  /// No description provided for @settingsLaunchSection.
  ///
  /// In en, this message translates to:
  /// **'When the app opens'**
  String get settingsLaunchSection;

  /// No description provided for @moreAppsTitle.
  ///
  /// In en, this message translates to:
  /// **'More apps from VHS'**
  String get moreAppsTitle;

  /// No description provided for @moreAppsIntro.
  ///
  /// In en, this message translates to:
  /// **'Scanee is made by VHS. Here are the other VHS apps.'**
  String get moreAppsIntro;

  /// No description provided for @moreAppsEmpty.
  ///
  /// In en, this message translates to:
  /// **'More apps are coming soon.'**
  String get moreAppsEmpty;

  /// No description provided for @moreAppsOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get moreAppsOpen;

  /// No description provided for @settingsMoreApps.
  ///
  /// In en, this message translates to:
  /// **'More apps from VHS'**
  String get settingsMoreApps;

  /// No description provided for @communityTitle.
  ///
  /// In en, this message translates to:
  /// **'Spread the word'**
  String get communityTitle;

  /// No description provided for @communityBody.
  ///
  /// In en, this message translates to:
  /// **'Share Scanee with a friend or leave a rating to help others find it.'**
  String get communityBody;

  /// No description provided for @communityShare.
  ///
  /// In en, this message translates to:
  /// **'Share Scanee'**
  String get communityShare;

  /// No description provided for @communityRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get communityRate;

  /// No description provided for @communityJoin.
  ///
  /// In en, this message translates to:
  /// **'Join the VHS community'**
  String get communityJoin;

  /// No description provided for @communityShareText.
  ///
  /// In en, this message translates to:
  /// **'Scanee: free PDF scanner by VHS, no watermark.'**
  String get communityShareText;

  /// No description provided for @exportAdvancedSection.
  ///
  /// In en, this message translates to:
  /// **'Advanced (runs on your device)'**
  String get exportAdvancedSection;

  /// No description provided for @optSearchable.
  ///
  /// In en, this message translates to:
  /// **'Searchable PDF'**
  String get optSearchable;

  /// No description provided for @optSearchableDesc.
  ///
  /// In en, this message translates to:
  /// **'Reads the text on each page so you can search and copy it.'**
  String get optSearchableDesc;

  /// No description provided for @optAutoName.
  ///
  /// In en, this message translates to:
  /// **'Name file from its text'**
  String get optAutoName;

  /// No description provided for @optAutoNameDesc.
  ///
  /// In en, this message translates to:
  /// **'Uses the first readable line as the file name.'**
  String get optAutoNameDesc;

  /// No description provided for @optAiClean.
  ///
  /// In en, this message translates to:
  /// **'AI Clean'**
  String get optAiClean;

  /// No description provided for @optAiCleanDesc.
  ///
  /// In en, this message translates to:
  /// **'Whitens the background and sharpens contrast on every page.'**
  String get optAiCleanDesc;

  /// No description provided for @premiumLockedBadge.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get premiumLockedBadge;

  /// No description provided for @paywallFeatureSearchable.
  ///
  /// In en, this message translates to:
  /// **'Searchable PDF (text recognition on device)'**
  String get paywallFeatureSearchable;

  /// No description provided for @paywallFeatureAutoName.
  ///
  /// In en, this message translates to:
  /// **'Automatic file names from the text'**
  String get paywallFeatureAutoName;

  /// No description provided for @paywallFeatureAiClean.
  ///
  /// In en, this message translates to:
  /// **'AI Clean for every page'**
  String get paywallFeatureAiClean;

  /// No description provided for @paywallManage.
  ///
  /// In en, this message translates to:
  /// **'Manage or cancel subscription'**
  String get paywallManage;

  /// No description provided for @paywallTrialNote.
  ///
  /// In en, this message translates to:
  /// **'7-day free trial, then yearly. Cancel any time in your store account.'**
  String get paywallTrialNote;

  /// No description provided for @settingsSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support the author'**
  String get settingsSupportTitle;

  /// No description provided for @filterOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original'**
  String get filterOriginal;

  /// No description provided for @filterAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get filterAuto;

  /// No description provided for @filterMagic.
  ///
  /// In en, this message translates to:
  /// **'Vivid'**
  String get filterMagic;

  /// No description provided for @filterBw.
  ///
  /// In en, this message translates to:
  /// **'B&W'**
  String get filterBw;

  /// No description provided for @filterGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get filterGray;

  /// No description provided for @filterSharp.
  ///
  /// In en, this message translates to:
  /// **'Sharp'**
  String get filterSharp;

  /// No description provided for @filterBright.
  ///
  /// In en, this message translates to:
  /// **'Bright'**
  String get filterBright;

  /// No description provided for @applyAllPages.
  ///
  /// In en, this message translates to:
  /// **'Apply to all pages'**
  String get applyAllPages;

  /// No description provided for @editPage.
  ///
  /// In en, this message translates to:
  /// **'Edit page'**
  String get editPage;

  /// No description provided for @rotateRight.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotateRight;

  /// No description provided for @applyFilterToAll.
  ///
  /// In en, this message translates to:
  /// **'Apply to all'**
  String get applyFilterToAll;

  /// No description provided for @processingPages.
  ///
  /// In en, this message translates to:
  /// **'Preparing pages…'**
  String get processingPages;

  /// No description provided for @tipGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get tipGotIt;

  /// No description provided for @tipReplay.
  ///
  /// In en, this message translates to:
  /// **'Show tips again'**
  String get tipReplay;

  /// No description provided for @tipReplayDone.
  ///
  /// In en, this message translates to:
  /// **'Tips will show again on first use'**
  String get tipReplayDone;

  /// No description provided for @tipBatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan many pages in one go'**
  String get tipBatchTitle;

  /// No description provided for @tipBatchBody.
  ///
  /// In en, this message translates to:
  /// **'Keep shooting page after page. The scanner finds the edges and straightens each one for you.'**
  String get tipBatchBody;

  /// No description provided for @tipBatchStep1.
  ///
  /// In en, this message translates to:
  /// **'Point at the page. It captures edges automatically'**
  String get tipBatchStep1;

  /// No description provided for @tipBatchStep2.
  ///
  /// In en, this message translates to:
  /// **'Add as many pages as you need'**
  String get tipBatchStep2;

  /// No description provided for @tipBatchStep3.
  ///
  /// In en, this message translates to:
  /// **'Tap Done to review, filter and export'**
  String get tipBatchStep3;

  /// No description provided for @tipGalleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Use photos you already have'**
  String get tipGalleryTitle;

  /// No description provided for @tipGalleryBody.
  ///
  /// In en, this message translates to:
  /// **'Pick several photos at once. They become pages of one PDF, with the same filters and export.'**
  String get tipGalleryBody;

  /// No description provided for @tipAiCleanTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Clean: tidy in one tap'**
  String get tipAiCleanTitle;

  /// No description provided for @tipAiCleanBody.
  ///
  /// In en, this message translates to:
  /// **'Pick photos and Scanee removes shadows and whitens the background. Colored stamps and signatures stay.'**
  String get tipAiCleanBody;

  /// No description provided for @tipReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Your batch, your way'**
  String get tipReviewTitle;

  /// No description provided for @tipReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Everything here happens on your device.'**
  String get tipReviewBody;

  /// No description provided for @tipReviewStep1.
  ///
  /// In en, this message translates to:
  /// **'Pick a filter at the top for all pages'**
  String get tipReviewStep1;

  /// No description provided for @tipReviewStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap a page to crop, rotate or filter it alone'**
  String get tipReviewStep2;

  /// No description provided for @tipReviewStep3.
  ///
  /// In en, this message translates to:
  /// **'Drag the handle to reorder. Tap the scissors line to start a new file'**
  String get tipReviewStep3;

  /// No description provided for @tipReviewStep4.
  ///
  /// In en, this message translates to:
  /// **'Export PDF: no watermark, one tap'**
  String get tipReviewStep4;

  /// No description provided for @tipEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Fine-tune this page'**
  String get tipEditorTitle;

  /// No description provided for @tipEditorBody.
  ///
  /// In en, this message translates to:
  /// **'Rotate the page or try a filter. Use \"Apply to all\" to give every page the same look.'**
  String get tipEditorBody;

  /// No description provided for @onboardingWowTag.
  ///
  /// In en, this message translates to:
  /// **'Free · No watermark · On your device'**
  String get onboardingWowTag;

  /// No description provided for @onboardingScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get onboardingScanning;

  /// No description provided for @onboardingPdfReady.
  ///
  /// In en, this message translates to:
  /// **'PDF ready'**
  String get onboardingPdfReady;

  /// No description provided for @tipSingleTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan one document'**
  String get tipSingleTitle;

  /// No description provided for @tipSingle1.
  ///
  /// In en, this message translates to:
  /// **'Lay the page flat in good light'**
  String get tipSingle1;

  /// No description provided for @tipSingle2.
  ///
  /// In en, this message translates to:
  /// **'Tap capture; drag the corners if the edges are off'**
  String get tipSingle2;

  /// No description provided for @tipSingle3.
  ///
  /// In en, this message translates to:
  /// **'Pick a filter, then export a PDF with no watermark'**
  String get tipSingle3;

  /// No description provided for @tipBatch1.
  ///
  /// In en, this message translates to:
  /// **'Scan many pages in a row without leaving the camera'**
  String get tipBatch1;

  /// No description provided for @tipBatch2.
  ///
  /// In en, this message translates to:
  /// **'On the next screen, drag pages to reorder them'**
  String get tipBatch2;

  /// No description provided for @tipBatch3.
  ///
  /// In en, this message translates to:
  /// **'One tap exports a PDF with no watermark'**
  String get tipBatch3;

  /// No description provided for @tipGallery1.
  ///
  /// In en, this message translates to:
  /// **'Pick one or more photos of documents'**
  String get tipGallery1;

  /// No description provided for @tipGallery2.
  ///
  /// In en, this message translates to:
  /// **'Choose a filter and fix pages one by one'**
  String get tipGallery2;

  /// No description provided for @tipGallery3.
  ///
  /// In en, this message translates to:
  /// **'Export them as a PDF'**
  String get tipGallery3;

  /// No description provided for @tipAiClean1.
  ///
  /// In en, this message translates to:
  /// **'Pick photos of documents'**
  String get tipAiClean1;

  /// No description provided for @tipAiClean2.
  ///
  /// In en, this message translates to:
  /// **'Shadows are removed and the background turns white'**
  String get tipAiClean2;

  /// No description provided for @tipAiClean3.
  ///
  /// In en, this message translates to:
  /// **'Everything runs on your phone, nothing is uploaded'**
  String get tipAiClean3;

  /// No description provided for @tipReview1.
  ///
  /// In en, this message translates to:
  /// **'Hold the handle and drag to reorder pages'**
  String get tipReview1;

  /// No description provided for @tipReview2.
  ///
  /// In en, this message translates to:
  /// **'Tap a page or the tune icon to edit just that page'**
  String get tipReview2;

  /// No description provided for @tipReview3.
  ///
  /// In en, this message translates to:
  /// **'Tap the cut line between two pages to split into separate files'**
  String get tipReview3;

  /// No description provided for @tipEditor1.
  ///
  /// In en, this message translates to:
  /// **'Pick a filter at the bottom'**
  String get tipEditor1;

  /// No description provided for @tipEditor2.
  ///
  /// In en, this message translates to:
  /// **'Rotate the page if it is sideways'**
  String get tipEditor2;

  /// No description provided for @tipEditor3.
  ///
  /// In en, this message translates to:
  /// **'Save to go back to the list'**
  String get tipEditor3;

  /// No description provided for @tipCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop the page'**
  String get tipCropTitle;

  /// No description provided for @tipCrop1.
  ///
  /// In en, this message translates to:
  /// **'Drag the four corners onto the page edges'**
  String get tipCrop1;

  /// No description provided for @tipCrop2.
  ///
  /// In en, this message translates to:
  /// **'A magnifier appears so you can place them precisely'**
  String get tipCrop2;

  /// No description provided for @tipCrop3.
  ///
  /// In en, this message translates to:
  /// **'Tap done when the frame fits the page'**
  String get tipCrop3;

  /// No description provided for @tipEnhanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a filter'**
  String get tipEnhanceTitle;

  /// No description provided for @tipEnhance1.
  ///
  /// In en, this message translates to:
  /// **'Swipe the row to see each filter'**
  String get tipEnhance1;

  /// No description provided for @tipEnhance2.
  ///
  /// In en, this message translates to:
  /// **'Clean works best for printed text'**
  String get tipEnhance2;

  /// No description provided for @tipEnhance3.
  ///
  /// In en, this message translates to:
  /// **'Keep Original if the page has stamps or signatures'**
  String get tipEnhance3;

  /// No description provided for @tipExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export a PDF'**
  String get tipExportTitle;

  /// No description provided for @tipExport1.
  ///
  /// In en, this message translates to:
  /// **'Pick a quality, or a size limit for email'**
  String get tipExport1;

  /// No description provided for @tipExport2.
  ///
  /// In en, this message translates to:
  /// **'The estimated size updates below'**
  String get tipExport2;

  /// No description provided for @tipExport3.
  ///
  /// In en, this message translates to:
  /// **'Tap Save and share to finish'**
  String get tipExport3;

  /// No description provided for @rateAsk.
  ///
  /// In en, this message translates to:
  /// **'Enjoying Scanee? Tap a star to rate'**
  String get rateAsk;

  /// No description provided for @rateThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks for your feedback!'**
  String get rateThanks;

  /// No description provided for @noRecentDocs.
  ///
  /// In en, this message translates to:
  /// **'No documents yet'**
  String get noRecentDocs;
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
