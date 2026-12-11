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
  String get exportSuccess => 'PDF esportato con successo!';

  @override
  String get noWatermark => 'Nessuna filigrana';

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
  String batchScanPages(int count) {
    return '$count pagine';
  }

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
  String get exportPdf => 'Esporta PDF';

  @override
  String get exportShare => 'Condividi';

  @override
  String get exportSave => 'Salva sul dispositivo';

  @override
  String get minOnePage => 'Deve avere almeno 1 pagina';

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
