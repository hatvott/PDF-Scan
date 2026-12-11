// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'Scanner PDF';

  @override
  String get scan => 'Scansiona';

  @override
  String get scanSingle => 'Scansione singola';

  @override
  String get scanBatch => 'Scansione in blocco';

  @override
  String get recentDocs => 'Documenti recenti';

  @override
  String get noDocuments => 'Scansiona il tuo primo documento';

  @override
  String get earnPoints => 'Guadagna punti';

  @override
  String get earnFree => 'Guadagna punti gratuitamente';

  @override
  String get watchAd => 'Guarda pubblicità';

  @override
  String watchAdPoints(int points) {
    return 'Guarda pub · Ottieni +${points}pt';
  }

  @override
  String get watchClip => 'Guarda video';

  @override
  String watchClipPoints(int points) {
    return 'Guarda clip · Ottieni +${points}pt';
  }

  @override
  String yourPoints(int points) {
    return '$points pt';
  }

  @override
  String get pointsLow => 'Punti bassi — guadagnane altri';

  @override
  String get insufficientPoints => 'Punti insufficienti';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages pagine · −${cost}pt · ${remaining}pt rimanenti';
  }

  @override
  String get exportSuccess => 'PDF esportato con successo!';

  @override
  String get noWatermark => 'Nessuna filigrana';

  @override
  String pointsSpent(int cost) {
    return 'Speso: −${cost}pt';
  }

  @override
  String pointsRemaining(int points) {
    return 'Rimanente: ${points}pt';
  }

  @override
  String get cropImage => 'Regola immagine';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Fatto';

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
  String get cropRotateLeft => 'Ruota a sinistra';

  @override
  String get cropRotateRight => 'Ruota a destra';

  @override
  String get onboardingSlide1Title => 'Scansione ultra veloce';

  @override
  String get onboardingSlide1Body =>
      'La fotocamera rileva i documenti automaticamente, un tocco e fatto.';

  @override
  String get onboardingSlide2Title => 'Miglioramento istantaneo';

  @override
  String get onboardingSlide2Body =>
      'L\'AI nitidisce automaticamente, filtra i colori, produce il PDF perfetto.';

  @override
  String get onboardingSlide3Title => 'Gratuito per sempre';

  @override
  String get onboardingSlide3Body =>
      'Nessun abbonamento. Nessuna filigrana. I documenti rimangono sempre sul tuo dispositivo.';

  @override
  String get getStarted => 'Inizia';

  @override
  String get skip => 'Salta';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get searchLanguage => 'Cerca lingua...';

  @override
  String get continueButton => 'Continua';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsAutoApprove => 'Approva immagini automaticamente';

  @override
  String get settingsAutoApproveDesc =>
      'Tempo di attesa prima dell\'approvazione automatica';

  @override
  String get settingsQuality => 'Qualità PDF';

  @override
  String get settingsQualityCompact => 'Compatto';

  @override
  String get settingsQualityBalanced => 'Bilanciato';

  @override
  String get settingsQualityBest => 'Migliore';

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
  String get proTitle => 'Passa a Pro';

  @override
  String get proSubtitle => 'Acquisto unico, uso a vita.';

  @override
  String get proFeatureAds => 'Rimuovi tutta la pubblicità';

  @override
  String get proFeatureCoins => 'Punti illimitati — scansioni illimitate';

  @override
  String get proFeatureAll => 'Tutte le funzionalità attuali e future';

  @override
  String get proUpgradeButton => 'Passa a Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Ripristina acquisti';

  @override
  String get proAlreadyPro => 'Sei già un utente Pro!';

  @override
  String get proNoHiddenTrial =>
      'Nessuna prova nascosta. Nessun rinnovo automatico.';

  @override
  String get batchScanTitle => 'Scansione in blocco';

  @override
  String batchScanPages(int count) {
    return '$count pagine';
  }

  @override
  String get batchAutoApprove => 'Approvazione automatica tra poco...';

  @override
  String get batchApprove => 'Approva';

  @override
  String get batchFinish => 'Fine';

  @override
  String get batchReviewTitle => 'Rivedi le pagine';

  @override
  String batchExportButton(int count) {
    return 'Esporta PDF ($count pagine)';
  }

  @override
  String get aiCleanTitle => 'Pulizia AI';

  @override
  String get aiCleanProcessing => 'Elaborazione...';

  @override
  String get aiCleanUseButton => 'Usa';

  @override
  String get aiCleanHint =>
      'Tieni premuto per vedere l\'originale · Rilascia per vedere il risultato';

  @override
  String get earnBalance => 'Saldo attuale';

  @override
  String get earnShortAdTitle => 'Guarda pubblicità breve (~30 sec)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pt per visualizzazione';
  }

  @override
  String get earnClipTitle => 'Guarda clip video (~60 sec)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pt per visualizzazione';
  }

  @override
  String get earnWatchNow => 'Guarda ora';

  @override
  String get earnWatchClip => 'Guarda clip';

  @override
  String get earnProUpsellTitle => 'Passa a Pro';

  @override
  String get earnProUpsellSubtitle => 'Punti illimitati + nessuna pubblicità';

  @override
  String get exportPdf => 'Esporta PDF';

  @override
  String get exportShare => 'Condividi';

  @override
  String get exportSave => 'Salva sul dispositivo';

  @override
  String get minOnePage => 'Deve avere almeno 1 pagina';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
