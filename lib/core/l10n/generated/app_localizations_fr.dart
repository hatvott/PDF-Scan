// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Scanner PDF';

  @override
  String get scan => 'Scanner';

  @override
  String get scanSingle => 'Scan simple';

  @override
  String get scanBatch => 'Scan en lot';

  @override
  String get recentDocs => 'Documents récents';

  @override
  String get noDocuments => 'Scannez votre premier document';

  @override
  String get exportSuccess => 'PDF exporté avec succès !';

  @override
  String get noWatermark => 'Aucun filigrane';

  @override
  String get cropImage => 'Ajuster l\'image';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Terminé';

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
  String get cropRotateLeft => 'Tourner à gauche';

  @override
  String get cropRotateRight => 'Tourner à droite';

  @override
  String get onboardingSlide1Title => 'Scan ultra-rapide';

  @override
  String get onboardingSlide1Body =>
      'La caméra détecte automatiquement les documents, une pression et c\'est fait.';

  @override
  String get onboardingSlide2Title => 'Amélioration instantanée';

  @override
  String get onboardingSlide2Body =>
      'L\'IA améliore automatiquement, filtre les couleurs, produit le PDF parfait.';

  @override
  String get onboardingSlide3Title => 'Gratuit pour toujours';

  @override
  String get onboardingSlide3Body =>
      'Sans abonnement. Sans filigrane. Les documents restent toujours sur votre appareil.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get skip => 'Passer';

  @override
  String get selectLanguage => 'Sélectionner la langue';

  @override
  String get searchLanguage => 'Rechercher une langue...';

  @override
  String get continueButton => 'Continuer';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsQuality => 'Qualité PDF';

  @override
  String get settingsQualityCompact => 'Compact';

  @override
  String get settingsQualityBalanced => 'Équilibré';

  @override
  String get settingsQualityBest => 'Meilleur';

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
    return '$count pages';
  }

  @override
  String get batchReviewTitle => 'Réviser les pages';

  @override
  String batchExportButton(int count) {
    return 'Exporter PDF ($count pages)';
  }

  @override
  String get aiCleanTitle => 'Nettoyage IA';

  @override
  String get aiCleanProcessing => 'Traitement...';

  @override
  String get aiCleanUseButton => 'Utiliser';

  @override
  String get aiCleanHint =>
      'Appuyer pour voir l\'original · Relâcher pour voir le résultat';

  @override
  String get exportPdf => 'Exporter PDF';

  @override
  String get exportShare => 'Partager';

  @override
  String get exportSave => 'Enregistrer sur l\'appareil';

  @override
  String get minOnePage => 'Doit avoir au moins 1 page';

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
