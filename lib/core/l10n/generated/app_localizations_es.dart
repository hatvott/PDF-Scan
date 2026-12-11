// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Escáner PDF';

  @override
  String get scan => 'Escanear';

  @override
  String get scanSingle => 'Escaneo individual';

  @override
  String get scanBatch => 'Escaneo por lotes';

  @override
  String get recentDocs => 'Documentos recientes';

  @override
  String get noDocuments => 'Escanea tu primer documento';

  @override
  String get earnPoints => 'Ganar puntos';

  @override
  String get earnFree => 'Gana puntos gratis';

  @override
  String get watchAd => 'Ver anuncio';

  @override
  String watchAdPoints(int points) {
    return 'Ver anuncio · Obtén +${points}pts';
  }

  @override
  String get watchClip => 'Ver videoclip';

  @override
  String watchClipPoints(int points) {
    return 'Ver clip · Obtén +${points}pts';
  }

  @override
  String yourPoints(int points) {
    return '$points pts';
  }

  @override
  String get pointsLow => 'Puntos bajos — gana más';

  @override
  String get insufficientPoints => 'Puntos insuficientes';

  @override
  String deductPreview(int pages, int cost, int remaining) {
    return '$pages páginas · −${cost}pts · ${remaining}pts restantes';
  }

  @override
  String get exportSuccess => '¡PDF exportado con éxito!';

  @override
  String get noWatermark => 'Sin marca de agua';

  @override
  String pointsSpent(int cost) {
    return 'Gastado: −${cost}pts';
  }

  @override
  String pointsRemaining(int points) {
    return 'Restante: ${points}pts';
  }

  @override
  String get cropImage => 'Ajustar imagen';

  @override
  String cropImagePage(int current, int total) {
    return 'Adjust image ($current/$total)';
  }

  @override
  String get done => 'Listo';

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
  String get cropRotateLeft => 'Girar a la izquierda';

  @override
  String get cropRotateRight => 'Girar a la derecha';

  @override
  String get onboardingSlide1Title => 'Escaneo ultrarrápido';

  @override
  String get onboardingSlide1Body =>
      'La cámara detecta documentos automáticamente, un toque y listo.';

  @override
  String get onboardingSlide2Title => 'Mejora instantánea';

  @override
  String get onboardingSlide2Body =>
      'La IA enfoca automáticamente, filtra colores, produce el PDF perfecto.';

  @override
  String get onboardingSlide3Title => 'Gratis para siempre';

  @override
  String get onboardingSlide3Body =>
      'Sin suscripción. Sin marca de agua. Los documentos siempre en tu dispositivo.';

  @override
  String get getStarted => 'Comenzar';

  @override
  String get skip => 'Omitir';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get searchLanguage => 'Buscar idioma...';

  @override
  String get continueButton => 'Continuar';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsAutoApprove => 'Aprobar imágenes automáticamente';

  @override
  String get settingsAutoApproveDesc =>
      'Tiempo de espera antes de la aprobación automática';

  @override
  String get settingsQuality => 'Calidad del PDF';

  @override
  String get settingsQualityCompact => 'Compacto';

  @override
  String get settingsQualityBalanced => 'Equilibrado';

  @override
  String get settingsQualityBest => 'Mejor';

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
  String get proTitle => 'Actualizar a Pro';

  @override
  String get proSubtitle => 'Compra una vez, úsalo para siempre.';

  @override
  String get proFeatureAds => 'Eliminar todos los anuncios';

  @override
  String get proFeatureCoins => 'Puntos ilimitados — escaneos ilimitados';

  @override
  String get proFeatureAll => 'Todas las funciones actuales y futuras';

  @override
  String get proUpgradeButton => 'Actualizar a Pro — \$2.99';

  @override
  String get proRestorePurchases => 'Restaurar compras';

  @override
  String get proAlreadyPro => '¡Ya eres usuario Pro!';

  @override
  String get proNoHiddenTrial =>
      'Sin prueba oculta. Sin renovación automática.';

  @override
  String get batchScanTitle => 'Escaneo por lotes';

  @override
  String batchScanPages(int count) {
    return '$count páginas';
  }

  @override
  String get batchAutoApprove => 'Aprobación automática en breve...';

  @override
  String get batchApprove => 'Aprobar';

  @override
  String get batchFinish => 'Finalizar';

  @override
  String get batchReviewTitle => 'Revisar páginas';

  @override
  String batchExportButton(int count) {
    return 'Exportar PDF ($count páginas)';
  }

  @override
  String get aiCleanTitle => 'Limpieza IA';

  @override
  String get aiCleanProcessing => 'Procesando...';

  @override
  String get aiCleanUseButton => 'Usar';

  @override
  String get aiCleanHint =>
      'Mantén presionado para ver original · Suelta para ver resultado';

  @override
  String get earnBalance => 'Saldo actual';

  @override
  String get earnShortAdTitle => 'Ver anuncio corto (~30 seg)';

  @override
  String earnShortAdSubtitle(int points) {
    return '+${points}pts por vista';
  }

  @override
  String get earnClipTitle => 'Ver videoclip (~60 seg)';

  @override
  String earnClipSubtitle(int points) {
    return '+${points}pts por vista';
  }

  @override
  String get earnWatchNow => 'Ver ahora';

  @override
  String get earnWatchClip => 'Ver clip';

  @override
  String get earnProUpsellTitle => 'Actualizar a Pro';

  @override
  String get earnProUpsellSubtitle => 'Puntos ilimitados + sin anuncios';

  @override
  String get exportPdf => 'Exportar PDF';

  @override
  String get exportShare => 'Compartir';

  @override
  String get exportSave => 'Guardar en dispositivo';

  @override
  String get minOnePage => 'Debe tener al menos 1 página';

  @override
  String get scanFailed => 'Scan failed. Please try again.';
}
