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
  String get importGallery => 'Import from gallery';

  @override
  String get aiClean => 'AI Clean';

  @override
  String get recentDocs => 'Recent Documents';

  @override
  String get noDocuments => 'Scan your first document';

  @override
  String get exportSuccess => 'PDF exported successfully!';

  @override
  String get noWatermark => 'No watermark added';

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
  String get onboardingSlide3Title => 'No watermark';

  @override
  String get onboardingSlide3Body =>
      'Free to use. No watermark on any file. Documents always stay on your device.';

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
  String get settingsSubscription => 'Subscription';

  @override
  String get settingsSubscriptionDesc => 'Yearly plan · unlimited scans';

  @override
  String get paywallTitle => 'Advanced plan';

  @override
  String paywallTrialStatus(int used, int total) {
    return '$used of $total free pages used';
  }

  @override
  String paywallTrialExhausted(int total) {
    return 'Your $total free pages are used up. Your saved documents stay available to view and share.';
  }

  @override
  String get paywallFeatureUnlimited => 'Advanced AI tools on your device';

  @override
  String get paywallFeatureNoWatermark => 'No watermark';

  @override
  String get paywallFeatureOnDevice => 'Documents stay on your device';

  @override
  String paywallPriceYear(String price) {
    return '$price per year';
  }

  @override
  String paywallSubscribe(String price) {
    return 'Try free for 7 days, then $price / year';
  }

  @override
  String get paywallTerms =>
      '7-day free trial, then a yearly subscription (about \$20 per year; the exact price is shown by your store) billed to your App Store or Google Play account. It renews automatically every year at the same price unless you cancel at least 24 hours before the trial or the current period ends. Manage or cancel any time in your store account settings.';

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
  String get paywallTermsLink => 'Terms of use';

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
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pages',
      one: '1 page',
    );
    return '$_temp0';
  }

  @override
  String get batchReviewTitle => 'Review pages';

  @override
  String get exportOptions => 'Export options';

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
  String get exportPdf => 'Export PDF';

  @override
  String get exportShare => 'Share';

  @override
  String get exportSave => 'Save to device';

  @override
  String get minOnePage => 'Must have at least 1 page';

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
  String get settingsAbout => 'About';

  @override
  String get settingsAboutText =>
      'Scanee is free for the basics: every PDF is exported without a watermark, and your documents stay on your device. If the app helps you, you can support the author with an optional tip. An advanced plan with on-device AI tools may be offered later; we will tell you in the app first. Developer: VHS.';

  @override
  String get privacyTitle => 'Privacy Policy';

  @override
  String get privacyCard1Title => 'Your documents stay on your device';

  @override
  String get privacyCard1Body =>
      'Scans and PDFs are stored on your device. We do not upload them to a server and we do not analyse their content. A document leaves your device only when you tap Share.';

  @override
  String get privacyCard2Title => 'No personal tracking';

  @override
  String get privacyCard2Body =>
      'We do not collect your name, email, location or document content. The app sends only the technical data described below, tied to a random installation ID that is not linked to your name, email or any account.';

  @override
  String get privacyCard3Title => 'We do not sell data';

  @override
  String get privacyCard3Body =>
      'We do not sell or trade data. We use only the technical processors listed below.';

  @override
  String get privacyFullPolicy => 'Full policy';

  @override
  String get privacySec1Title => 'Crash reports (Firebase Crashlytics)';

  @override
  String get privacySec1Body =>
      'When the app fails, Firebase Crashlytics (Google) receives a crash report: the error trace, device model, operating system version, app version and a random installation ID (Installation UUID and Firebase installation ID). This ID is not linked to your name, email or account. Crash data is kept for up to 90 days.';

  @override
  String get privacySec2Title =>
      'Remote configuration (Firebase Remote Config)';

  @override
  String get privacySec2Body =>
      'Each time the app opens it fetches settings from Firebase Remote Config (Google). To do this Google receives the Firebase installation ID, country code, language, time zone, operating system version and app ID.';

  @override
  String get privacySec3Title => 'Your documents';

  @override
  String get privacySec3Body =>
      'All scans and PDFs are stored in the app\'s private storage on your device. They are not synced to any cloud. They leave your device only when you choose Share, and then they go to the app you pick. Deleting a document or uninstalling the app removes it from your device.';

  @override
  String get privacySec4Title => 'Camera';

  @override
  String get privacySec4Body =>
      'The app asks for camera access only to scan documents.';

  @override
  String get privacySec5Title => 'Who processes data for us';

  @override
  String get privacySec5Body =>
      'Google (Firebase Crashlytics and Remote Config) and RevenueCat (which manages tips and subscriptions and receives an anonymous user ID plus purchase status, not your name or payment details) process data on our behalf; Apple and Google process payments as independent parties. Its servers may be outside Vietnam. We do not use an advertising network and we do not share data with third parties for advertising.';

  @override
  String get privacySec6Title => 'Free to use, tips and the advanced plan';

  @override
  String get privacySec6Body =>
      'The basic features are free. You can leave an optional tip (2, 5, 10 or 20 USD) and unlock nothing in return; the payment is handled by the App Store or Google Play and we do not receive your payment details. An advanced plan may be offered later as a yearly subscription with a 7-day free trial, also handled by the store; if so, the app and this policy will be updated and you will be told beforehand. There is no advertising network in the app.';

  @override
  String get privacySec7Title => 'How long we keep data';

  @override
  String get privacySec7Body =>
      'Documents: until you delete them or uninstall the app. Crash data: up to 90 days.';

  @override
  String get privacySec8Title => 'Your rights';

  @override
  String get privacySec8Body =>
      'You may ask to access, correct or delete data about you, withdraw consent, object to processing, or complain about how it is handled. Send your request to the contact below; we reply within 2 working days. Because the data is tied only to a random installation ID, we may ask you for that ID to find it.';

  @override
  String get privacySec9Title => 'Children';

  @override
  String get privacySec9Body => 'The app is not directed at children under 16.';

  @override
  String get privacySec10Title => 'Contact';

  @override
  String privacySec10Body(String email) {
    return 'For questions about this policy or to exercise your rights, contact: $email';
  }

  @override
  String privacyController(String name) {
    return 'Operated by: $name';
  }

  @override
  String get privacyLastUpdated => 'Last updated: 12 Dec 2026';

  @override
  String get termsTitle => 'Terms of Use';

  @override
  String get termsLastUpdated => 'Draft - last updated: 12 Dec 2026';

  @override
  String get settingsTerms => 'Terms of Use';

  @override
  String get termsSec1Title => 'Service';

  @override
  String get termsSec1Body =>
      'Scanee scans documents with your camera and creates PDFs stored on your device. The basic features are free. You may leave an optional tip (2, 5, 10 or 20 USD); it is a voluntary gift to the author, not a charity donation, unlocks nothing, and is non-refundable except as the App Store or Google Play rules provide. An advanced plan (20 USD per year, 7-day free trial) may be added later. If offered, it renews automatically each year unless you cancel at least 24 hours before the period ends in your App Store or Google Play subscription settings; refunds follow the store\'s policy. We will notify you in the app before it starts.';

  @override
  String get termsSec2Title => 'Your documents';

  @override
  String get termsSec2Body =>
      'You keep all rights to your documents. They are stored on your device and leave it only when you choose Share. You are responsible for what you scan and share and for having the right to scan it.';

  @override
  String get termsSec3Title => 'Acceptable use';

  @override
  String get termsSec3Body =>
      'Do not use the app to break the law or others\' rights.';

  @override
  String get termsSec4Title => 'No warranty';

  @override
  String get termsSec4Body =>
      'The app is provided \"as is\". Back up important documents.';

  @override
  String get termsSec5Title => 'Liability';

  @override
  String get termsSec5Body =>
      'To the extent permitted by law, we are not liable for indirect damages or data loss caused by your device.';

  @override
  String get termsSec6Title => 'Changes';

  @override
  String get termsSec6Body =>
      'We may update these terms; material changes are announced in the app.';

  @override
  String get termsSec7Title => 'Governing law';

  @override
  String get termsSec7Body => 'Vietnam.';

  @override
  String get donateTitle => 'Tip the author';

  @override
  String get donateBody =>
      'Scanee is made by one person. If it helps you, you can leave a tip. It is a tip to the developer, not a charitable donation, and it unlocks nothing.';

  @override
  String get donateCardText =>
      'Scanee is made by one person. If the app helps you, you can tip the author \$2, \$5, \$10 or \$20. Optional, not a charitable donation, unlocks nothing.';

  @override
  String get donateCardButton => 'Tip the author';

  @override
  String get donateNotNow => 'Not now';

  @override
  String get donateThanks => 'Thank you for your support!';

  @override
  String get donateUnavailable =>
      'Support is not available right now. Please try again later.';

  @override
  String get settingsDonate => 'Tip the author';

  @override
  String get paywallIntro =>
      'The basics stay free: batch scan, split files, compress, no watermark. The advanced plan adds AI tools that run on your device.';

  @override
  String get launchPrefsTitle => 'Start scanning as soon as the app opens?';

  @override
  String get launchPrefsCameraTitle => 'Open the camera when the app starts';

  @override
  String get launchPrefsCameraDesc =>
      'Go straight to the camera, skipping the home screen.';

  @override
  String get launchPrefsBatchTitle => 'Open batch scan when the app starts';

  @override
  String get launchPrefsBatchDesc =>
      'Scan many pages in a row. Takes priority over the camera if both are on.';

  @override
  String get crashReportsTitle => 'Send crash reports';

  @override
  String get crashReportsDesc =>
      'Off by default. When on, crash traces go to Firebase Crashlytics to help fix bugs. No document content is sent.';

  @override
  String get launchPrefsHint => 'You can change this later in Settings.';

  @override
  String get launchPrefsDone => 'Done';

  @override
  String get settingsLaunchSection => 'When the app opens';

  @override
  String get moreAppsTitle => 'More apps from VHS';

  @override
  String get moreAppsIntro =>
      'Scanee is made by VHS. Here are the other VHS apps.';

  @override
  String get moreAppsEmpty => 'More apps are coming soon.';

  @override
  String get moreAppsOpen => 'Open';

  @override
  String get settingsMoreApps => 'More apps from VHS';

  @override
  String get communityTitle => 'Spread the word';

  @override
  String get communityBody =>
      'Share Scanee with a friend or leave a rating to help others find it.';

  @override
  String get communityShare => 'Share Scanee';

  @override
  String get communityRate => 'Rate the app';

  @override
  String get communityJoin => 'Join the VHS community';

  @override
  String get communityShareText =>
      'Scanee: free PDF scanner by VHS, no watermark.';

  @override
  String get exportAdvancedSection => 'Advanced (runs on your device)';

  @override
  String get optSearchable => 'Searchable PDF';

  @override
  String get optSearchableDesc =>
      'Reads the text on each page so you can search and copy it.';

  @override
  String get optAutoName => 'Name file from its text';

  @override
  String get optAutoNameDesc =>
      'Uses the first readable line as the file name.';

  @override
  String get optAiClean => 'AI Clean';

  @override
  String get optAiCleanDesc =>
      'Whitens the background and sharpens contrast on every page.';

  @override
  String get premiumLockedBadge => 'Advanced';

  @override
  String get paywallFeatureSearchable =>
      'Searchable PDF (text recognition on device)';

  @override
  String get paywallFeatureAutoName => 'Automatic file names from the text';

  @override
  String get paywallFeatureAiClean => 'AI Clean for every page';

  @override
  String get paywallManage => 'Manage or cancel subscription';

  @override
  String get paywallTrialNote =>
      '7-day free trial, then yearly. Cancel any time in your store account.';

  @override
  String get settingsSupportTitle => 'Support the author';

  @override
  String get filterOriginal => 'Original';

  @override
  String get filterAuto => 'Auto';

  @override
  String get filterMagic => 'Vivid';

  @override
  String get filterBw => 'B&W';

  @override
  String get filterGray => 'Gray';

  @override
  String get filterSharp => 'Sharp';

  @override
  String get filterBright => 'Bright';

  @override
  String get applyAllPages => 'Apply to all pages';

  @override
  String get editPage => 'Edit page';

  @override
  String get rotateRight => 'Rotate';

  @override
  String get applyFilterToAll => 'Apply to all';

  @override
  String get processingPages => 'Preparing pages…';

  @override
  String get tipGotIt => 'Got it';

  @override
  String get tipReplay => 'Show tips again';

  @override
  String get tipReplayDone => 'Tips will show again on first use';

  @override
  String get tipBatchTitle => 'Scan many pages in one go';

  @override
  String get tipBatchBody =>
      'Keep shooting page after page. The scanner finds the edges and straightens each one for you.';

  @override
  String get tipBatchStep1 =>
      'Point at the page. It captures edges automatically';

  @override
  String get tipBatchStep2 => 'Add as many pages as you need';

  @override
  String get tipBatchStep3 => 'Tap Done to review, filter and export';

  @override
  String get tipGalleryTitle => 'Use photos you already have';

  @override
  String get tipGalleryBody =>
      'Pick several photos at once. They become pages of one PDF, with the same filters and export.';

  @override
  String get tipAiCleanTitle => 'AI Clean: tidy in one tap';

  @override
  String get tipAiCleanBody =>
      'Pick photos and Scanee removes shadows and whitens the background. Colored stamps and signatures stay.';

  @override
  String get tipReviewTitle => 'Your batch, your way';

  @override
  String get tipReviewBody => 'Everything here happens on your device.';

  @override
  String get tipReviewStep1 => 'Pick a filter at the top for all pages';

  @override
  String get tipReviewStep2 => 'Tap a page to crop, rotate or filter it alone';

  @override
  String get tipReviewStep3 =>
      'Drag the handle to reorder. Tap the scissors line to start a new file';

  @override
  String get tipReviewStep4 => 'Export PDF: no watermark, one tap';

  @override
  String get tipEditorTitle => 'Fine-tune this page';

  @override
  String get tipEditorBody =>
      'Rotate the page or try a filter. Use \"Apply to all\" to give every page the same look.';

  @override
  String get onboardingWowTag => 'Free · No watermark · On your device';

  @override
  String get onboardingScanning => 'Scanning';

  @override
  String get onboardingPdfReady => 'PDF ready';

  @override
  String get tipSingleTitle => 'Scan one document';

  @override
  String get tipSingle1 => 'Lay the page flat in good light';

  @override
  String get tipSingle2 => 'Tap capture; drag the corners if the edges are off';

  @override
  String get tipSingle3 => 'Pick a filter, then export a PDF with no watermark';

  @override
  String get tipBatch1 => 'Scan many pages in a row without leaving the camera';

  @override
  String get tipBatch2 => 'On the next screen, drag pages to reorder them';

  @override
  String get tipBatch3 => 'One tap exports a PDF with no watermark';

  @override
  String get tipGallery1 => 'Pick one or more photos of documents';

  @override
  String get tipGallery2 => 'Choose a filter and fix pages one by one';

  @override
  String get tipGallery3 => 'Export them as a PDF';

  @override
  String get tipAiClean1 => 'Pick photos of documents';

  @override
  String get tipAiClean2 =>
      'Shadows are removed and the background turns white';

  @override
  String get tipAiClean3 =>
      'Everything runs on your phone, nothing is uploaded';

  @override
  String get tipReview1 => 'Hold the handle and drag to reorder pages';

  @override
  String get tipReview2 => 'Tap a page or the tune icon to edit just that page';

  @override
  String get tipReview3 =>
      'Tap the cut line between two pages to split into separate files';

  @override
  String get tipEditor1 => 'Pick a filter at the bottom';

  @override
  String get tipEditor2 => 'Rotate the page if it is sideways';

  @override
  String get tipEditor3 => 'Save to go back to the list';

  @override
  String get tipCropTitle => 'Crop the page';

  @override
  String get tipCrop1 => 'Drag the four corners onto the page edges';

  @override
  String get tipCrop2 => 'A magnifier appears so you can place them precisely';

  @override
  String get tipCrop3 => 'Tap done when the frame fits the page';

  @override
  String get tipEnhanceTitle => 'Choose a filter';

  @override
  String get tipEnhance1 => 'Swipe the row to see each filter';

  @override
  String get tipEnhance2 => 'Clean works best for printed text';

  @override
  String get tipEnhance3 =>
      'Keep Original if the page has stamps or signatures';

  @override
  String get tipExportTitle => 'Export a PDF';

  @override
  String get tipExport1 => 'Pick a quality, or a size limit for email';

  @override
  String get tipExport2 => 'The estimated size updates below';

  @override
  String get tipExport3 => 'Tap Save and share to finish';

  @override
  String get rateAsk => 'Enjoying Scanee? Tap a star to rate';

  @override
  String get rateThanks => 'Thanks for your feedback!';

  @override
  String get noRecentDocs => 'No documents yet';
}
