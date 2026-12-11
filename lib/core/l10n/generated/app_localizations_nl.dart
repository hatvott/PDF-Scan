// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'PDF Scanner';

  @override
  String get scan => 'Scannen';

  @override
  String get scanSingle => 'Enkelvoudige scan';

  @override
  String get scanBatch => 'Batchscan';

  @override
  String get recentDocs => 'Recente documenten';

  @override
  String get noDocuments => 'Scan uw eerste document';

  @override
  String get exportSuccess => 'PDF succesvol geëxporteerd!';

  @override
  String get noWatermark => 'Geen watermerk';

  @override
  String get cropImage => 'Afbeelding aanpassen';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Klaar';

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
  String get cropRotateLeft => 'Links draaien';

  @override
  String get cropRotateRight => 'Rechts draaien';

  @override
  String get onboardingSlide1Title => 'Ultrasnelle scan';

  @override
  String get onboardingSlide1Body =>
      'De camera detecteert automatisch documenten, één tik en klaar.';

  @override
  String get onboardingSlide2Title => 'Directe verbetering';

  @override
  String get onboardingSlide2Body =>
      'AI verscherpt automatisch, filtert kleuren, produceert de perfecte PDF.';

  @override
  String get onboardingSlide3Title => 'Voor altijd gratis';

  @override
  String get onboardingSlide3Body =>
      'Geen abonnement. Geen watermerk. Documenten altijd op uw apparaat.';

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get skip => 'Overslaan';

  @override
  String get selectLanguage => 'Taal selecteren';

  @override
  String get searchLanguage => 'Taal zoeken...';

  @override
  String get continueButton => 'Doorgaan';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsQuality => 'PDF-kwaliteit';

  @override
  String get settingsQualityCompact => 'Compact';

  @override
  String get settingsQualityBalanced => 'Gebalanceerd';

  @override
  String get settingsQualityBest => 'Beste';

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
    return '$count pagina\'s';
  }

  @override
  String get batchReviewTitle => 'Pagina\'s bekijken';

  @override
  String batchExportButton(int count) {
    return 'PDF exporteren ($count pagina\'s)';
  }

  @override
  String get aiCleanTitle => 'AI-reiniging';

  @override
  String get aiCleanProcessing => 'Verwerken...';

  @override
  String get aiCleanUseButton => 'Gebruiken';

  @override
  String get aiCleanHint =>
      'Ingedrukt houden voor origineel · Loslaten voor resultaat';

  @override
  String get exportPdf => 'PDF exporteren';

  @override
  String get exportShare => 'Delen';

  @override
  String get exportSave => 'Opslaan op apparaat';

  @override
  String get minOnePage => 'Moet minimaal 1 pagina hebben';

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
