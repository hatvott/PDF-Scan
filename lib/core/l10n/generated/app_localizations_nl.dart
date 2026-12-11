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
  String get earnPoints => 'Punten verdienen';

  @override
  String get earnFree => 'Verdien gratis punten';

  @override
  String get watchAd => 'Advertentie bekijken';

  @override
  String watchAdPoints(int points) {
    return 'Advertentie bekijken · Ontvang +${points}pt';
  }

  @override
  String get watchClip => 'Video bekijken';

  @override
  String watchClipPoints(int points) {
    return 'Clip bekijken · Ontvang +${points}pt';
  }

  @override
  String yourPoints(int points) {
    return '$points pt';
  }

  @override
  String get pointsLow => 'Weinig punten — verdien meer';

  @override
  String get insufficientPoints => 'Onvoldoende punten';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages pagina\'s · −${cost}pt · ${remaining}pt resterend';
  }

  @override
  String get exportSuccess => 'PDF succesvol geëxporteerd!';

  @override
  String get noWatermark => 'Geen watermerk';

  @override
  String pointsSpent(int cost) {
    return 'Besteed: −${cost}pt';
  }

  @override
  String pointsRemaining(int points) {
    return 'Resterend: ${points}pt';
  }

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
  String get settingsAutoApprove => 'Afbeeldingen automatisch goedkeuren';

  @override
  String get settingsAutoApproveDesc =>
      'Wachttijd voor automatische goedkeuring';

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
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'Upgrade naar Pro';

  @override
  String get proSubtitle => 'Eenmalige aankoop, levenslang gebruik.';

  @override
  String get proFeatureAds => 'Alle advertenties verwijderen';

  @override
  String get proFeatureCoins => 'Onbeperkte punten — onbeperkt scannen';

  @override
  String get proFeatureAll => 'Alle huidige en toekomstige functies';

  @override
  String get proUpgradeButton => 'Upgrade naar Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Aankopen herstellen';

  @override
  String get proAlreadyPro => 'U bent al Pro-gebruiker!';

  @override
  String get proNoHiddenTrial =>
      'Geen verborgen proefperiode. Geen automatische verlenging.';

  @override
  String get batchScanTitle => 'Batchscan';

  @override
  String batchScanPages(int count) {
    return '$count pagina\'s';
  }

  @override
  String get batchAutoApprove => 'Automatische goedkeuring binnenkort...';

  @override
  String get batchApprove => 'Goedkeuren';

  @override
  String get batchFinish => 'Beëindigen';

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
  String get earnBalance => 'Huidig saldo';

  @override
  String get earnShortAdTitle => 'Korte advertentie bekijken (~30 sec)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pt per weergave';
  }

  @override
  String get earnClipTitle => 'Videoclip bekijken (~60 sec)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pt per weergave';
  }

  @override
  String get earnWatchNow => 'Nu bekijken';

  @override
  String get earnWatchClip => 'Clip bekijken';

  @override
  String get earnProUpsellTitle => 'Upgrade naar Pro';

  @override
  String get earnProUpsellSubtitle => 'Onbeperkte punten + geen advertenties';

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
}
