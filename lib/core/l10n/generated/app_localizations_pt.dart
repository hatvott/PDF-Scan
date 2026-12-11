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
  String get earnPoints => 'Ganhar pontos';

  @override
  String get earnFree => 'Ganhe pontos grátis';

  @override
  String get watchAd => 'Ver anúncio';

  @override
  String watchAdPoints(int points) {
    return 'Ver anúncio · Ganhe +${points}pts';
  }

  @override
  String get watchClip => 'Ver videoclipe';

  @override
  String watchClipPoints(int points) {
    return 'Ver clipe · Ganhe +${points}pts';
  }

  @override
  String yourPoints(int points) {
    return '$points pts';
  }

  @override
  String get pointsLow => 'Pontos baixos — ganhe mais';

  @override
  String get insufficientPoints => 'Pontos insuficientes';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages páginas · −${cost}pts · ${remaining}pts restantes';
  }

  @override
  String get exportSuccess => 'PDF exportado com sucesso!';

  @override
  String get noWatermark => 'Sem marca d\'água';

  @override
  String pointsSpent(int cost) {
    return 'Gasto: −${cost}pts';
  }

  @override
  String pointsRemaining(int points) {
    return 'Restante: ${points}pts';
  }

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
  String get settingsAutoApprove => 'Aprovar imagens automaticamente';

  @override
  String get settingsAutoApproveDesc =>
      'Tempo de espera antes da aprovação automática';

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
  String get pageCaptured => 'Page captured';

  @override
  String get proTitle => 'Atualizar para Pro';

  @override
  String get proSubtitle => 'Compra única, use para sempre.';

  @override
  String get proFeatureAds => 'Remover todos os anúncios';

  @override
  String get proFeatureCoins => 'Pontos ilimitados — digitalizações ilimitadas';

  @override
  String get proFeatureAll => 'Todos os recursos atuais e futuros';

  @override
  String get proUpgradeButton => 'Atualizar para Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Restaurar compras';

  @override
  String get proAlreadyPro => 'Você já é Pro!';

  @override
  String get proNoHiddenTrial => 'Sem teste oculto. Sem renovação automática.';

  @override
  String get batchScanTitle => 'Digitalização em lote';

  @override
  String batchScanPages(int count) {
    return '$count páginas';
  }

  @override
  String get batchAutoApprove => 'Aprovação automática em breve...';

  @override
  String get batchApprove => 'Aprovar';

  @override
  String get batchFinish => 'Finalizar';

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
  String get earnBalance => 'Saldo atual';

  @override
  String get earnShortAdTitle => 'Ver anúncio curto (~30 seg)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pts por visualização';
  }

  @override
  String get earnClipTitle => 'Ver videoclipe (~60 seg)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pts por visualização';
  }

  @override
  String get earnWatchNow => 'Ver agora';

  @override
  String get earnWatchClip => 'Ver clipe';

  @override
  String get earnProUpsellTitle => 'Atualizar para Pro';

  @override
  String get earnProUpsellSubtitle => 'Pontos ilimitados + sem anúncios';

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
}
