// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Scanner PDF';

  @override
  String get scan => 'Digitalizar';

  @override
  String get scanSingle => 'Digitalização única';

  @override
  String get scanBatch => 'Digitalização em lote';

  @override
  String get recentDocs => 'Documentos recentes';

  @override
  String get noDocuments => 'Digitalize seu primeiro documento';

  @override
  String get exportSuccess => 'PDF exportado com sucesso!';

  @override
  String get noWatermark => 'Sem marca d\'água';

  @override
  String get cropImage => 'Ajustar imagem';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Pronto';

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
  String get cropRotateLeft => 'Girar à esquerda';

  @override
  String get cropRotateRight => 'Girar à direita';

  @override
  String get onboardingSlide1Title => 'Digitalização ultrarrápida';

  @override
  String get onboardingSlide1Body =>
      'A câmera detecta documentos automaticamente, um toque e pronto.';

  @override
  String get onboardingSlide2Title => 'Melhoria instantânea';

  @override
  String get onboardingSlide2Body =>
      'A IA nitida automaticamente, filtra cores, produz o PDF perfeito.';

  @override
  String get onboardingSlide3Title => 'Grátis para sempre';

  @override
  String get onboardingSlide3Body =>
      'Sem assinatura. Sem marca d\'água. Documentos sempre no seu dispositivo.';

  @override
  String get getStarted => 'Começar';

  @override
  String get skip => 'Pular';

  @override
  String get selectLanguage => 'Selecionar idioma';

  @override
  String get searchLanguage => 'Buscar idioma...';

  @override
  String get continueButton => 'Continuar';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsQuality => 'Qualidade do PDF';

  @override
  String get settingsQualityCompact => 'Compacto';

  @override
  String get settingsQualityBalanced => 'Equilibrado';

  @override
  String get settingsQualityBest => 'Melhor';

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
    return '$count páginas';
  }

  @override
  String get batchReviewTitle => 'Revisar páginas';

  @override
  String batchExportButton(int count) {
    return 'Exportar PDF ($count páginas)';
  }

  @override
  String get aiCleanTitle => 'Limpeza IA';

  @override
  String get aiCleanProcessing => 'Processando...';

  @override
  String get aiCleanUseButton => 'Usar';

  @override
  String get aiCleanHint =>
      'Pressione para ver original · Solte para ver resultado';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get exportShare => 'Compartilhar';

  @override
  String get exportSave => 'Salvar no dispositivo';

  @override
  String get minOnePage => 'Deve ter pelo menos 1 página';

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
