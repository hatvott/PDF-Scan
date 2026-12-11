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
  String get earnPoints => 'Gagner des points';

  @override
  String get earnFree => 'Gagnez des points gratuitement';

  @override
  String get watchAd => 'Voir la pub';

  @override
  String watchAdPoints(int points) {
    return 'Voir la pub · Obtenir +${points}pts';
  }

  @override
  String get watchClip => 'Voir la vidéo';

  @override
  String watchClipPoints(int points) {
    return 'Voir le clip · Obtenir +${points}pts';
  }

  @override
  String yourPoints(int points) {
    return '$points pts';
  }

  @override
  String get pointsLow => 'Points faibles — gagnez-en plus';

  @override
  String get insufficientPoints => 'Points insuffisants';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages pages · −${cost}pts · ${remaining}pts restants';
  }

  @override
  String get exportSuccess => 'PDF exporté avec succès !';

  @override
  String get noWatermark => 'Aucun filigrane';

  @override
  String pointsSpent(int cost) {
    return 'Dépensé : −${cost}pts';
  }

  @override
  String pointsRemaining(int points) {
    return 'Restant : ${points}pts';
  }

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
  String get settingsAutoApprove => 'Approuver automatiquement les images';

  @override
  String get settingsAutoApproveDesc =>
      'Délai avant l\'approbation automatique';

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
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'Passer à Pro';

  @override
  String get proSubtitle => 'Achat unique, utilisation à vie.';

  @override
  String get proFeatureAds => 'Supprimer toutes les pubs';

  @override
  String get proFeatureCoins => 'Points illimités — scans illimités';

  @override
  String get proFeatureAll => 'Toutes les fonctionnalités actuelles et futures';

  @override
  String get proUpgradeButton => 'Passer à Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Restaurer les achats';

  @override
  String get proAlreadyPro => 'Vous êtes déjà Pro !';

  @override
  String get proNoHiddenTrial =>
      'Aucun essai caché. Aucun renouvellement automatique.';

  @override
  String get batchScanTitle => 'Scan en lot';

  @override
  String batchScanPages(int count) {
    return '$count pages';
  }

  @override
  String get batchAutoApprove => 'Approbation automatique dans un instant...';

  @override
  String get batchApprove => 'Approuver';

  @override
  String get batchFinish => 'Terminer';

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
  String get earnBalance => 'Solde actuel';

  @override
  String get earnShortAdTitle => 'Voir une courte pub (~30 sec)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pts par vue';
  }

  @override
  String get earnClipTitle => 'Voir un clip vidéo (~60 sec)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pts par vue';
  }

  @override
  String get earnWatchNow => 'Voir maintenant';

  @override
  String get earnWatchClip => 'Voir le clip';

  @override
  String get earnProUpsellTitle => 'Passer à Pro';

  @override
  String get earnProUpsellSubtitle => 'Points illimités + sans pubs';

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
}
