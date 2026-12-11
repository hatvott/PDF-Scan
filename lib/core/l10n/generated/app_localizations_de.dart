// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'PDF-Scanner';

  @override
  String get scan => 'Scannen';

  @override
  String get scanSingle => 'Einzelscan';

  @override
  String get scanBatch => 'Stapelscan';

  @override
  String get recentDocs => 'Letzte Dokumente';

  @override
  String get noDocuments => 'Scannen Sie Ihr erstes Dokument';

  @override
  String get earnPoints => 'Punkte sammeln';

  @override
  String get earnFree => 'Punkte kostenlos verdienen';

  @override
  String get watchAd => 'Werbung ansehen';

  @override
  String watchAdPoints(int points) {
    return 'Werbung ansehen · +${points}Pkt erhalten';
  }

  @override
  String get watchClip => 'Video ansehen';

  @override
  String watchClipPoints(int points) {
    return 'Clip ansehen · +${points}Pkt erhalten';
  }

  @override
  String yourPoints(int points) {
    return '$points Pkt';
  }

  @override
  String get pointsLow => 'Wenig Punkte — mehr sammeln';

  @override
  String get insufficientPoints => 'Nicht genug Punkte';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages Seiten · −${cost}Pkt · ${remaining}Pkt verbleibend';
  }

  @override
  String get exportSuccess => 'PDF erfolgreich exportiert!';

  @override
  String get noWatermark => 'Kein Wasserzeichen';

  @override
  String pointsSpent(int cost) {
    return 'Ausgegeben: −${cost}Pkt';
  }

  @override
  String pointsRemaining(int points) {
    return 'Verbleibend: ${points}Pkt';
  }

  @override
  String get cropImage => 'Bild anpassen';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Fertig';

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
  String get cropRotateLeft => 'Links drehen';

  @override
  String get cropRotateRight => 'Rechts drehen';

  @override
  String get onboardingSlide1Title => 'Ultraschnelles Scannen';

  @override
  String get onboardingSlide1Body =>
      'Die Kamera erkennt Dokumente automatisch, ein Tippen und fertig.';

  @override
  String get onboardingSlide2Title => 'Sofortige Verbesserung';

  @override
  String get onboardingSlide2Body =>
      'KI schärft automatisch, filtert Farben, erstellt das perfekte PDF.';

  @override
  String get onboardingSlide3Title => 'Für immer kostenlos';

  @override
  String get onboardingSlide3Body =>
      'Kein Abonnement. Kein Wasserzeichen. Dokumente bleiben immer auf Ihrem Gerät.';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get skip => 'Überspringen';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get searchLanguage => 'Sprache suchen...';

  @override
  String get continueButton => 'Weiter';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsAutoApprove => 'Bilder automatisch genehmigen';

  @override
  String get settingsAutoApproveDesc =>
      'Wartezeit vor automatischer Genehmigung';

  @override
  String get settingsQuality => 'PDF-Qualität';

  @override
  String get settingsQualityCompact => 'Kompakt';

  @override
  String get settingsQualityBalanced => 'Ausgewogen';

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
  String get proTitle => 'Auf Pro upgraden';

  @override
  String get proSubtitle => 'Einmalig kaufen, für immer nutzen.';

  @override
  String get proFeatureAds => 'Alle Werbung entfernen';

  @override
  String get proFeatureCoins => 'Unbegrenzte Punkte — unbegrenzte Scans';

  @override
  String get proFeatureAll => 'Alle aktuellen und zukünftigen Funktionen';

  @override
  String get proUpgradeButton => 'Auf Pro upgraden — \$2.99';

  @override
  String get proRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get proAlreadyPro => 'Sie sind bereits Pro-Nutzer!';

  @override
  String get proNoHiddenTrial =>
      'Keine versteckte Testphase. Keine automatische Verlängerung.';

  @override
  String get batchScanTitle => 'Stapelscan';

  @override
  String batchScanPages(int count) {
    return '$count Seiten';
  }

  @override
  String get batchAutoApprove => 'Automatische Genehmigung in Kürze...';

  @override
  String get batchApprove => 'Genehmigen';

  @override
  String get batchFinish => 'Beenden';

  @override
  String get batchReviewTitle => 'Seiten überprüfen';

  @override
  String batchExportButton(int count) {
    return 'PDF exportieren ($count Seiten)';
  }

  @override
  String get aiCleanTitle => 'KI-Bereinigung';

  @override
  String get aiCleanProcessing => 'Verarbeitung...';

  @override
  String get aiCleanUseButton => 'Verwenden';

  @override
  String get aiCleanHint =>
      'Gedrückt halten für Original · Loslassen für Ergebnis';

  @override
  String get earnBalance => 'Aktuelles Guthaben';

  @override
  String get earnShortAdTitle => 'Kurze Werbung ansehen (~30 Sek.)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}Pkt pro Ansicht';
  }

  @override
  String get earnClipTitle => 'Videoclip ansehen (~60 Sek.)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}Pkt pro Ansicht';
  }

  @override
  String get earnWatchNow => 'Jetzt ansehen';

  @override
  String get earnWatchClip => 'Clip ansehen';

  @override
  String get earnProUpsellTitle => 'Auf Pro upgraden';

  @override
  String get earnProUpsellSubtitle => 'Unbegrenzte Punkte + keine Werbung';

  @override
  String get exportPdf => 'PDF exportieren';

  @override
  String get exportShare => 'Teilen';

  @override
  String get exportSave => 'Auf Gerät speichern';

  @override
  String get minOnePage => 'Muss mindestens 1 Seite haben';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
